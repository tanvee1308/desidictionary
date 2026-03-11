import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/app_provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<_OnboardingPage> _pages = const [
    _OnboardingPage(
      emoji: '🌍',
      title: 'your heritage,\nyour language',
      subtitle: 'the desi dictionary helps diaspora families reconnect with the languages of home — one word at a time.',
      bg: Color(0xFFFFF3E0),
    ),
    _OnboardingPage(
      emoji: '🦚',
      title: 'meet morni,\nyour ai tutor',
      subtitle: 'practise speaking, ask questions, and get gentle corrections from morni — your always-patient language companion.',
      bg: Color(0xFFE8F5E9),
    ),
    _OnboardingPage(
      emoji: '🪔',
      title: 'language +\nculture together',
      subtitle: 'learn festival phrases, family words, and cultural context — because language is never just words.',
      bg: Color(0xFFFBE9E7),
    ),
    _OnboardingPage(
      emoji: '✍️',
      title: 'script made\naccessible',
      subtitle: 'every word comes with english transliteration. you don\'t need to know the script to start — but we\'ll teach you that too.',
      bg: Color(0xFFE8EEFF),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemCount: _pages.length,
            itemBuilder: (_, i) => _OnboardingPageWidget(page: _pages[i]),
          ),
          Positioned(
            bottom: 60,
            left: 24,
            right: 24,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _pages.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentPage == i ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentPage == i
                            ? AppTheme.primary
                            : AppTheme.primary.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentPage < _pages.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        context.go('/language-select');
                      }
                    },
                    child: Text(
                      _currentPage < _pages.length - 1 ? 'next →' : 'choose your language',
                    ),
                  ),
                ),
                if (_currentPage == 0) ...[
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => context.go('/language-select'),
                    child: Text(
                      'skip',
                      style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingPage {
  final String emoji;
  final String title;
  final String subtitle;
  final Color bg;

  const _OnboardingPage({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.bg,
  });
}

class _OnboardingPageWidget extends StatelessWidget {
  final _OnboardingPage page;
  const _OnboardingPageWidget({required this.page});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: page.bg,
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 60),
          Text(page.emoji, style: const TextStyle(fontSize: 80)),
          const SizedBox(height: 32),
          Text(
            page.title,
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
              height: 1.2,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            page.subtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.6,
              color: AppTheme.textMid,
            ),
          ),
        ],
      ),
    );
  }
}
