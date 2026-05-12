import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/shared_widgets.dart';
import '../../core/providers/user_provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});
  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  bool _emailNotifs = true;
  bool _dailyReminder = true;
  // Tracks which languages user has "enabled" — starts with current lang
  late Set<String> _selectedLangs;
  bool _initialised = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialised) {
      final code = context.read<UserProvider>().user?.langCode ?? 'hi';
      _selectedLangs = {code};
      _initialised = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user!;

    final langTagLine = _selectedLangs
        .map(_langName)
        .map((s) => s.toUpperCase())
        .join(' · ');

    return CustomScrollView(slivers: [
      SliverAppBar(
        floating: true,
        backgroundColor: AppTheme.ivory,
        elevation: 0,
        titleSpacing: 22,
        toolbarHeight: 72,
        title: Text('Profile',
            style: AppTheme.display(28, color: AppTheme.textDark)
                .copyWith(fontStyle: FontStyle.italic)),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
        sliver: SliverList(
          delegate: SliverChildListDelegate([
            // ── Language tags ─────────────────────────────────
            Text(langTagLine,
                style: AppTheme.body(11,
                    color: AppTheme.gold,
                    fw: FontWeight.w700,
                    letterSpacing: 0.5)),
            const SizedBox(height: 6),

            // ── Name + email + edit ───────────────────────────
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name,
                          style: AppTheme.display(32, color: AppTheme.textDark)
                              .copyWith(fontStyle: FontStyle.italic)),
                      if (user.email.isNotEmpty)
                        Text(user.email,
                            style: AppTheme.body(13,
                                color: AppTheme.textLight)),
                    ]),
              ),
              const SizedBox(width: 12),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                    color: AppTheme.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.border)),
                child: const Center(
                    child: Icon(Icons.edit_outlined,
                        size: 17, color: AppTheme.textMid)),
              ),
            ]),
            const SizedBox(height: 24),

            // ── Books promo card ──────────────────────────────
            _BooksCard(),
            const SizedBox(height: 24),

            // ── YOUR JOURNEY ──────────────────────────────────
            _SectionHeader('YOUR JOURNEY'),
            const SizedBox(height: 18),

            // Pathway
            Text('Pathway',
                style: AppTheme.body(15,
                    color: AppTheme.textDark, fw: FontWeight.w600)),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                  color: AppTheme.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.border)),
              child: Column(children: [
                _PathwayOption(
                  title: 'Speaking only',
                  sub: 'Listen and speak first.',
                  selected: user.path == 'speak',
                  onTap: () =>
                      context.read<UserProvider>().updatePath('speak'),
                ),
                Divider(height: 1, color: AppTheme.border),
                _PathwayOption(
                  title: 'Reading and writing',
                  sub: 'Adds script, reading, Trace, and speak.',
                  selected: user.path == 'full',
                  onTap: () =>
                      context.read<UserProvider>().updatePath('full'),
                ),
              ]),
            ),
            const SizedBox(height: 20),

            // Languages
            Text('Languages',
                style: AppTheme.body(15,
                    color: AppTheme.textDark, fw: FontWeight.w600)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _kAllLangs.map((l) {
                final sel = _selectedLangs.contains(l['code']);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (sel && _selectedLangs.length > 1) {
                        _selectedLangs = {..._selectedLangs}
                          ..remove(l['code']);
                      } else if (!sel) {
                        _selectedLangs = {..._selectedLangs, l['code']!};
                      }
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 9),
                    decoration: BoxDecoration(
                      color: sel
                          ? AppTheme.red.withOpacity(0.07)
                          : AppTheme.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                          color: sel ? AppTheme.red : AppTheme.border,
                          width: 1.5),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      if (sel) ...[
                        const Icon(Icons.check,
                            size: 13, color: AppTheme.red),
                        const SizedBox(width: 5),
                      ],
                      Text(l['name']!,
                          style: AppTheme.body(13,
                              color: sel
                                  ? AppTheme.red
                                  : AppTheme.textDark,
                              fw: sel
                                  ? FontWeight.w700
                                  : FontWeight.w400)),
                    ]),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Lessons & reminders use
            Text('Lessons & reminders use',
                style: AppTheme.body(13, color: AppTheme.textMid)),
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _selectedLangs.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final code = _selectedLangs.elementAt(i);
                  final active = code == user.langCode;
                  final lc = AppTheme.forCode(code);
                  return GestureDetector(
                    onTap: () => context
                        .read<UserProvider>()
                        .switchLang(code, _langName(code)),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: active
                            ? lc.withOpacity(0.1)
                            : AppTheme.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: active ? lc : AppTheme.border,
                            width: active ? 1.5 : 1),
                      ),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        if (active)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                                color: lc, shape: BoxShape.circle),
                            margin: const EdgeInsets.only(right: 6),
                          ),
                        Text(_langName(code),
                            style: AppTheme.body(13,
                                color: active ? lc : AppTheme.textDark,
                                fw: active
                                    ? FontWeight.w700
                                    : FontWeight.w400)),
                      ]),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Sync progress row
            _TappableRow(
              iconData: Icons.sync_alt_rounded,
              label: 'Sync progress',
              sub: 'Pull from your account, then save this device to the cloud.',
              onTap: () => _toast(context, 'Sync coming soon'),
            ),
            const SizedBox(height: 8),

            // ── NOTIFICATIONS ─────────────────────────────────
            _SectionHeader('NOTIFICATIONS'),
            const SizedBox(height: 12),
            _ToggleRow(
              iconData: Icons.email_outlined,
              label: 'Email tips & updates',
              sub: 'Optional marketing. Off anytime.',
              value: _emailNotifs,
              onChanged: (v) => setState(() => _emailNotifs = v),
            ),
            const SizedBox(height: 8),
            _ToggleRow(
              iconData: Icons.notifications_outlined,
              label: 'Daily practice reminder',
              sub: 'A nudge at 10:00 local. On-device only.',
              value: _dailyReminder,
              onChanged: (v) => setState(() => _dailyReminder = v),
            ),
            const SizedBox(height: 8),

            // ── SUBSCRIPTION ──────────────────────────────────
            _SectionHeader('SUBSCRIPTION'),
            const SizedBox(height: 12),
            _TappableRow(
              iconData: Icons.star_border_rounded,
              label: 'View plans',
              sub: "Unlock the full journey when you're ready.",
              onTap: () => _toast(context, 'Plans coming soon'),
            ),
            const SizedBox(height: 8),
            _TappableRow(
              iconData: Icons.history_rounded,
              label: 'Restore purchases',
              sub: 'If you already subscribed on this store account.',
              onTap: () => _toast(context, 'Restore coming soon'),
            ),
            const SizedBox(height: 8),

            // ── HELP ──────────────────────────────────────────
            _SectionHeader('HELP'),
            const SizedBox(height: 12),
            _TappableRow(
              iconData: Icons.email_outlined,
              label: 'Contact us',
              sub: 'hello@thedesidictionary.com',
              onTap: () {},
            ),
            const SizedBox(height: 20),

            // Sign out
            GestureDetector(
              onTap: () => context.read<UserProvider>().signOut(),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                    color: AppTheme.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTheme.border)),
                child: Center(
                    child: Text('Sign out',
                        style: AppTheme.body(14,
                            color: AppTheme.textLight,
                            fw: FontWeight.w600))),
              ),
            ),
          ]),
        ),
      ),
    ]);
  }

  void _toast(BuildContext ctx, String msg) {
    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
      content: Text(msg),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
    ));
  }

  String _langName(String code) => switch (code) {
        'hi' => 'Hindi',
        'gu' => 'Gujarati',
        'mr' => 'Marathi',
        'pa' => 'Punjabi',
        'ur' => 'Urdu',
        _ => code
      };
}

// ── Books promo card ──────────────────────────────────────────
class _BooksCard extends StatelessWidget {
  const _BooksCard();
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
              colors: [Color(0xFFBD8A00), Color(0xFF8A6200)]),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Stack(children: [
          Positioned(
            right: -12,
            bottom: -12,
            child: Opacity(
              opacity: 0.15,
              child: DesiIcon(
                  type: DesiIconType.book,
                  size: 80,
                  color: Colors.white),
            ),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('books & phrasebooks',
                style: AppTheme.display(20, color: Colors.white)
                    .copyWith(fontStyle: FontStyle.italic)),
            const SizedBox(height: 6),
            Text('First words and phrasebook range — code APPFAMILY at checkout.',
                style: AppTheme.body(12,
                    color: Colors.white.withOpacity(0.8),
                    height: 1.5)),
            const SizedBox(height: 16),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                  color: const Color(0xFF2A0A00),
                  borderRadius: BorderRadius.circular(14)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.open_in_new,
                    color: Colors.white, size: 16),
                const SizedBox(width: 8),
                Text('Open book shop',
                    style: AppTheme.body(13,
                        color: Colors.white, fw: FontWeight.w700)),
              ]),
            ),
          ]),
        ]),
      );
}

// ── Section header ────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String text;
  const _SectionHeader(this.text);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          Expanded(child: Divider(color: AppTheme.border, height: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(text,
                style: AppTheme.body(10,
                    color: AppTheme.gold,
                    fw: FontWeight.w700,
                    letterSpacing: 1.4)),
          ),
          Expanded(child: Divider(color: AppTheme.border, height: 1)),
        ]),
      );
}

// ── Pathway option ────────────────────────────────────────────
class _PathwayOption extends StatelessWidget {
  final String title, sub;
  final bool selected;
  final VoidCallback onTap;
  const _PathwayOption(
      {required this.title,
      required this.sub,
      required this.selected,
      required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: selected ? AppTheme.red.withOpacity(0.05) : AppTheme.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: selected ? AppTheme.red : AppTheme.border,
                    width: 2),
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                            color: AppTheme.red, shape: BoxShape.circle),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 14),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title,
                  style: AppTheme.display(15,
                          color: selected
                              ? AppTheme.red
                              : AppTheme.textDark)
                      .copyWith(
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold)),
              Text(sub,
                  style: AppTheme.body(12, color: AppTheme.textLight)),
            ]),
          ]),
        ),
      );
}

// ── Tappable setting row ──────────────────────────────────────
class _TappableRow extends StatelessWidget {
  final IconData iconData;
  final String label, sub;
  final VoidCallback onTap;
  const _TappableRow(
      {required this.iconData,
      required this.label,
      required this.sub,
      required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.border)),
          child: Row(children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  color: AppTheme.ivoryM,
                  borderRadius: BorderRadius.circular(10)),
              child: Center(
                  child: Icon(iconData,
                      size: 20, color: AppTheme.textMid)),
            ),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(label,
                      style: AppTheme.body(14,
                          color: AppTheme.textDark,
                          fw: FontWeight.w600)),
                  Text(sub,
                      style: AppTheme.body(11,
                          color: AppTheme.textLight, height: 1.4)),
                ])),
            const Icon(Icons.chevron_right,
                size: 20, color: AppTheme.textFaint),
          ]),
        ),
      );
}

// ── Toggle setting row ────────────────────────────────────────
class _ToggleRow extends StatelessWidget {
  final IconData iconData;
  final String label, sub;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _ToggleRow(
      {required this.iconData,
      required this.label,
      required this.sub,
      required this.value,
      required this.onChanged});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: AppTheme.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTheme.border)),
        child: Row(children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
                color: AppTheme.ivoryM,
                borderRadius: BorderRadius.circular(10)),
            child: Center(
                child: Icon(iconData,
                    size: 20, color: AppTheme.textMid)),
          ),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(label,
                    style: AppTheme.body(14,
                        color: AppTheme.textDark,
                        fw: FontWeight.w600)),
                Text(sub,
                    style: AppTheme.body(11,
                        color: AppTheme.textLight, height: 1.4)),
              ])),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppTheme.red,
          ),
        ]),
      );
}

const _kAllLangs = [
  {'code': 'hi', 'name': 'Hindi'},
  {'code': 'gu', 'name': 'Gujarati'},
  {'code': 'mr', 'name': 'Marathi'},
  {'code': 'pa', 'name': 'Punjabi'},
];
