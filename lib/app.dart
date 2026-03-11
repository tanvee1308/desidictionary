import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';
import 'features/vocabulary/vocabulary_home.dart';
import 'features/vocabulary/stage_screen.dart';
import 'features/morni/morni_screen.dart';
import 'features/handwriting/handwriting_screen.dart';
import 'features/badges/badges_screen.dart';
import 'features/social/social_screen.dart';
import 'features/festivals/festivals_screen.dart';
import 'features/leaderboard/leaderboard_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/language_select/language_select_screen.dart';

final _router = GoRouter(
  initialLocation: '/onboarding',
  routes: [
    GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
    GoRoute(path: '/language-select', builder: (_, __) => const LanguageSelectScreen()),
    ShellRoute(
      builder: (context, state, child) => MainShell(child: child),
      routes: [
        GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
        GoRoute(
          path: '/vocabulary',
          builder: (_, __) => const VocabularyHome(),
          routes: [
            GoRoute(
              path: 'stage/:stageId',
              builder: (_, state) => StageScreen(
                stageId: int.parse(state.pathParameters['stageId'] ?? '0'),
              ),
            ),
          ],
        ),
        GoRoute(path: '/morni', builder: (_, __) => const MorniScreen()),
        GoRoute(path: '/handwriting', builder: (_, __) => const HandwritingScreen()),
        GoRoute(path: '/badges', builder: (_, __) => const BadgesScreen()),
        GoRoute(path: '/social', builder: (_, __) => const SocialScreen()),
        GoRoute(path: '/festivals', builder: (_, __) => const FestivalsScreen()),
        GoRoute(path: '/leaderboard', builder: (_, __) => const LeaderboardScreen()),
      ],
    ),
  ],
);

class DesiDictionaryApp extends StatelessWidget {
  const DesiDictionaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'The Desi Dictionary',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: _router,
    );
  }
}

class MainShell extends StatefulWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<String> _routes = [
    '/home',
    '/vocabulary',
    '/morni',
    '/festivals',
    '/leaderboard',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(icon: Icons.home_rounded, label: 'Home', index: 0, current: _currentIndex, onTap: _onTap),
                _NavItem(icon: Icons.menu_book_rounded, label: 'Learn', index: 1, current: _currentIndex, onTap: _onTap),
                _NavItem(icon: Icons.mic_rounded, label: 'Morni', index: 2, current: _currentIndex, onTap: _onTap, isHighlight: true),
                _NavItem(icon: Icons.celebration_rounded, label: 'Festivals', index: 3, current: _currentIndex, onTap: _onTap),
                _NavItem(icon: Icons.leaderboard_rounded, label: 'Rank', index: 4, current: _currentIndex, onTap: _onTap),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onTap(int index) {
    setState(() => _currentIndex = index);
    context.go(_routes[index]);
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int current;
  final void Function(int) onTap;
  final bool isHighlight;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.current,
    required this.onTap,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = index == current;
    final color = isActive
        ? Theme.of(context).primaryColor
        : Colors.grey.shade400;

    if (isHighlight) {
      return GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFE8665A), Color(0xFFF4A261)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE8665A).withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 4),
              Text(label, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Theme.of(context).primaryColor.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
