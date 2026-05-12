import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';
import '../../core/providers/content_provider.dart';
import '../../core/services/audio_service.dart';
import '../../data/models/content_model.dart';
import '../morni/morni_tab.dart';

// ── Helper ────────────────────────────────────────────────────
DesiIconType _icon(String name) => switch (name) {
      'wave' => DesiIconType.wave,
      'peacock' => DesiIconType.peacock,
      'star8' => DesiIconType.star8,
      'lotus' => DesiIconType.lotus,
      'elephant' => DesiIconType.elephant,
      'mango' => DesiIconType.mango,
      'leaf' => DesiIconType.leaf,
      'sun' => DesiIconType.sun,
      'home' => DesiIconType.home,
      'arrow' => DesiIconType.arrow,
      'key' => DesiIconType.key,
      'mountain' => DesiIconType.mountain,
      'book' => DesiIconType.book,
      'person' => DesiIconType.person,
      'flame' => DesiIconType.flame,
      'diya' => DesiIconType.diya,
      'chat' => DesiIconType.chat,
      'moon' => DesiIconType.moon,
      'chakra' => DesiIconType.chakra,
      'deer' => DesiIconType.deer,
      'fish' => DesiIconType.fish,
      'tree' => DesiIconType.tree,
      'temple' => DesiIconType.temple,
      'trophy' => DesiIconType.trophy,
      _ => DesiIconType.star8,
    };

// ── Models ────────────────────────────────────────────────────
class _SelStage {
  final Stage stage;
  final Color color;
  _SelStage(this.stage, this.color);
}

class _ActiveSession {
  final Stage stage;
  final Lesson lesson;
  final Color color;
  final String langCode;
  _ActiveSession(
      {required this.stage,
      required this.lesson,
      required this.color,
      required this.langCode});
}

// ── Learn Tab root ────────────────────────────────────────────
class LearnTab extends StatefulWidget {
  const LearnTab({super.key});
  @override
  State<LearnTab> createState() => _LearnTabState();
}

class _LearnTabState extends State<LearnTab> {
  bool _inUnits = false;
  _SelStage? _selStage;
  _ActiveSession? _session;
  bool _showScript = true;

  @override
  Widget build(BuildContext context) {
    // Lesson player (full screen dark red)
    if (_session != null) {
      return Scaffold(
        backgroundColor: const Color(0xFF6E1228),
        body: LessonPlayer(
          session: _session!,
          showScript: _showScript,
          onDone: () => setState(() => _session = null),
        ),
      );
    }

    // Lesson list within a unit
    if (_selStage != null) {
      return Scaffold(
        backgroundColor: AppTheme.ivory,
        body: _LessonList(
          sel: _selStage!,
          showScript: _showScript,
          onBack: () => setState(() => _selStage = null),
          onStart: (sess) => setState(() {
            _selStage = null;
            _session = sess;
          }),
        ),
      );
    }

    // Units map
    if (_inUnits) {
      return Scaffold(
        backgroundColor: AppTheme.ivory,
        body: _StageMap(
          showScript: _showScript,
          onToggleScript: () =>
              setState(() => _showScript = !_showScript),
          onSelectStage: (s) => setState(() => _selStage = s),
          onBack: () => setState(() => _inUnits = false),
        ),
      );
    }

    // Hub (default view)
    return _LearnHub(
      onUnits: () => setState(() => _inUnits = true),
      onMorni: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const MorniTab()),
      ),
    );
  }
}

// ── Learning Hub ──────────────────────────────────────────────
class _LearnHub extends StatefulWidget {
  final VoidCallback onUnits;
  final VoidCallback onMorni;
  const _LearnHub({required this.onUnits, required this.onMorni});
  @override
  State<_LearnHub> createState() => _LearnHubState();
}

class _LearnHubState extends State<_LearnHub> {
  bool _langMenuOpen = false;

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user!;
    final content = context.watch<ContentProvider>();

    // Current unit progress label
    final next = content.nextLesson;
    final unitLabel = next != null
        ? 'UNIT ${next.stage} OF ${kStageMetadata.length} · ${user.langName}'
        : '${user.langName} · All units complete';

    return Stack(children: [
      CustomScrollView(slivers: [
        SliverAppBar(
          floating: true,
          backgroundColor: AppTheme.ivory,
          elevation: 0,
          titleSpacing: 22,
          toolbarHeight: 72,
          title: Row(children: [
            Expanded(
              child: Text('Your learning hub',
                  style:
                      AppTheme.display(22, color: AppTheme.textDark)),
            ),
            GestureDetector(
              onTap: () => setState(() => _langMenuOpen = !_langMenuOpen),
              child: Container(
                padding: const EdgeInsets.all(8),
                child: Icon(Icons.translate_rounded,
                    color: AppTheme.textDark, size: 24),
              ),
            ),
          ]),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // ── LEARN ─────────────────────────────────────
              _HubSectionLabel('LEARN'),
              const SizedBox(height: 10),
              _UnitsCard(label: unitLabel, onTap: widget.onUnits),
              const SizedBox(height: 20),

              // ── PRACTICE ──────────────────────────────────
              _HubSectionLabel('PRACTICE'),
              const SizedBox(height: 10),
              _MorniCard(onTap: widget.onMorni),
              const SizedBox(height: 20),

              // ── REVISE ────────────────────────────────────
              _HubSectionLabel('REVISE'),
              const SizedBox(height: 10),
              Row(children: [
                Expanded(
                  child: _DictionaryCard(
                      onTap: () => _showComingSoon(context, 'My Dictionary')),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _TraceCard(
                      onTap: () => _showComingSoon(context, 'Trace')),
                ),
              ]),
              const SizedBox(height: 20),

              // ── PROMO ─────────────────────────────────────
              _UnlockCard(),
            ]),
          ),
        ),
      ]),

      // Language dropdown overlay
      if (_langMenuOpen)
        Positioned(
          top: 0,
          right: 0,
          child: GestureDetector(
            onTap: () => setState(() => _langMenuOpen = false),
            behavior: HitTestBehavior.opaque,
            child: Container(
              color: Colors.transparent,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
            ),
          ),
        ),
      if (_langMenuOpen)
        Positioned(
          top: 60,
          right: 16,
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: 160,
              decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _kLangs.map((l) {
                  final active = l['code'] ==
                      context.read<ContentProvider>().langCode;
                  return GestureDetector(
                    onTap: () {
                      context
                          .read<ContentProvider>()
                          .setLanguage(l['code']!);
                      setState(() => _langMenuOpen = false);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 14),
                      child: Row(children: [
                        if (active)
                          const Icon(Icons.check,
                              size: 16, color: AppTheme.red)
                        else
                          const SizedBox(width: 16),
                        const SizedBox(width: 8),
                        Text(l['name']!,
                            style: AppTheme.body(14,
                                color: active
                                    ? AppTheme.red
                                    : AppTheme.textDark,
                                fw: active
                                    ? FontWeight.w700
                                    : FontWeight.w400)),
                      ]),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
    ]);
  }

  void _showComingSoon(BuildContext ctx, String name) {
    ScaffoldMessenger.of(ctx).showSnackBar(
      SnackBar(
        content: Text('$name coming soon'),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

// ── Hub section label ─────────────────────────────────────────
class _HubSectionLabel extends StatelessWidget {
  final String text;
  const _HubSectionLabel(this.text);
  @override
  Widget build(BuildContext context) => Text(text,
      style: AppTheme.body(11,
          color: AppTheme.textFaint,
          fw: FontWeight.w700,
          letterSpacing: 1.4));
}

// ── Units & lessons card ──────────────────────────────────────
class _UnitsCard extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _UnitsCard({required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
                colors: [Color(0xFF4A0818), Color(0xFF2E0410)]),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Stack(children: [
            Positioned(
              right: -12,
              bottom: -8,
              child: Opacity(
                opacity: 0.12,
                child: DesiIcon(
                    type: DesiIconType.book,
                    size: 80,
                    color: Colors.white),
              ),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label,
                  style: AppTheme.body(10,
                      color: Colors.white.withOpacity(0.55),
                      fw: FontWeight.w700,
                      letterSpacing: 0.8)),
              const SizedBox(height: 6),
              Text('units & lessons',
                  style: AppTheme.display(22, color: Colors.white)
                      .copyWith(fontStyle: FontStyle.italic)),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                      color: Colors.white.withOpacity(0.5), width: 1.5),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Continue',
                      style: AppTheme.body(13,
                          color: Colors.white, fw: FontWeight.w600)),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward,
                      color: Colors.white, size: 14),
                ]),
              ),
            ]),
          ]),
        ),
      );
}

// ── Morni card ────────────────────────────────────────────────
class _MorniCard extends StatelessWidget {
  final VoidCallback onTap;
  const _MorniCard({required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.teal,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Stack(children: [
            Positioned(
              right: -8,
              bottom: -4,
              child: Opacity(
                opacity: 0.5,
                child: DesiIcon(
                    type: DesiIconType.peacock,
                    size: 90,
                    color: Colors.white.withOpacity(0.6),
                    fillColor: Colors.white.withOpacity(0.1)),
              ),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('morni',
                  style: AppTheme.display(24, color: Colors.white)
                      .copyWith(fontStyle: FontStyle.italic)),
              const SizedBox(height: 4),
              Text('Your AI conversation partner',
                  style: AppTheme.body(13,
                      color: Colors.white.withOpacity(0.8))),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                      color: Colors.white.withOpacity(0.5), width: 1.5),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Start chatting',
                      style: AppTheme.body(13,
                          color: Colors.white, fw: FontWeight.w600)),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward,
                      color: Colors.white, size: 14),
                ]),
              ),
            ]),
          ]),
        ),
      );
}

// ── My Dictionary card ────────────────────────────────────────
class _DictionaryCard extends StatelessWidget {
  final VoidCallback onTap;
  const _DictionaryCard({required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppTheme.gold,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Stack(children: [
            Positioned(
              right: -10,
              bottom: -10,
              child: Opacity(
                opacity: 0.18,
                child: DesiIcon(
                    type: DesiIconType.chakra,
                    size: 70,
                    color: Colors.white),
              ),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('my dictionary',
                  style: AppTheme.display(18, color: Colors.white)
                      .copyWith(fontStyle: FontStyle.italic)),
              const SizedBox(height: 4),
              Text('saved words\n& phrases',
                  style: AppTheme.body(11,
                      color: Colors.white.withOpacity(0.8))),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                      color: Colors.white.withOpacity(0.5), width: 1.5),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Open',
                      style: AppTheme.body(12,
                          color: Colors.white, fw: FontWeight.w600)),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward,
                      color: Colors.white, size: 13),
                ]),
              ),
            ]),
          ]),
        ),
      );
}

// ── Trace card ────────────────────────────────────────────────
class _TraceCard extends StatelessWidget {
  final VoidCallback onTap;
  const _TraceCard({required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF1C1008),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Stack(children: [
            Positioned(
              right: -8,
              bottom: -8,
              child: Opacity(
                opacity: 0.2,
                child: DesiIcon(
                    type: DesiIconType.arrow,
                    size: 60,
                    color: Colors.white),
              ),
            ),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('trace',
                  style: AppTheme.display(18, color: Colors.white)
                      .copyWith(fontStyle: FontStyle.italic)),
              const SizedBox(height: 4),
              Text('script\npractice',
                  style: AppTheme.body(11,
                      color: Colors.white.withOpacity(0.7))),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                      color: Colors.white.withOpacity(0.4), width: 1.5),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Open',
                      style: AppTheme.body(12,
                          color: Colors.white, fw: FontWeight.w600)),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward,
                      color: Colors.white, size: 13),
                ]),
              ),
            ]),
          ]),
        ),
      );
}

// ── Unlock promo card ─────────────────────────────────────────
class _UnlockCard extends StatelessWidget {
  const _UnlockCard();
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
              colors: [Color(0xFF5C0A1E), Color(0xFF3A0512)]),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Stack(children: [
          Positioned(
            right: -10,
            bottom: -10,
            child: Opacity(
              opacity: 0.12,
              child: DesiIcon(
                  type: DesiIconType.trophy,
                  size: 80,
                  color: Colors.white),
            ),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('unlock the full journey',
                style: AppTheme.display(18, color: Colors.white)
                    .copyWith(fontStyle: FontStyle.italic)),
            const SizedBox(height: 6),
            Text(
                'Every stage and lesson, all revision tools, and a higher daily Morni cap when you\'re ready to go deeper.',
                style: AppTheme.body(12,
                    color: Colors.white.withOpacity(0.65),
                    height: 1.6)),
            const SizedBox(height: 14),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                    color: Colors.white.withOpacity(0.5), width: 1.5),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.add, color: Colors.white, size: 14),
                const SizedBox(width: 4),
                Text('Unlock',
                    style: AppTheme.body(13,
                        color: Colors.white, fw: FontWeight.w600)),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward,
                    color: Colors.white, size: 14),
              ]),
            ),
          ]),
        ]),
      );
}

// ── Stage Map ─────────────────────────────────────────────────
class _StageMap extends StatefulWidget {
  final bool showScript;
  final VoidCallback onToggleScript;
  final ValueChanged<_SelStage> onSelectStage;
  final VoidCallback onBack;
  const _StageMap(
      {required this.showScript,
      required this.onToggleScript,
      required this.onSelectStage,
      required this.onBack});
  @override
  State<_StageMap> createState() => _StageMapState();
}

class _StageMapState extends State<_StageMap> {
  int? _expanded;

  @override
  Widget build(BuildContext context) {
    final content = context.watch<ContentProvider>();
    final user = context.watch<UserProvider>().user!;
    return Stack(children: [
      CustomScrollView(slivers: [
        SliverAppBar(
          floating: true,
          backgroundColor: AppTheme.ivory,
          elevation: 0,
          leading: GestureDetector(
            onTap: widget.onBack,
            child: Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: AppTheme.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.border)),
              child: Center(
                  child: DesiIcon(
                      type: DesiIconType.arrow,
                      size: 16,
                      color: AppTheme.textDark)),
            ),
          ),
          titleSpacing: 0,
          toolbarHeight: 68,
          title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("${user.name}'s journey",
                style: AppTheme.display(20, color: AppTheme.textDark)
                    .copyWith(fontStyle: FontStyle.italic)),
            Text(
                '${kStageMetadata.length} units · ${content.langCode == 'hi' ? 'Hindi' : content.langCode.toUpperCase()}',
                style: AppTheme.body(12, color: AppTheme.textLight)),
          ]),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: IconButton(
                icon: Icon(Icons.translate_rounded,
                    color: AppTheme.textDark, size: 22),
                onPressed: widget.onToggleScript,
                tooltip: 'Toggle script',
              ),
            ),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 4, 22, 100),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, idx) {
                final meta = kStageMetadata[idx];
                final sc = stageColor(meta.$5);
                final iconT = _icon(meta.$4);
                final prog = content.stageProgressFraction(meta.$1);
                final isOpen = _expanded == meta.$1;
                return _StageRow(
                  meta: meta,
                  sc: sc,
                  iconT: iconT,
                  prog: prog,
                  isOpen: isOpen,
                  onToggle: () =>
                      setState(() => _expanded = isOpen ? null : meta.$1),
                  onSelect: (stage) =>
                      widget.onSelectStage(_SelStage(stage, sc)),
                  content: content,
                );
              },
              childCount: kStageMetadata.length,
            ),
          ),
        ),
      ]),
    ]);
  }
}

// ── Stage Row ─────────────────────────────────────────────────
class _StageRow extends StatelessWidget {
  final (int, String, String, String, String) meta;
  final Color sc;
  final DesiIconType iconT;
  final double prog;
  final bool isOpen;
  final VoidCallback onToggle;
  final ValueChanged<Stage> onSelect;
  final ContentProvider content;
  const _StageRow(
      {required this.meta,
      required this.sc,
      required this.iconT,
      required this.prog,
      required this.isOpen,
      required this.onToggle,
      required this.onSelect,
      required this.content});

  @override
  Widget build(BuildContext context) {
    final stage = content.getStage(meta.$1);
    final done = content.stageDoneCount(meta.$1);
    final total = stage?.lessons.length ?? 20;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(children: [
        GestureDetector(
          onTap: onToggle,
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: isOpen ? sc : AppTheme.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: isOpen ? sc : AppTheme.border,
                  width: isOpen ? 0 : 1),
            ),
            child: Row(children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isOpen
                      ? Colors.white.withOpacity(0.2)
                      : (prog > 0 ? sc.withOpacity(0.15) : AppTheme.ivoryD),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: prog >= 1.0
                      ? Icon(Icons.check, size: 16,
                          color: isOpen ? Colors.white : sc)
                      : Text('${meta.$1}',
                          style: AppTheme.body(11,
                              color: isOpen
                                  ? Colors.white
                                  : (prog > 0 ? sc : AppTheme.textLight),
                              fw: FontWeight.w700)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(meta.$2,
                          style: AppTheme.display(15,
                              color: isOpen
                                  ? Colors.white
                                  : AppTheme.textDark)),
                      Text('$done/$total lessons',
                          style: AppTheme.body(10,
                              color: isOpen
                                  ? Colors.white.withOpacity(0.6)
                                  : AppTheme.textLight)),
                    ]),
              ),
              AnimatedRotation(
                duration: const Duration(milliseconds: 200),
                turns: isOpen ? 0.5 : 0.0,
                child: Icon(Icons.keyboard_arrow_down,
                    size: 20,
                    color: isOpen
                        ? Colors.white.withOpacity(0.7)
                        : AppTheme.textFaint),
              ),
            ]),
          ),
        ),
        if (isOpen && stage != null)
          Padding(
            padding: const EdgeInsets.only(left: 8, top: 6),
            child: Column(children: [
              ...stage.lessons.take(4).map((l) {
                final isDone = content.isLessonDone(meta.$1, l.number);
                return GestureDetector(
                  onTap: () => onSelect(stage),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 5),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 11),
                    decoration: BoxDecoration(
                      color: isDone ? sc.withOpacity(0.06) : AppTheme.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: isDone
                              ? sc.withOpacity(0.3)
                              : AppTheme.border),
                    ),
                    child: Row(children: [
                      Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: isDone ? sc : AppTheme.ivoryD,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: isDone
                              ? const Icon(Icons.check,
                                  size: 14, color: Colors.white)
                              : Text('${l.number}',
                                  style: AppTheme.body(10,
                                      color: AppTheme.textLight,
                                      fw: FontWeight.w700)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                          child: Text(l.title,
                              style: AppTheme.body(12,
                                  color: AppTheme.textDark,
                                  fw: FontWeight.w600))),
                      Icon(Icons.chevron_right,
                          size: 18, color: AppTheme.textFaint),
                    ]),
                  ),
                );
              }),
              if (stage.lessons.length > 4)
                GestureDetector(
                  onTap: () => onSelect(stage),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4, bottom: 6),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('See all ${stage.lessons.length} lessons',
                              style: AppTheme.body(12,
                                  color: sc, fw: FontWeight.w700)),
                          const SizedBox(width: 4),
                          Icon(Icons.arrow_forward, size: 14, color: sc),
                        ]),
                  ),
                ),
            ]),
          ),
      ]),
    );
  }
}

// ── Lesson List ───────────────────────────────────────────────
class _LessonList extends StatelessWidget {
  final _SelStage sel;
  final bool showScript;
  final VoidCallback onBack;
  final ValueChanged<_ActiveSession> onStart;
  const _LessonList(
      {required this.sel,
      required this.showScript,
      required this.onBack,
      required this.onStart});

  @override
  Widget build(BuildContext context) {
    final content = context.watch<ContentProvider>();
    final sc = sel.color;
    return CustomScrollView(slivers: [
      SliverAppBar(
        floating: true,
        backgroundColor: AppTheme.ivory,
        elevation: 0,
        leading: GestureDetector(
          onTap: onBack,
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: AppTheme.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.border)),
            child: Center(
                child: DesiIcon(
                    type: DesiIconType.arrow,
                    size: 16,
                    color: AppTheme.textDark)),
          ),
        ),
        titleSpacing: 0,
        toolbarHeight: 72,
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('UNIT ${sel.stage.number} OF ${kStageMetadata.length} · ${content.langCode.toUpperCase()}',
              style: AppTheme.body(10,
                  color: AppTheme.textFaint,
                  fw: FontWeight.w700,
                  letterSpacing: 1)),
          Text(sel.stage.title,
              style: AppTheme.display(18, color: AppTheme.textDark)),
        ]),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: Container(
              height: 4,
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      colors: [sc, sc.withOpacity(0.5)]))),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(22, 12, 22, 100),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (_, i) {
              final lesson = sel.stage.lessons[i];
              final isDone =
                  content.isLessonDone(sel.stage.number, lesson.number);
              return GestureDetector(
                onTap: () => onStart(_ActiveSession(
                    stage: sel.stage,
                    lesson: lesson,
                    color: sc,
                    langCode: content.langCode)),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppTheme.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color:
                            isDone ? sc.withOpacity(0.35) : AppTheme.border,
                        width: 1.5),
                  ),
                  child: Row(children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isDone ? sc : AppTheme.ivoryD,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: isDone
                            ? const Icon(Icons.check,
                                size: 18, color: Colors.white)
                            : Text('${lesson.number}',
                                style: AppTheme.body(13,
                                    color: AppTheme.textLight,
                                    fw: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(lesson.title,
                                style: AppTheme.display(15,
                                    color: AppTheme.textDark)),
                            Text('${lesson.phrases.length} phrases',
                                style: AppTheme.body(11,
                                    color: AppTheme.textLight)),
                          ]),
                    ),
                    Icon(isDone ? Icons.check_circle_outline : Icons.chevron_right,
                        size: 20,
                        color: isDone ? sc : AppTheme.textFaint),
                  ]),
                ),
              );
            },
            childCount: sel.stage.lessons.length,
          ),
        ),
      ),
    ]);
  }
}

// ── Lesson Player (new dark red design) ───────────────────────
class LessonPlayer extends StatefulWidget {
  final _ActiveSession session;
  final bool showScript;
  final VoidCallback onDone;
  const LessonPlayer(
      {super.key,
      required this.session,
      required this.showScript,
      required this.onDone});
  @override
  State<LessonPlayer> createState() => _LessonPlayerState();
}

class _LessonPlayerState extends State<LessonPlayer> {
  int _idx = 0;
  bool _scriptMode = true; // true = show script, false = show romanisation
  bool _speaking = false;

  Phrase get p => widget.session.lesson.phrases[_idx];
  bool get atEnd => _idx >= widget.session.lesson.phrases.length - 1;
  Color get sc => widget.session.color;
  String get langCode => widget.session.langCode;
  double get pct => (_idx + 1) / widget.session.lesson.phrases.length;

  bool get _isTheory =>
      p.type == PType.culture || p.type == PType.nuance;

  Future<void> _speak() async {
    if (_isTheory) return;
    setState(() => _speaking = true);
    await AudioService.speakNative(p.n, langCode);
    if (mounted) setState(() => _speaking = false);
  }

  void _next() {
    if (atEnd) {
      _finish();
    } else {
      setState(() => _idx++);
    }
  }

  Future<void> _finish() async {
    await context
        .read<ContentProvider>()
        .markDone(widget.session.stage.number, widget.session.lesson.number);
    await context
        .read<UserProvider>()
        .addWords(widget.session.lesson.phrases.length);
    widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.session.lesson.phrases.length;
    return SafeArea(
      child: Column(children: [
        // ── Header ──────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Row(children: [
            GestureDetector(
              onTap: widget.onDone,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                    child: Icon(Icons.arrow_back_ios_new,
                        color: Colors.white, size: 16)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(children: [
                Text(widget.session.lesson.title,
                    style: AppTheme.display(16, color: Colors.white)
                        .copyWith(fontStyle: FontStyle.italic),
                    textAlign: TextAlign.center),
                Text(langCode == 'hi' ? 'Hindi' : langCode.toUpperCase(),
                    style: AppTheme.body(12,
                        color: Colors.white.withOpacity(0.55)),
                    textAlign: TextAlign.center),
              ]),
            ),
            const SizedBox(width: 48),
          ]),
        ),
        // ── Progress ────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(children: [
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                      '${(_idx + 1).toString().padLeft(2, '0')} OF $total',
                      style: AppTheme.body(11,
                          color: AppTheme.gold,
                          fw: FontWeight.w700,
                          letterSpacing: 0.5)),
                  Text('${(pct * 100).round()}%',
                      style: AppTheme.body(11,
                          color: AppTheme.gold, fw: FontWeight.w700)),
                ]),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: pct,
                minHeight: 3,
                backgroundColor: Colors.white.withOpacity(0.15),
                valueColor:
                    const AlwaysStoppedAnimation(AppTheme.gold),
              ),
            ),
          ]),
        ),
        // ── Card content ────────────────────────────────────
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            child: _isTheory
                ? _TheoryCard(key: ValueKey(_idx), phrase: p)
                : _TogetherCard(
                    key: ValueKey(_idx),
                    phrase: p,
                    scriptMode: _scriptMode,
                    onToggleScript: () =>
                        setState(() => _scriptMode = !_scriptMode),
                    speaking: _speaking,
                    onSpeak: _speak,
                  ),
          ),
        ),
        // ── Navigation ──────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(32, 8, 32, 24),
          child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _NavCircle(
                  icon: Icons.arrow_back_ios_new,
                  enabled: _idx > 0,
                  onTap: () => setState(() => _idx--),
                ),
                _NavCircle(
                  icon: atEnd ? Icons.check : Icons.arrow_forward_ios,
                  enabled: true,
                  onTap: _next,
                  highlight: atEnd,
                ),
              ]),
        ),
      ]),
    );
  }
}

// ── Together card (pronunciation/phrase) ─────────────────────
class _TogetherCard extends StatelessWidget {
  final Phrase phrase;
  final bool scriptMode;
  final VoidCallback onToggleScript;
  final bool speaking;
  final VoidCallback onSpeak;
  const _TogetherCard({
    super.key,
    required this.phrase,
    required this.scriptMode,
    required this.onToggleScript,
    required this.speaking,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('TOGETHER',
                style: AppTheme.body(10,
                    color: AppTheme.gold.withOpacity(0.8),
                    fw: FontWeight.w700,
                    letterSpacing: 1.5)),
            const SizedBox(height: 4),
            Text('Grouped sounds',
                style: AppTheme.display(18, color: Colors.white)
                    .copyWith(fontStyle: FontStyle.italic)),
            const SizedBox(height: 20),
            // Script toggle
            GestureDetector(
              onTap: onToggleScript,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('abc',
                      style: AppTheme.body(13,
                          color: !scriptMode
                              ? Colors.white
                              : Colors.white.withOpacity(0.4),
                          fw: !scriptMode
                              ? FontWeight.w700
                              : FontWeight.w400)),
                  Container(
                      width: 1,
                      height: 14,
                      color: Colors.white.withOpacity(0.3),
                      margin:
                          const EdgeInsets.symmetric(horizontal: 10)),
                  Column(children: [
                    Text(phrase.n.length == 1 ? phrase.n : 'अ',
                        style: TextStyle(
                            fontSize: 13,
                            color: scriptMode
                                ? Colors.white
                                : Colors.white.withOpacity(0.4),
                            fontWeight: scriptMode
                                ? FontWeight.bold
                                : FontWeight.normal)),
                    if (scriptMode)
                      Container(
                          width: 14,
                          height: 2,
                          color: AppTheme.gold),
                  ]),
                ]),
              ),
            ),
            const SizedBox(height: 28),
            // Large character / romanisation
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: scriptMode
                  ? Text(phrase.n,
                      key: const ValueKey('script'),
                      style: const TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.1))
                  : Text(phrase.r,
                      key: const ValueKey('roman'),
                      style: AppTheme.body(60, color: Colors.white,
                          fw: FontWeight.w700)),
            ),
            const SizedBox(height: 14),
            Text(phrase.r,
                style: AppTheme.body(22,
                        color: AppTheme.gold)
                    .copyWith(fontStyle: FontStyle.italic)),
            const SizedBox(height: 8),
            Text(phrase.e,
                textAlign: TextAlign.center,
                style: AppTheme.body(15,
                    color: Colors.white.withOpacity(0.75),
                    height: 1.5)),
            const SizedBox(height: 28),
            // Audio button
            GestureDetector(
              onTap: onSpeak,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: speaking ? AppTheme.saffron : AppTheme.gold,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                        color: AppTheme.gold.withOpacity(0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 4))
                  ],
                ),
                child: const Center(
                    child: Icon(Icons.volume_up_rounded,
                        color: Color(0xFF1C0800), size: 28)),
              ),
            ),
          ]),
    );
  }
}

// ── Theory card (text explanation) ───────────────────────────
class _TheoryCard extends StatelessWidget {
  final Phrase phrase;
  const _TheoryCard({super.key, required this.phrase});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 8),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('THEORY',
                style: AppTheme.body(10,
                    color: AppTheme.gold.withOpacity(0.8),
                    fw: FontWeight.w700,
                    letterSpacing: 1.5)),
            const SizedBox(height: 4),
            Text('Read · no audio',
                style: AppTheme.display(18, color: Colors.white)
                    .copyWith(fontStyle: FontStyle.italic)),
            if (phrase.n.isNotEmpty) ...[
              const SizedBox(height: 28),
              Text(phrase.n,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.2)),
            ],
            const SizedBox(height: 20),
            Text(phrase.e,
                textAlign: TextAlign.center,
                style: AppTheme.body(15,
                    color: Colors.white.withOpacity(0.8),
                    height: 1.7)),
            if (phrase.nuance != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(phrase.nuance!,
                    textAlign: TextAlign.center,
                    style: AppTheme.body(13,
                        color: Colors.white.withOpacity(0.65),
                        height: 1.6)),
              ),
            ],
          ]),
    );
  }
}

// ── Nav circle button ─────────────────────────────────────────
class _NavCircle extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final bool highlight;
  final VoidCallback onTap;
  const _NavCircle(
      {required this.icon,
      required this.enabled,
      required this.onTap,
      this.highlight = false});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: enabled ? onTap : null,
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: highlight
                ? AppTheme.gold
                : Colors.white.withOpacity(enabled ? 0.15 : 0.07),
            shape: BoxShape.circle,
          ),
          child: Center(
              child: Icon(icon,
                  color: highlight
                      ? const Color(0xFF1C0800)
                      : Colors.white
                          .withOpacity(enabled ? 0.9 : 0.3),
                  size: 20)),
        ),
      );
}

const _kLangs = [
  {'code': 'hi', 'name': 'Hindi'},
  {'code': 'gu', 'name': 'Gujarati'},
  {'code': 'mr', 'name': 'Marathi'},
  {'code': 'pa', 'name': 'Punjabi'},
];
