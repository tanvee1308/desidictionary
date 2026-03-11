import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/user_provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/gemini_service.dart';

class HandwritingScreen extends StatefulWidget {
  const HandwritingScreen({super.key});

  @override
  State<HandwritingScreen> createState() => _HandwritingScreenState();
}

class _HandwritingScreenState extends State<HandwritingScreen> {
  final List<List<Offset?>> _strokes = [];
  List<Offset?> _currentStroke = [];
  bool _isComplete = false;
  int _currentCharIndex = 0;
  String _selectedLanguage = 'Hindi';
  String? _aiTip;
  bool _loadingTip = false;

  @override
  void initState() {
    super.initState();
    _fetchTip();
  }

  Future<void> _fetchTip() async {
    final char = _chars[_currentCharIndex];
    setState(() { _loadingTip = true; _aiTip = null; });
    try {
      final tip = await GeminiService.handwritingTip(
        character: char.char,
        romanisation: char.romanisation,
        language: _selectedLanguage,
      );
      if (mounted) setState(() { _aiTip = tip; _loadingTip = false; });
    } catch (_) {
      if (mounted) setState(() => _loadingTip = false);
    }
  }

  static const Map<String, List<_PracticeChar>> _characters = {
    'Hindi': [
      _PracticeChar(char: 'अ', romanisation: 'a', meaning: 'a (as in "above")'),
      _PracticeChar(char: 'आ', romanisation: 'aa', meaning: 'aa (as in "art")'),
      _PracticeChar(char: 'ए', romanisation: 'e', meaning: 'e (as in "eight")'),
      _PracticeChar(char: 'क', romanisation: 'ka', meaning: 'k/ka'),
      _PracticeChar(char: 'ग', romanisation: 'ga', meaning: 'g/ga'),
      _PracticeChar(char: 'म', romanisation: 'ma', meaning: 'm/ma — as in "Maa"'),
    ],
    'Gujarati': [
      _PracticeChar(char: 'અ', romanisation: 'a', meaning: 'a'),
      _PracticeChar(char: 'ક', romanisation: 'ka', meaning: 'k/ka'),
      _PracticeChar(char: 'ગ', romanisation: 'ga', meaning: 'g/ga'),
    ],
    'Punjabi': [
      _PracticeChar(char: 'ਅ', romanisation: 'a', meaning: 'a'),
      _PracticeChar(char: 'ਕ', romanisation: 'ka', meaning: 'k/ka'),
      _PracticeChar(char: 'ਸ', romanisation: 'sa', meaning: 's/sa'),
    ],
    'Urdu': [
      _PracticeChar(char: 'ا', romanisation: 'alif', meaning: 'a — first letter'),
      _PracticeChar(char: 'ب', romanisation: 'be', meaning: 'b — as in "Bismillah"'),
      _PracticeChar(char: 'م', romanisation: 'meem', meaning: 'm — as in "Maa"'),
    ],
    'Marathi': [
      _PracticeChar(char: 'अ', romanisation: 'a', meaning: 'a'),
      _PracticeChar(char: 'आ', romanisation: 'aa', meaning: 'aa — as in "Aai"'),
      _PracticeChar(char: 'क', romanisation: 'ka', meaning: 'k/ka'),
    ],
  };

  List<_PracticeChar> get _chars => _characters[_selectedLanguage] ?? [];
  _PracticeChar get _currentChar => _chars[_currentCharIndex];

  void _onPanStart(DragStartDetails details) {
    _currentStroke = [details.localPosition];
    setState(() => _strokes.add(_currentStroke));
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() => _currentStroke.add(details.localPosition));
  }

  void _onPanEnd(DragEndDetails _) {
    _currentStroke.add(null);
  }

  void _clear() => setState(() { _strokes.clear(); _currentStroke = []; _isComplete = false; });

  void _submit() {
    setState(() => _isComplete = true);
    context.read<UserProvider>().recordHandwriting();
    if (!context.read<UserProvider>().hasBadge(AppConstants.badgeHandwriting)) {
      context.read<UserProvider>().earnBadge(AppConstants.badgeHandwriting);
    }
  }

  void _next() {
    setState(() {
      _strokes.clear();
      _currentStroke = [];
      _isComplete = false;
      if (_currentCharIndex < _chars.length - 1) {
        _currentCharIndex++;
      }
    });
    _fetchTip();
  }

  @override
  Widget build(BuildContext context) {
    final color = LanguageColors.primary[_selectedLanguage] ?? AppTheme.primary;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('handwriting practice'),
        actions: [
          DropdownButton<String>(
            value: _selectedLanguage,
            underline: const SizedBox(),
            icon: const Icon(Icons.language_rounded, color: AppTheme.textDark),
            onChanged: (lang) {
              if (lang != null) setState(() {
                _selectedLanguage = lang;
                _currentCharIndex = 0;
                _strokes.clear();
                _isComplete = false;
              });
              _fetchTip();
            },
            items: AppConstants.languages
                .where((l) => l != 'Marathi' || true) // All except pure Latin scripts
                .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                .toList(),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Character info
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Text(
                    _currentChar.char,
                    style: TextStyle(fontSize: 64, color: color, fontWeight: FontWeight.w400),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_currentChar.romanisation, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: color)),
                        Text(_currentChar.meaning, style: const TextStyle(fontSize: 14, color: AppTheme.textMid)),
                        const SizedBox(height: 8),
                        Row(
                          children: List.generate(_chars.length, (i) => Container(
                            width: 8, height: 8,
                            margin: const EdgeInsets.only(right: 4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: i == _currentCharIndex ? color : Colors.grey.shade200,
                            ),
                          )),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('trace the character below', style: TextStyle(fontSize: 14, color: AppTheme.textLight)),
            const SizedBox(height: 12),

            // Drawing canvas
            Expanded(
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: _isComplete ? color : Colors.grey.shade100, width: _isComplete ? 2 : 1),
                    ),
                    child: Stack(
                      children: [
                        // Ghost character guide
                        Center(
                          child: Text(
                            _currentChar.char,
                            style: TextStyle(fontSize: 180, color: color.withOpacity(0.06), fontWeight: FontWeight.w400),
                          ),
                        ),
                        // Drawing surface
                        GestureDetector(
                          onPanStart: _isComplete ? null : _onPanStart,
                          onPanUpdate: _isComplete ? null : _onPanUpdate,
                          onPanEnd: _isComplete ? null : _onPanEnd,
                          child: CustomPaint(
                            painter: _HandwritingPainter(strokes: _strokes, color: color),
                            child: Container(),
                          ),
                        ),
                        if (_isComplete)
                          Center(
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(color: color.withOpacity(0.9), borderRadius: BorderRadius.circular(20)),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text('✨', style: TextStyle(fontSize: 40)),
                                  const SizedBox(height: 8),
                                  const Text('great practice!', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                                  Text('+${AppConstants.xpPerHandwriting} xp', style: const TextStyle(color: Colors.white70, fontSize: 14)),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Gemini tip
            if (_loadingTip)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)),
                child: Row(
                  children: [
                    SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: color)),
                    const SizedBox(width: 10),
                    const Text('Gemini is generating a tip...', style: TextStyle(fontSize: 12, color: AppTheme.textLight)),
                  ],
                ),
              )
            else if (_aiTip != null)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color.withOpacity(0.2)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('✍️', style: TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Expanded(child: Text(_aiTip!, style: const TextStyle(fontSize: 13, color: AppTheme.textMid, height: 1.5))),
                  ],
                ),
              ),
            const SizedBox(height: 12),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _clear,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('clear'),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey.shade200),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: _strokes.isEmpty ? null : (_isComplete ? _next : _submit),
                    style: ElevatedButton.styleFrom(backgroundColor: color),
                    child: Text(_isComplete
                        ? (_currentCharIndex < _chars.length - 1 ? 'next character →' : 'all done! 🎉')
                        : 'submit'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PracticeChar {
  final String char;
  final String romanisation;
  final String meaning;

  const _PracticeChar({required this.char, required this.romanisation, required this.meaning});
}

class _HandwritingPainter extends CustomPainter {
  final List<List<Offset?>> strokes;
  final Color color;

  _HandwritingPainter({required this.strokes, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      final path = Path();
      bool started = false;
      for (final point in stroke) {
        if (point == null) {
          started = false;
        } else if (!started) {
          path.moveTo(point.dx, point.dy);
          started = true;
        } else {
          path.lineTo(point.dx, point.dy);
        }
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_HandwritingPainter old) => true;
}
