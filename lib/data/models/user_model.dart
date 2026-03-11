class UserModel {
  final String id;
  final String name;
  final String? avatarUrl;
  final String selectedLanguage;
  final List<String> languages;
  final int xp;
  final int streakDays;
  final DateTime? lastActiveDate;
  final List<String> earnedBadges;
  final Map<String, int> stageProgress; // stageId -> wordsCompleted
  final int morniSessions;
  final int handwritingPractices;
  final int rank;

  const UserModel({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.selectedLanguage,
    this.languages = const [],
    this.xp = 0,
    this.streakDays = 0,
    this.lastActiveDate,
    this.earnedBadges = const [],
    this.stageProgress = const {},
    this.morniSessions = 0,
    this.handwritingPractices = 0,
    this.rank = 0,
  });

  String get level {
    if (xp < 500) return 'Seedling 🌱';
    if (xp < 1500) return 'Sprout 🌿';
    if (xp < 3000) return 'Budding 🌸';
    if (xp < 6000) return 'Blooming 🌺';
    if (xp < 10000) return 'Flourishing 🌳';
    return 'Elder 🌟';
  }

  int get levelProgress {
    final thresholds = [500, 1500, 3000, 6000, 10000];
    int prev = 0;
    for (final t in thresholds) {
      if (xp < t) return ((xp - prev) / (t - prev) * 100).clamp(0, 100).toInt();
      prev = t;
    }
    return 100;
  }

  UserModel copyWith({
    String? name,
    String? selectedLanguage,
    List<String>? languages,
    int? xp,
    int? streakDays,
    DateTime? lastActiveDate,
    List<String>? earnedBadges,
    Map<String, int>? stageProgress,
    int? morniSessions,
    int? handwritingPractices,
    int? rank,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      avatarUrl: avatarUrl,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      languages: languages ?? this.languages,
      xp: xp ?? this.xp,
      streakDays: streakDays ?? this.streakDays,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      earnedBadges: earnedBadges ?? this.earnedBadges,
      stageProgress: stageProgress ?? this.stageProgress,
      morniSessions: morniSessions ?? this.morniSessions,
      handwritingPractices: handwritingPractices ?? this.handwritingPractices,
      rank: rank ?? this.rank,
    );
  }

  static UserModel get empty => const UserModel(
    id: 'local_user',
    name: 'Desi Learner',
    selectedLanguage: 'Hindi',
    languages: ['Hindi'],
  );
}
