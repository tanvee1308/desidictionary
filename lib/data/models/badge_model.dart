class BadgeModel {
  final String id;
  final String title;
  final String description;
  final String emoji;
  final BadgeRarity rarity;
  final BadgeTrigger trigger;

  const BadgeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.emoji,
    required this.rarity,
    required this.trigger,
  });
}

enum BadgeRarity { common, rare, epic, legendary }
enum BadgeTrigger {
  firstWord,
  streak7,
  streak30,
  allLanguages,
  stage5,
  stage10,
  stage20,
  morni10,
  festivalLearner,
  firstStroke,
  top10,
}

const List<BadgeModel> allBadges = [
  BadgeModel(
    id: 'first_word',
    title: 'First Word',
    description: 'Learnt your very first word. Shayad ye sirf shuruaat hai.',
    emoji: '✨',
    rarity: BadgeRarity.common,
    trigger: BadgeTrigger.firstWord,
  ),
  BadgeModel(
    id: 'streak_7',
    title: '7-Day Streak',
    description: 'A whole week of showing up. Your nani would be proud.',
    emoji: '🔥',
    rarity: BadgeRarity.common,
    trigger: BadgeTrigger.streak7,
  ),
  BadgeModel(
    id: 'streak_30',
    title: '30-Day Streak',
    description: 'A month of dedication. Language runs in your blood now.',
    emoji: '🌶️',
    rarity: BadgeRarity.rare,
    trigger: BadgeTrigger.streak30,
  ),
  BadgeModel(
    id: 'all_languages',
    title: 'Panchbhashi',
    description: 'You\'ve explored all 5 languages. Pan-desi royalty.',
    emoji: '🌏',
    rarity: BadgeRarity.epic,
    trigger: BadgeTrigger.allLanguages,
  ),
  BadgeModel(
    id: 'stage_5',
    title: 'Stage 5 Star',
    description: 'Completed 5 vocabulary stages. Look at you go.',
    emoji: '⭐',
    rarity: BadgeRarity.common,
    trigger: BadgeTrigger.stage5,
  ),
  BadgeModel(
    id: 'stage_10',
    title: 'Halfway Hero',
    description: 'Reached stage 10. You\'re not a beginner anymore.',
    emoji: '🏅',
    rarity: BadgeRarity.rare,
    trigger: BadgeTrigger.stage10,
  ),
  BadgeModel(
    id: 'stage_20',
    title: 'Vocabulary Champion',
    description: 'All 20 stages complete. Full marks, full heart.',
    emoji: '🏆',
    rarity: BadgeRarity.legendary,
    trigger: BadgeTrigger.stage20,
  ),
  BadgeModel(
    id: 'morni_10',
    title: 'Morni\'s Favourite',
    description: 'Completed 10 speaking sessions with Morni.',
    emoji: '🦚',
    rarity: BadgeRarity.rare,
    trigger: BadgeTrigger.morni10,
  ),
  BadgeModel(
    id: 'festival_learner',
    title: 'Festival Lover',
    description: 'Completed a full festival lesson. Culture runs deep.',
    emoji: '🪔',
    rarity: BadgeRarity.common,
    trigger: BadgeTrigger.festivalLearner,
  ),
  BadgeModel(
    id: 'first_stroke',
    title: 'First Stroke',
    description: 'Completed your first handwriting practice.',
    emoji: '✍️',
    rarity: BadgeRarity.common,
    trigger: BadgeTrigger.firstStroke,
  ),
  BadgeModel(
    id: 'top_10',
    title: 'Top 10',
    description: 'Ranked in the top 10 on the weekly leaderboard.',
    emoji: '👑',
    rarity: BadgeRarity.epic,
    trigger: BadgeTrigger.top10,
  ),
];
