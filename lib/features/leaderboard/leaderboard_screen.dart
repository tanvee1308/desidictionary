import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/leaderboard_provider.dart';
import '../../core/providers/user_provider.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final leaderboard = context.watch<LeaderboardProvider>();
    final user = context.watch<UserProvider>().user;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('leaderboard', style: Theme.of(context).textTheme.displayMedium),
                  Text('compete, challenge, celebrate', style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  // My rank card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFE8665A), Color(0xFFE9C46A)]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                          child: const Center(child: Text('🌱', style: TextStyle(fontSize: 22))),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700)),
                              Text('${user.words} words learned · rank #10 this week', style: const TextStyle(color: Colors.white70, fontSize: 13)),
                            ],
                          ),
                        ),
                        const Text('🏆', style: TextStyle(fontSize: 28)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  TabBar(
                    controller: _tabController,
                    dividerColor: Colors.transparent,
                    indicator: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(20)),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.white,
                    unselectedLabelColor: AppTheme.textLight,
                    tabs: const [
                      Tab(text: '  rankings  '),
                      Tab(text: '  challenges  '),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _RankingsTab(entries: leaderboard.weekly),
                  _ChallengesTab(challenges: leaderboard.challenges),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RankingsTab extends StatelessWidget {
  final List<LeaderboardEntry> entries;
  const _RankingsTab({required this.entries});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 100),
      itemCount: entries.length,
      itemBuilder: (_, i) {
        final entry = entries[i];
        final isYou = entry.id == 'you';
        final isTop3 = entry.rank <= 3;

        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isYou ? AppTheme.primary.withOpacity(0.08) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isYou ? AppTheme.primary.withOpacity(0.3) : Colors.grey.shade100,
              width: isYou ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 32,
                child: isTop3
                    ? Text(['🥇', '🥈', '🥉'][entry.rank - 1], style: const TextStyle(fontSize: 24))
                    : Text('#${entry.rank}', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppTheme.textLight)),
              ),
              const SizedBox(width: 12),
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(
                  color: isTop3 ? const Color(0xFFE9C46A).withOpacity(0.2) : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(child: Text(entry.avatar, style: const TextStyle(fontSize: 20))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          isYou ? '${entry.name} (you)' : entry.name,
                          style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600,
                            color: isYou ? AppTheme.primary : AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(entry.language, style: const TextStyle(fontSize: 11, color: AppTheme.textLight)),
                      ],
                    ),
                    Row(
                      children: [
                        Text('${entry.xp} pts', style: const TextStyle(fontSize: 13, color: AppTheme.textMid)),
                        const SizedBox(width: 8),
                        const Text('🔥', style: TextStyle(fontSize: 11)),
                        Text(' ${entry.streak} day streak', style: const TextStyle(fontSize: 12, color: AppTheme.textLight)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ChallengesTab extends StatefulWidget {
  final List<LeaderboardChallenge> challenges;
  const _ChallengesTab({required this.challenges});

  @override
  State<_ChallengesTab> createState() => _ChallengesTabState();
}

class _ChallengesTabState extends State<_ChallengesTab> {
  final Set<String> _joined = {};

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 100),
      itemCount: widget.challenges.length,
      itemBuilder: (_, i) {
        final c = widget.challenges[i];
        final joined = _joined.contains(c.id);

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(c.emoji, style: const TextStyle(fontSize: 36)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                        Text(c.description, style: const TextStyle(fontSize: 13, color: AppTheme.textLight)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _InfoChip(label: '${c.daysLeft} days left', emoji: '⏰'),
                  const SizedBox(width: 8),
                  _InfoChip(label: '${c.participants} joined', emoji: '👥'),
                  const SizedBox(width: 8),
                  _InfoChip(label: '+${c.xpReward} pts', emoji: '⭐'),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: joined
                    ? OutlinedButton(
                        onPressed: null,
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.grey.shade200),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('joined ✓', style: TextStyle(color: AppTheme.accent)),
                      )
                    : ElevatedButton(
                        onPressed: () => setState(() => _joined.add(c.id)),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text('join challenge'),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label, emoji;
  const _InfoChip({required this.label, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppTheme.textMid)),
        ],
      ),
    );
  }
}
