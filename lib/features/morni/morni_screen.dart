import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/user_provider.dart';
import '../../core/services/gemini_service.dart';

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;
  ChatMessage({required this.text, required this.isUser, required this.time});
}

class MorniScreen extends StatefulWidget {
  const MorniScreen({super.key});
  @override
  State<MorniScreen> createState() => _MorniScreenState();
}

class _MorniScreenState extends State<MorniScreen> {
  final List<ChatMessage> _messages = [];
  final List<Map<String, String>> _history = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;
  String? _errorMessage;

  static const List<String> _prompts = [
    'teach me a greeting',
    'how do I say "I love you" to my nani?',
    'a common phrase at Diwali?',
    'help me count in my language',
    'teach me family words',
    'something beautiful about this language',
  ];

  @override
  void initState() {
    super.initState();
    final user = context.read<UserProvider>().user;
    _addMorniMessage(
      'Sat Sri Akaal! I\'m Morni 🦚 — your heritage language companion. '
      'I\'m powered by Gemini and here to help you reconnect with ${user.selectedLanguage}. '
      'Ask me anything — greetings, family words, how to say something to your nani. Chalein shuru karte hain!',
    );
  }

  void _addMorniMessage(String text) {
    setState(() {
      _messages.add(ChatMessage(text: text, isUser: false, time: DateTime.now()));
      _errorMessage = null;
    });
    _scrollToBottom();
  }

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    _controller.clear();
    final user = context.read<UserProvider>().user;

    setState(() {
      _messages.add(ChatMessage(text: text, isUser: true, time: DateTime.now()));
      _isTyping = true;
      _errorMessage = null;
    });
    _history.add({'role': 'User', 'content': text});
    _scrollToBottom();

    try {
      final response = await GeminiService.morniChat(
        userMessage: text,
        selectedLanguage: user.selectedLanguage,
        history: List.from(_history),
      );
      _history.add({'role': 'Morni', 'content': response});
      setState(() => _isTyping = false);
      _addMorniMessage(response);
      if (mounted) context.read<UserProvider>().recordMorniSession();
    } catch (e) {
      setState(() {
        _isTyping = false;
        _errorMessage = 'Couldn\'t reach Morni right now. Please check your connection and try again.';
      });
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _clearChat() {
    setState(() { _messages.clear(); _history.clear(); _errorMessage = null; });
    final lang = context.read<UserProvider>().user.selectedLanguage;
    _addMorniMessage('Fresh start! What would you like to learn about $lang today? 🌸');
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF2D6A4F), Color(0xFF52B788)]),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(child: Text('🦚', style: TextStyle(fontSize: 20))),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Morni', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                Text('${user.selectedLanguage} · gemini 2.0 flash',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500, fontWeight: FontWeight.w400)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.refresh_rounded), onPressed: _clearChat, tooltip: 'New chat'),
          IconButton(icon: const Icon(Icons.info_outline_rounded), onPressed: () => _showInfo(context)),
        ],
      ),
      body: Column(
        children: [
          // Prompt chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: _prompts.map((p) => GestureDetector(
                onTap: () => _sendMessage(p),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D6A4F).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF2D6A4F).withOpacity(0.3)),
                  ),
                  child: Text(p, style: const TextStyle(fontSize: 12, color: Color(0xFF2D6A4F), fontWeight: FontWeight.w500)),
                ),
              )).toList(),
            ),
          ),
          if (_errorMessage != null)
            Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.red.shade400, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(_errorMessage!, style: TextStyle(fontSize: 13, color: Colors.red.shade700))),
                ],
              ),
            ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (_, i) {
                if (i == _messages.length && _isTyping) return const _TypingIndicator();
                return _ChatBubble(message: _messages[i]);
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -4))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: _isTyping ? null : _sendMessage,
                    enabled: !_isTyping,
                    decoration: InputDecoration(
                      hintText: _isTyping ? 'Morni is thinking...' : 'ask morni anything...',
                      hintStyle: TextStyle(color: Colors.grey.shade400),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    ),
                    textInputAction: TextInputAction.send,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _isTyping ? null : () => _sendMessage(_controller.text),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      gradient: _isTyping
                          ? LinearGradient(colors: [Colors.grey.shade300, Colors.grey.shade300])
                          : const LinearGradient(colors: [Color(0xFF2D6A4F), Color(0xFF52B788)]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showInfo(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('🦚 About Morni', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            const Text(
              'Morni is your AI heritage language companion — warm, patient, and culturally rooted. Powered by Gemini 2.0 Flash.\n\nShe remembers your whole conversation, adapts to your chosen language, and connects you to the culture behind every word.',
              style: TextStyle(fontSize: 15, height: 1.6, color: AppTheme.textMid),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12)),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🔑 API Key location:', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  SizedBox(height: 4),
                  Text('lib/core/services/gemini_service.dart\nconst String apiKey = \'YOUR_GEMINI_API_KEY\';',
                    style: TextStyle(fontSize: 12, fontFamily: 'monospace', color: AppTheme.textMid)),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final ChatMessage message;
  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF2D6A4F), Color(0xFF52B788)]),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(child: Text('🦚', style: TextStyle(fontSize: 16))),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: message.isUser ? AppTheme.primary : Colors.white,
                borderRadius: BorderRadius.circular(20).copyWith(
                  bottomLeft: message.isUser ? const Radius.circular(20) : const Radius.circular(4),
                  bottomRight: message.isUser ? const Radius.circular(4) : const Radius.circular(20),
                ),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Text(
                message.text,
                style: TextStyle(fontSize: 15, color: message.isUser ? Colors.white : AppTheme.textDark, height: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypingIndicator extends StatefulWidget {
  const _TypingIndicator();
  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat();
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF2D6A4F), Color(0xFF52B788)]),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(child: Text('🦚', style: TextStyle(fontSize: 16))),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (_, __) => Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(3, (i) {
                  final opacity = ((_ctrl.value * 3 - i).clamp(0.0, 1.0) * 0.8 + 0.2).clamp(0.2, 1.0);
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    width: 7, height: 7,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2D6A4F).withOpacity(opacity),
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
