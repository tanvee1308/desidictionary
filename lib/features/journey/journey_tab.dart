import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';
import '../../core/providers/content_provider.dart';
import '../../core/services/audio_service.dart';
import '../../data/models/content_model.dart';

class JourneyTab extends StatefulWidget {
  final VoidCallback goLearn;
  const JourneyTab({super.key, required this.goLearn});
  @override State<JourneyTab> createState() => _JourneyTabState();
}

class _JourneyTabState extends State<JourneyTab> {
  int _langIdx = 0;

  static const _langs = [
    {'code': 'hi', 'name': 'Hindi'},
    {'code': 'gu', 'name': 'Gujarati'},
    {'code': 'mr', 'name': 'Marathi'},
    {'code': 'pa', 'name': 'Punjabi'},
  ];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user!;
    final content = context.watch<ContentProvider>();

    // Put user's language first in tabs
    final sorted = [
      _langs.firstWhere((l) => l['code'] == user.langCode, orElse: () => _langs[0]),
      ..._langs.where((l) => l['code'] != user.langCode),
    ];

    // Clamp selection when lang list rebuilds
    final idx = _langIdx.clamp(0, sorted.length - 1);
    final activeLang = sorted[idx];
    final langColor = AppTheme.forCode(activeLang['code']!);

    // Daily pick (date-seeded phrase from first conversations)
    final daily = _dailyPick(content);

    // Progress
    int totalLessons = 0, doneLessons = 0;
    for (int s = 1; s <= 40; s++) {
      final st = content.getStage(s);
      if (st != null) {
        totalLessons += st.lessons.length;
        doneLessons += content.stageDoneCount(s);
      }
    }
    final pct = totalLessons > 0 ? (doneLessons / totalLessons * 100).round() : 0;
    final frac = totalLessons > 0 ? doneLessons / totalLessons : 0.0;

    return CustomScrollView(slivers: [
      SliverAppBar(
        floating: true,
        backgroundColor: AppTheme.ivory,
        elevation: 0,
        titleSpacing: 22,
        toolbarHeight: 68,
        title: Text('Journey',
            style: AppTheme.display(28, color: AppTheme.red)
                .copyWith(fontStyle: FontStyle.italic)),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
        sliver: SliverList(
          delegate: SliverChildListDelegate([
            // ── Daily Pick ──────────────────────────────────────
            if (daily != null)
              _DailyPickCard(phrase: daily, langCode: user.langCode),
            const SizedBox(height: 16),

            // ── Language tabs ───────────────────────────────────
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: sorted.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final l = sorted[i];
                  final active = idx == i;
                  final lc = AppTheme.forCode(l['code']!);
                  return GestureDetector(
                    onTap: () => setState(() => _langIdx = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
                      decoration: BoxDecoration(
                        color: active ? lc : const Color(0xFF2A0E08),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Text(l['name']!,
                          style: AppTheme.body(13,
                              color: active ? Colors.white : const Color(0xFF7A5040),
                              fw: FontWeight.w700)),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // ── Journey Pass ────────────────────────────────────
            _JourneyPassCard(
              langName: activeLang['name']!,
              langColor: langColor,
              days: user.streak,
              words: user.words,
              phrases: content.totalWordsUnlocked,
              pct: pct,
              frac: frac,
              onResume: widget.goLearn,
            ),
            const SizedBox(height: 12),

            // ── Desi Dictionary promo ───────────────────────────
            _DesiBrandCard(),
          ]),
        ),
      ),
    ]);
  }

  Phrase? _dailyPick(ContentProvider c) {
    for (int s = 2; s <= 4; s++) {
      final st = c.getStage(s);
      if (st == null) continue;
      final phrases = st.lessons
          .expand((l) => l.phrases)
          .where((p) => p.type == PType.normal && p.n.length >= 4)
          .toList();
      if (phrases.isEmpty) continue;
      final day = DateTime.now().difference(DateTime(2024)).inDays;
      return phrases[day % phrases.length];
    }
    return null;
  }
}

// ── Daily Pick card ───────────────────────────────────────────
class _DailyPickCard extends StatefulWidget {
  final Phrase phrase;
  final String langCode;
  const _DailyPickCard({required this.phrase, required this.langCode});
  @override State<_DailyPickCard> createState() => _DailyPickCardState();
}

class _DailyPickCardState extends State<_DailyPickCard> {
  bool _playing = false;

  Future<void> _speak() async {
    setState(() => _playing = true);
    await AudioService.speakNative(widget.phrase.n, widget.langCode);
    if (mounted) setState(() => _playing = false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFBD7200), Color(0xFF8A5000)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: const Color(0xFFBD7200).withOpacity(0.35),
              blurRadius: 24,
              offset: const Offset(0, 8))
        ],
      ),
      child: Stack(children: [
        Positioned(
          right: -20,
          bottom: -20,
          child: Opacity(
            opacity: 0.08,
            child: DesiIcon(
                type: DesiIconType.lotus, size: 120, color: Colors.white),
          ),
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.auto_awesome_rounded,
                color: Colors.white, size: 13),
            const SizedBox(width: 6),
            Text('DAILY PICK · HINDI',
                style: AppTheme.body(10,
                    color: Colors.white.withOpacity(0.8),
                    fw: FontWeight.w700,
                    letterSpacing: 1.2)),
            const Spacer(),
            GestureDetector(
              onTap: _speak,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: Colors.white
                        .withOpacity(_playing ? 0.35 : 0.2),
                    shape: BoxShape.circle),
                child: const Icon(Icons.volume_up_rounded,
                    color: Colors.white, size: 20),
              ),
            ),
          ]),
          const SizedBox(height: 14),
          Text(widget.phrase.n,
              style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.2)),
          const SizedBox(height: 6),
          Text(widget.phrase.r,
              style: AppTheme.body(16,
                      color: Colors.white.withOpacity(0.9))
                  .copyWith(fontStyle: FontStyle.italic)),
          const SizedBox(height: 4),
          Text(widget.phrase.e,
              style: AppTheme.body(13,
                  color: Colors.white.withOpacity(0.75))),
        ]),
      ]),
    );
  }
}

// ── Journey Pass card ─────────────────────────────────────────
class _JourneyPassCard extends StatelessWidget {
  final String langName;
  final Color langColor;
  final int days, words, phrases, pct;
  final double frac;
  final VoidCallback onResume;
  const _JourneyPassCard({
    required this.langName,
    required this.langColor,
    required this.days,
    required this.words,
    required this.phrases,
    required this.pct,
    required this.frac,
    required this.onResume,
  });

  String get _motivation {
    if (frac < 0.05) return 'Building momentum';
    if (frac < 0.25) return 'Steady progress';
    if (frac < 0.5) return 'Making great strides';
    if (frac < 0.75) return 'Nearly there';
    return 'Almost complete!';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF5C0A1E), Color(0xFF3A0512)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 28,
              offset: const Offset(0, 8))
        ],
      ),
      child: Stack(children: [
        Positioned(
          right: -14,
          top: -14,
          child: Opacity(
              opacity: 0.06,
              child: DesiIcon(
                  type: DesiIconType.star8,
                  size: 150,
                  color: Colors.white)),
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Header row
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      DesiIcon(
                          type: DesiIconType.trophy,
                          size: 13,
                          color: AppTheme.gold),
                      const SizedBox(width: 6),
                      Text('JOURNEY PASS',
                          style: AppTheme.body(10,
                              color: AppTheme.gold,
                              fw: FontWeight.w700,
                              letterSpacing: 1.2)),
                    ]),
                    const SizedBox(height: 4),
                    Text(langName,
                        style: AppTheme.display(28, color: Colors.white)
                            .copyWith(fontStyle: FontStyle.italic)),
                  ]),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('$pct%',
                  style: AppTheme.display(32, color: AppTheme.gold)),
              Text('complete',
                  style: AppTheme.body(11,
                      color: Colors.white.withOpacity(0.5))),
            ]),
          ]),
          const SizedBox(height: 20),
          // Stats
          Row(children: [
            _stat('$days', 'DAYS'),
            _divider(),
            _stat('$words', 'WORDS'),
            _divider(),
            _stat('$phrases', 'PHRASES'),
          ]),
          const SizedBox(height: 16),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: frac.clamp(0.0, 1.0),
              minHeight: 4,
              backgroundColor: Colors.white.withOpacity(0.14),
              valueColor: const AlwaysStoppedAnimation(AppTheme.gold),
            ),
          ),
          const SizedBox(height: 10),
          Text(_motivation,
              style: AppTheme.body(12,
                  color: Colors.white.withOpacity(0.5))),
          const SizedBox(height: 16),
          // Resume button
          GestureDetector(
            onTap: onResume,
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 11),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                    color: Colors.white.withOpacity(0.4), width: 1.5),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Text('Resume journey',
                    style: AppTheme.body(13,
                        color: Colors.white, fw: FontWeight.w600)),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward,
                    color: Colors.white, size: 14),
              ]),
            ),
          ),
        ]),
      ]),
    );
  }

  Widget _stat(String val, String label) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(val, style: AppTheme.display(22, color: Colors.white)),
        Text(label,
            style: AppTheme.body(9,
                color: Colors.white.withOpacity(0.45),
                fw: FontWeight.w700,
                letterSpacing: 0.8)),
      ]);

  Widget _divider() => Container(
      width: 1,
      height: 32,
      color: Colors.white.withOpacity(0.18),
      margin: const EdgeInsets.symmetric(horizontal: 16));
}

// ── Brand promo card ──────────────────────────────────────────
class _DesiBrandCard extends StatelessWidget {
  const _DesiBrandCard();
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
              colors: [Color(0xFF1C0800), Color(0xFF3A1005)]),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(children: [
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('The Desi Dictionary',
                      style: AppTheme.display(16, color: Colors.white)
                          .copyWith(
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic)),
                  const SizedBox(height: 3),
                  Text('Bridging the gap between the two scripts',
                      style: AppTheme.body(11,
                          color: Colors.white.withOpacity(0.45))),
                ]),
          ),
          Opacity(
            opacity: 0.35,
            child: DesiIcon(
                type: DesiIconType.book,
                size: 44,
                color: Colors.white),
          ),
        ]),
      );
}
