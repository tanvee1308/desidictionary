import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/user_provider.dart';
import '../../core/providers/vocabulary_provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/gemini_service.dart';
import '../../data/models/word_model.dart';

class StageScreen extends StatefulWidget {
  final int stageId;
  const StageScreen({super.key, required this.stageId});

  @override
  State<StageScreen> createState() => _StageScreenState();
}

class _StageScreenState extends State<StageScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  bool _showScript = false;
  bool _isCompleted = false;
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;

  // Gemini AI extras
  String? _aiCulturalNote;
  String? _aiPronunciationTip;
  bool _loadingAiNote = false;

  VocabStage? _stage;
  String _language = 'Hindi';

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOut),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;
    _language = extra?['language'] ?? context.read<UserProvider>().user.selectedLanguage;
    final stages = context.read<VocabularyProvider>().getStagesForLanguage(_language);
    try {
      _stage = stages.firstWhere((s) => s.id == widget.stageId);
    } catch (_) {
      _stage = stages.isNotEmpty ? stages.first : null;
    }
    _fetchAiExtras();
  }

  Future<void> _fetchAiExtras() async {
    if (_stage == null) return;
    final word = _stage!.words[_currentIndex];
    setState(() { _loadingAiNote = true; _aiCulturalNote = null; _aiPronunciationTip = null; });
    try {
      final results = await Future.wait([
        GeminiService.wordCulturalNote(
          word: word.english,
          transliteration: word.transliteration,
          language: word.language,
          category: word.category.name,
        ),
        GeminiService.pronunciationTip(
          transliteration: word.transliteration,
          language: word.language,
        ),
      ]);
      if (mounted) {
        setState(() {
          _aiCulturalNote = results[0];
          _aiPronunciationTip = results[1];
          _loadingAiNote = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingAiNote = false);
    }
  }

  void _flip() {
    setState(() => _showScript = !_showScript);
    _showScript ? _flipController.forward() : _flipController.reverse();
  }

  void _next(BuildContext context) {
    final word = _stage?.words[_currentIndex];
    if (word != null) {
      context.read<VocabularyProvider>().markWordLearned(_language, widget.stageId, word.id);
      context.read<UserProvider>().addXp(AppConstants.xpPerWord);
    }
    if (_currentIndex < (_stage?.words.length ?? 1) - 1) {
      setState(() { _currentIndex++; _showScript = false; });
      _flipController.reverse();
      _fetchAiExtras();
    } else {
      context.read<VocabularyProvider>().completeStage(_language, widget.stageId);
      context.read<UserProvider>().addXp(_stage?.xpReward ?? 0);
      _checkBadges(context);
      setState(() => _isCompleted = true);
    }
  }

  void _checkBadges(BuildContext context) {
    final user = context.read<UserProvider>();
    if (!user.hasBadge(AppConstants.badgeFirstWord)) user.earnBadge(AppConstants.badgeFirstWord);
    final count = context.read<VocabularyProvider>().completedStageCount(_language);
    if (count >= 5 && !user.hasBadge(AppConstants.badgeStage5)) user.earnBadge(AppConstants.badgeStage5);
    if (count >= 10 && !user.hasBadge(AppConstants.badgeStage10)) user.earnBadge(AppConstants.badgeStage10);
  }

  @override
  Widget build(BuildContext context) {
    if (_stage == null) return const Scaffold(body: Center(child: Text('Stage not found')));
    if (_isCompleted) return _CompletionScreen(stage: _stage!, language: _language);

    final word = _stage!.words[_currentIndex];
    final color = LanguageColors.primary[_language] ?? AppTheme.primary;
    final progress = (_currentIndex + 1) / _stage!.words.length;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => context.pop()),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_stage!.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            Text('$_language · ${_currentIndex + 1} of ${_stage!.words.length}',
              style: const TextStyle(fontSize: 12, color: AppTheme.textLight)),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(value: progress, backgroundColor: Colors.grey.shade100, color: color, minHeight: 4),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 8),
            // Flashcard
            GestureDetector(
              onTap: _flip,
              child: AnimatedBuilder(
                animation: _flipAnimation,
                builder: (_, __) {
                  final angle = _flipAnimation.value * 3.14159;
                  return Transform(
                    transform: Matrix4.rotationY(angle),
                    alignment: Alignment.center,
                    child: angle <= 1.57
                        ? _CardFront(word: word, color: color)
                        : Transform(
                            transform: Matrix4.rotationY(3.14159),
                            alignment: Alignment.center,
                            child: _CardBack(word: word, color: color),
                          ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _showScript ? 'tap to flip back' : 'tap card to reveal script',
              style: const TextStyle(color: AppTheme.textLight, fontSize: 13),
            ),
            const SizedBox(height: 20),

            // Gemini AI extras
            _AiExtrasPanel(
              loadingAiNote: _loadingAiNote,
              aiCulturalNote: _aiCulturalNote,
              aiPronunciationTip: _aiPronunciationTip,
              color: color,
              staticNote: word.culturalNote,
            ),

            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _currentIndex > 0 ? () {
                      setState(() { _currentIndex--; _showScript = false; });
                      _flipController.reverse();
                      _fetchAiExtras();
                    } : null,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey.shade200),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('← back', style: TextStyle(color: AppTheme.textMid)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () => _next(context),
                    style: ElevatedButton.styleFrom(backgroundColor: color),
                    child: Text(_currentIndex < _stage!.words.length - 1 ? 'got it →' : 'finish stage 🎉'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _AiExtrasPanel extends StatelessWidget {
  final bool loadingAiNote;
  final String? aiCulturalNote;
  final String? aiPronunciationTip;
  final Color color;
  final String? staticNote;

  const _AiExtrasPanel({
    required this.loadingAiNote,
    required this.aiCulturalNote,
    required this.aiPronunciationTip,
    required this.color,
    required this.staticNote,
  });

  @override
  Widget build(BuildContext context) {
    if (loadingAiNote) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)),
        child: Row(
          children: [
            SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: color)),
            const SizedBox(width: 12),
            const Text('Gemini is generating cultural insights...', style: TextStyle(fontSize: 13, color: AppTheme.textLight)),
          ],
        ),
      );
    }

    return Column(
      children: [
        if (aiCulturalNote != null)
          _InsightCard(
            emoji: '🌍',
            title: 'cultural insight · gemini',
            content: aiCulturalNote!,
            color: color,
          ),
        if (aiPronunciationTip != null) ...[
          const SizedBox(height: 10),
          _InsightCard(
            emoji: '🗣️',
            title: 'pronunciation tip · gemini',
            content: aiPronunciationTip!,
            color: const Color(0xFF4361EE),
          ),
        ],
        if (staticNote != null && aiCulturalNote == null) ...[
          const SizedBox(height: 10),
          _InsightCard(emoji: '💡', title: 'did you know', content: staticNote!, color: const Color(0xFFE9C46A)),
        ],
      ],
    );
  }
}

class _InsightCard extends StatelessWidget {
  final String emoji, title, content;
  final Color color;
  const _InsightCard({required this.emoji, required this.title, required this.content, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Text(title, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w700, letterSpacing: 0.3)),
            ],
          ),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(fontSize: 14, color: AppTheme.textMid, height: 1.55)),
        ],
      ),
    );
  }
}

class _CardFront extends StatelessWidget {
  final WordModel word;
  final Color color;
  const _CardFront({required this.word, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: color.withOpacity(0.2)),
        boxShadow: [BoxShadow(color: color.withOpacity(0.08), blurRadius: 30, offset: const Offset(0, 10))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
            child: Text(word.category.name, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600)),
          ),
          const SizedBox(height: 28),
          Text(word.english,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppTheme.textDark),
            textAlign: TextAlign.center),
          const SizedBox(height: 20),
          Text(word.transliteration,
            style: TextStyle(fontSize: 22, color: color, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center),
          const SizedBox(height: 20),
          Text('tap to see script', style: TextStyle(fontSize: 13, color: Colors.grey.shade400)),
        ],
      ),
    );
  }
}

class _CardBack extends StatelessWidget {
  final WordModel word;
  final Color color;
  const _CardBack({required this.word, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: color.withOpacity(0.4), blurRadius: 30, offset: const Offset(0, 10))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(word.language, style: const TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500)),
          const SizedBox(height: 28),
          Text(word.script,
            style: const TextStyle(fontSize: 52, color: Colors.white, fontWeight: FontWeight.w700, height: 1.3),
            textAlign: TextAlign.center),
          const SizedBox(height: 20),
          Text(word.transliteration,
            style: const TextStyle(fontSize: 22, color: Colors.white70, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(word.english,
            style: const TextStyle(fontSize: 16, color: Colors.white60),
            textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _CompletionScreen extends StatelessWidget {
  final VocabStage stage;
  final String language;
  const _CompletionScreen({required this.stage, required this.language});

  @override
  Widget build(BuildContext context) {
    final color = LanguageColors.primary[language] ?? AppTheme.primary;
    return Scaffold(
      backgroundColor: color,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 80)),
              const SizedBox(height: 24),
              const Text('stage complete!',
                style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              Text(
                'you learnt ${stage.wordCount} ${stage.title.toLowerCase()} words in $language',
                style: const TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('⭐', style: TextStyle(fontSize: 28)),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Stage complete · ${stage.wordCount} new words',
                          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                        ),
                        const Text(
                          'badges update as you keep going',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.go('/vocabulary'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: color),
                  child: const Text('back to stages'),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => context.go('/home'),
                child: const Text('home', style: TextStyle(color: Colors.white70)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
