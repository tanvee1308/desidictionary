import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/user_provider.dart';
import '../../core/providers/vocabulary_provider.dart';
import '../../core/services/gemini_service.dart';
import '../../data/models/festival_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _aiMotivation;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadMotivation());
  }

  Future<void> _loadMotivation() async {
    final user = context.read<UserProvider>().user;
    final vocab = context.read<VocabularyProvider>();
    try {
      final msg = await GeminiService.dailyMotivation(
        userName: user.name,
        language: user.selectedLanguage,
        streakDays: user.streakDays,
        wordsLearned: vocab.totalWordsLearned(user.selectedLanguage),
      );
      if (mounted) setState(() => _aiMotivation = msg);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    final vocab = context.watch<VocabularyProvider>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 0,
            floating: true,
            backgroundColor: AppTheme.background,
            title: Row(
              children: [
                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(text: 'the ', style: TextStyle(fontSize: 18, color: AppTheme.textLight, fontWeight: FontWeight.w400)),
                      TextSpan(text: 'desi dictionary', style: TextStyle(fontSize: 18, color: AppTheme.textDark, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              GestureDetector(
                onTap: () => context.go('/badges'),
                child: Container(
                  margin: const EdgeInsets.only(right: 16),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.gold.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Text('⭐', style: TextStyle(fontSize: 14)),
                      const SizedBox(width: 4),
                      Text(
                        '${vocab.totalWordsLearned(user.selectedLanguage)} words learned',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textDark),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting
                  _GreetingCard(user: user, aiMotivation: _aiMotivation),
                  const SizedBox(height: 24),

                  // Streak + level
                  Row(
                    children: [
                      Expanded(child: _StatCard(emoji: '🔥', value: '${user.streakDays}', label: 'day streak')),
                      const SizedBox(width: 12),
                      Expanded(child: _StatCard(emoji: '🏅', value: user.level.split(' ').first, label: user.level.split(' ').last)),
                      const SizedBox(width: 12),
                      Expanded(child: _StatCard(emoji: '📖', value: '${vocab.totalWordsLearned(user.selectedLanguage)}', label: 'words learnt')),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Continue learning
                  Text('continue learning', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 16),
                  _ContinueLearningCard(language: user.selectedLanguage),
                  const SizedBox(height: 28),

                  // Quick actions
                  Text('explore', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 16),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: [
                      _QuickCard(emoji: '🦚', title: 'talk to morni', subtitle: 'ai speaking partner', color: const Color(0xFF2D6A4F), onTap: () => context.go('/morni')),
                      _QuickCard(emoji: '✍️', title: 'handwriting', subtitle: 'practise the script', color: const Color(0xFF4361EE), onTap: () => context.go('/handwriting')),
                      _QuickCard(emoji: '🪔', title: 'festivals', subtitle: 'culture & phrases', color: const Color(0xFFE8665A), onTap: () => context.go('/festivals')),
                      _QuickCard(emoji: '👑', title: 'leaderboard', subtitle: 'compete & challenge', color: const Color(0xFFE9C46A), onTap: () => context.go('/leaderboard')),
                    ],
                  ),
                  const SizedBox(height: 28),

                  // Festival spotlight
                  _FestivalSpotlight(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GreetingCard extends StatelessWidget {
  final dynamic user;
  final String? aiMotivation;
  const _GreetingCard({required this.user, this.aiMotivation});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'good morning';
    if (hour < 17) return 'good afternoon';
    return 'good evening';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE8665A), Color(0xFFF4A261)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: const Color(0xFFE8665A).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_greeting(), style: const TextStyle(color: Colors.white70, fontSize: 14)),
                    const SizedBox(height: 4),
                    Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                      child: Text('learning ${user.selectedLanguage}',
                        style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ),
              const Text('🌸', style: TextStyle(fontSize: 52)),
            ],
          ),
          if (aiMotivation != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(14)),
              child: Row(
                children: [
                  const Text('🦚', style: TextStyle(fontSize: 16)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(aiMotivation!,
                      style: const TextStyle(color: Colors.white, fontSize: 13, height: 1.4)),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String emoji, value, label;
  const _StatCard({required this.emoji, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
          Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textLight)),
        ],
      ),
    );
  }
}

class _ContinueLearningCard extends StatelessWidget {
  final String language;
  const _ContinueLearningCard({required this.language});

  @override
  Widget build(BuildContext context) {
    final color = LanguageColors.primary[language] ?? AppTheme.primary;
    return GestureDetector(
      onTap: () => context.go('/vocabulary'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Row(
          children: [
            Container(
              width: 50, height: 50,
              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
              child: Center(child: Text(LanguageColors.emoji[language] ?? '📖', style: const TextStyle(fontSize: 24))),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('$language Greetings', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                  Text('Stage 1 • 10 words', style: TextStyle(fontSize: 13, color: AppTheme.textLight)),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: 0.3,
                    backgroundColor: Colors.grey.shade100,
                    color: color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.play_arrow_rounded, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  final String emoji, title, subtitle;
  final Color color;
  final VoidCallback onTap;

  const _QuickCard({required this.emoji, required this.title, required this.subtitle, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.15)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: color)),
                Text(subtitle, style: const TextStyle(fontSize: 11, color: AppTheme.textLight)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FestivalSpotlight extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final festival = allFestivals.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('festival spotlight', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => context.go('/festivals'),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9B2226), Color(0xFFE9C46A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Text(festival.emoji, style: const TextStyle(fontSize: 48)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(festival.name, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
                      Text(festival.description, style: const TextStyle(color: Colors.white70, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 8),
                      const Text('learn the phrases →', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
