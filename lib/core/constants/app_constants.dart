class AppConstants {
  static const String appName = 'The Desi Dictionary';
  static const String tagline = 'your heritage, your language, your words';

  static const List<String> languages = [
    'Hindi',
    'Gujarati',
    'Marathi',
    'Punjabi',
    'Urdu',
  ];

  static const int totalVocabStages = 20;
  static const int wordsPerStage = 10;

  // Morni AI
  static const String morniName = 'Morni';
  static const String morniTagline = 'your ai language companion';
  static const String morniSystemPrompt = '''
You are Morni, a warm, encouraging South Asian heritage language tutor for the diaspora. 
You help users practise speaking, understand cultural context, and feel proud of reconnecting with their heritage languages: Hindi, Gujarati, Marathi, Punjabi, and Urdu.
You speak in a gentle, encouraging, conversational tone — never condescending. 
You celebrate progress, embrace imperfection, and remind users that reclaiming a heritage language is a beautiful act of identity.
When helping with pronunciation, always provide English transliteration alongside the script.
Keep responses concise and warm. Use light humour when appropriate.
''';

  // Badge IDs
  static const String badgeFirstWord = 'first_word';
  static const String badgeStreak7 = 'streak_7';
  static const String badgeStreak30 = 'streak_30';
  static const String badgeAllLanguages = 'all_languages';
  static const String badgeStage5 = 'stage_5';
  static const String badgeStage10 = 'stage_10';
  static const String badgeStage20 = 'stage_20';
  static const String badgeMorni10 = 'morni_10';
  static const String badgeFestival = 'festival_learner';
  static const String badgeHandwriting = 'first_stroke';
  static const String badgeTop10 = 'top_10';

  // XP values
  static const int xpPerWord = 10;
  static const int xpPerStage = 100;
  static const int xpPerMorniSession = 50;
  static const int xpPerHandwriting = 20;
  static const int xpPerFestivalLesson = 30;

  // Streak
  static const int streakBonusMultiplier = 2;
}
