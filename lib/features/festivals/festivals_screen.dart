import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/festivals_provider.dart';
import '../../core/providers/user_provider.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/festival_model.dart';

class FestivalsScreen extends StatelessWidget {
  const FestivalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final festivals = context.watch<FestivalsProvider>().festivals;
    final completed = context.watch<FestivalsProvider>().completedCount;

    return Scaffold(
      backgroundColor: AppTheme.ivory,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('🪔', style: TextStyle(fontSize: 40)),
                  const SizedBox(height: 8),
                  Text('festivals', style: Theme.of(context).textTheme.displayMedium),
                  Text(
                    'language lives in celebration — learn the words that bring your community together',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFFE8665A), Color(0xFFE9C46A)]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const Text('🎊', style: TextStyle(fontSize: 28)),
                        const SizedBox(width: 12),
                        Text(
                          '$completed of ${festivals.length} festivals explored',
                          style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, i) => Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                child: _FestivalCard(festival: festivals[i]),
              ),
              childCount: festivals.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

class _FestivalCard extends StatelessWidget {
  final FestivalModel festival;
  const _FestivalCard({required this.festival});

  static const _cardColors = [
    [Color(0xFF9B2226), Color(0xFFE9C46A)],
    [Color(0xFF1D3557), Color(0xFF457B9D)],
    [Color(0xFF2D6A4F), Color(0xFF52B788)],
    [Color(0xFF4361EE), Color(0xFF7B9BE0)],
    [Color(0xFFE8665A), Color(0xFFF4A261)],
  ];

  @override
  Widget build(BuildContext context) {
    final colors = _cardColors[festival.id.hashCode % _cardColors.length];
    final isComplete = context.watch<FestivalsProvider>().isCompleted(festival.id);

    return GestureDetector(
      onTap: () => _openFestival(context, festival),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: colors[0].withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(festival.emoji, style: const TextStyle(fontSize: 44)),
                      const Spacer(),
                      if (isComplete)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.check_rounded, color: Colors.white, size: 14),
                              SizedBox(width: 4),
                              Text('explored', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(festival.name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                  Text(festival.month, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 8),
                  Text(
                    festival.description,
                    style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      ...festival.languages.take(3).map((l) => Container(
                        margin: const EdgeInsets.only(right: 6),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                        child: Text(l, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
                      )),
                      const Spacer(),
                      const Text('explore →', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openFestival(BuildContext context, FestivalModel festival) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (_) => _FestivalDetail(festival: festival),
    );
  }
}

class _FestivalDetail extends StatelessWidget {
  final FestivalModel festival;
  const _FestivalDetail({required this.festival});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      expand: false,
      builder: (_, scrollController) => Padding(
        padding: const EdgeInsets.all(24),
        child: ListView(
          controller: scrollController,
          children: [
            Row(
              children: [
                Text(festival.emoji, style: const TextStyle(fontSize: 48)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(festival.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                      Text(festival.month, style: const TextStyle(color: AppTheme.textLight)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text('the story', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(festival.culturalContext, style: const TextStyle(fontSize: 15, color: AppTheme.textMid, height: 1.6)),
            const SizedBox(height: 20),
            Text('traditions', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            ...festival.traditions.map((t) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(children: [
                const Text('✦ ', style: TextStyle(color: AppTheme.primary)),
                Text(t, style: const TextStyle(fontSize: 15, color: AppTheme.textMid)),
              ]),
            )),
            const SizedBox(height: 20),
            Text('phrases to learn', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            ...festival.phrases.map((p) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                        child: Text(p.language, style: const TextStyle(fontSize: 11, color: AppTheme.primary, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(p.context, style: const TextStyle(fontSize: 12, color: AppTheme.textLight))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(p.english, style: const TextStyle(fontSize: 13, color: AppTheme.textMid)),
                  const SizedBox(height: 4),
                  Text(p.transliteration, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textDark)),
                  Text(p.script, style: const TextStyle(fontSize: 22, color: AppTheme.primary)),
                ],
              ),
            )),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  context.read<FestivalsProvider>().markComplete(festival.id);
                  await context.read<UserProvider>().addXp(AppConstants.xpPerFestivalLesson);
                  if (!context.read<UserProvider>().hasBadge(AppConstants.badgeFestival)) {
                    await context.read<UserProvider>().earnBadge(AppConstants.badgeFestival);
                  }
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${festival.name} phrases learnt! 🌟'),
                      backgroundColor: AppTheme.saffron,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.all(16),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                  Navigator.pop(context);
                },
                child: const Text('mark as explored ✓'),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
