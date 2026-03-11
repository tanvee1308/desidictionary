import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/user_provider.dart';
import '../../data/models/badge_model.dart';

class BadgesScreen extends StatelessWidget {
  const BadgesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;

    final earned = allBadges.where((b) => user.earnedBadges.contains(b.id)).toList();
    final locked = allBadges.where((b) => !user.earnedBadges.contains(b.id)).toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            backgroundColor: AppTheme.background,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE8665A), Color(0xFFE9C46A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Text('badges', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 4),
                        Text(
                          '${earned.length} of ${allBadges.length} unlocked',
                          style: const TextStyle(color: Colors.white70, fontSize: 15),
                        ),
                        const SizedBox(height: 12),
                        LinearProgressIndicator(
                          value: allBadges.isEmpty ? 0 : earned.length / allBadges.length,
                          backgroundColor: Colors.white.withOpacity(0.3),
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                          minHeight: 6,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            title: const Text('badges'),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (earned.isNotEmpty) ...[
                    Text('earned (${earned.length})', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 16),
                    _BadgeGrid(badges: earned, isLocked: false),
                    const SizedBox(height: 28),
                  ],
                  if (locked.isNotEmpty) ...[
                    Text('locked (${locked.length})', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 16),
                    _BadgeGrid(badges: locked, isLocked: true),
                  ],
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeGrid extends StatelessWidget {
  final List<BadgeModel> badges;
  final bool isLocked;

  const _BadgeGrid({required this.badges, required this.isLocked});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: badges.length,
      itemBuilder: (_, i) => _BadgeTile(badge: badges[i], isLocked: isLocked),
    );
  }
}

class _BadgeTile extends StatelessWidget {
  final BadgeModel badge;
  final bool isLocked;

  const _BadgeTile({required this.badge, required this.isLocked});

  Color get _rarityColor {
    switch (badge.rarity) {
      case BadgeRarity.common: return const Color(0xFF78909C);
      case BadgeRarity.rare: return const Color(0xFF4361EE);
      case BadgeRarity.epic: return const Color(0xFF9B2226);
      case BadgeRarity.legendary: return const Color(0xFFE9C46A);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showDetail(context),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: isLocked ? 0.4 : 1.0,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isLocked ? Colors.grey.shade100 : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: isLocked ? null : Border.all(color: _rarityColor.withOpacity(0.3), width: 1.5),
            boxShadow: isLocked ? [] : [
              BoxShadow(color: _rarityColor.withOpacity(0.1), blurRadius: 12, offset: const Offset(0, 4)),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(isLocked ? '🔒' : badge.emoji, style: const TextStyle(fontSize: 36)),
              const SizedBox(height: 8),
              Text(
                badge.title,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isLocked ? Colors.grey.shade400 : AppTheme.textDark,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: _rarityColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badge.rarity.name,
                  style: TextStyle(fontSize: 9, color: _rarityColor, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(isLocked ? '🔒' : badge.emoji, style: const TextStyle(fontSize: 60)),
            const SizedBox(height: 16),
            Text(badge.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(color: _rarityColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Text(badge.rarity.name, style: TextStyle(color: _rarityColor, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 16),
            Text(
              isLocked ? 'Keep learning to unlock this badge!' : badge.description,
              style: const TextStyle(fontSize: 15, color: AppTheme.textMid, height: 1.6),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
