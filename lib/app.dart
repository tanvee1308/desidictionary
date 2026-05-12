import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/shared_widgets.dart';
import 'core/providers/user_provider.dart';
import 'core/providers/content_provider.dart';
import 'features/journey/journey_tab.dart';
import 'features/learn/learn_tab.dart';
import 'features/social/social_tab.dart';
import 'features/profile/profile_tab.dart';

class DesiDictionaryApp extends StatelessWidget {
  const DesiDictionaryApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'The Desi Dictionary',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const _Root(),
      );
}

class _Root extends StatefulWidget {
  const _Root();
  @override
  State<_Root> createState() => _RootState();
}

class _RootState extends State<_Root> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = context.read<UserProvider>().user;
      if (user != null) {
        context.read<ContentProvider>().setLanguage(user.langCode);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    if (user == null) return const _GuestGate();
    return _AppShell(key: ValueKey(user.langCode));
  }
}

// ── Guest gate ────────────────────────────────────────────────
class _GuestGate extends StatelessWidget {
  const _GuestGate();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.ivory,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DesiIcon(
                  type: DesiIconType.peacock,
                  size: 80,
                  color: AppTheme.red),
              const SizedBox(height: 24),
              Text('The Desi Dictionary',
                  style: AppTheme.display(28, color: AppTheme.textDark)),
              const SizedBox(height: 8),
              Text('Learn your language, your way.',
                  style: AppTheme.body(16, color: AppTheme.textMid)),
              const SizedBox(height: 40),
              PBtn(
                text: 'Get started',
                onTap: () async {
                  await context.read<UserProvider>().signIn(const UserState(
                    name: 'Guest',
                    email: '',
                    langCode: 'hi',
                    langName: 'Hindi',
                    path: 'speak',
                  ));
                  if (context.mounted) {
                    context.read<ContentProvider>().setLanguage('hi');
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── App shell with 4-tab bottom nav ──────────────────────────
class _AppShell extends StatefulWidget {
  const _AppShell({super.key});
  @override
  State<_AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<_AppShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.ivory,
      body: IndexedStack(
        index: _tab,
        children: [
          JourneyTab(goLearn: () => setState(() => _tab = 1)),
          const LearnTab(),
          const SocialTab(),
          const ProfileTab(),
        ],
      ),
      bottomNavigationBar:
          _BottomNav(tab: _tab, onTap: (i) => setState(() => _tab = i)),
    );
  }
}

// ── Bottom nav (4 tabs) ───────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final int tab;
  final ValueChanged<int> onTap;
  const _BottomNav({required this.tab, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        border: Border(top: BorderSide(color: AppTheme.border, width: 1)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, -2))
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            children: [
              _NavItem(
                  idx: 0,
                  label: 'Journey',
                  iconType: DesiIconType.mountain,
                  cur: tab,
                  onTap: onTap),
              _NavItem(
                  idx: 1,
                  label: 'Learn',
                  iconType: DesiIconType.book,
                  cur: tab,
                  onTap: onTap),
              _NavItem(
                  idx: 2,
                  label: 'Social',
                  iconType: DesiIconType.lotus,
                  cur: tab,
                  onTap: onTap),
              _NavItem(
                  idx: 3,
                  label: 'Profile',
                  iconType: DesiIconType.person,
                  cur: tab,
                  onTap: onTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int idx, cur;
  final String label;
  final DesiIconType iconType;
  final ValueChanged<int> onTap;
  const _NavItem(
      {required this.idx,
      required this.label,
      required this.iconType,
      required this.cur,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    final active = cur == idx;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(idx),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: DesiIcon(
                type: iconType,
                size: 22,
                color: active ? AppTheme.red : AppTheme.textFaint,
                fillColor: active
                    ? AppTheme.red.withOpacity(0.1)
                    : Colors.transparent,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: AppTheme.body(9,
                  color: active ? AppTheme.red : AppTheme.textFaint,
                  fw: active ? FontWeight.w700 : FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
