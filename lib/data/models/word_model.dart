enum WordCategory {
  greetings,
  family,
  food,
  numbers,
  colours,
  animals,
  body,
  home,
  emotions,
  nature,
  festivals,
  time,
  clothing,
  transport,
}

class WordModel {
  final String id;
  final String english;
  final String transliteration;
  final String script;
  final String language;
  final WordCategory category;
  final String? audioPath;
  final String? culturalNote;
  final String? exampleSentence;
  final String? exampleTransliteration;

  const WordModel({
    required this.id,
    required this.english,
    required this.transliteration,
    required this.script,
    required this.language,
    required this.category,
    this.audioPath,
    this.culturalNote,
    this.exampleSentence,
    this.exampleTransliteration,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'english': english,
    'transliteration': transliteration,
    'script': script,
    'language': language,
    'category': category.name,
  };

  factory WordModel.fromMap(Map<String, dynamic> map) => WordModel(
    id: map['id'],
    english: map['english'],
    transliteration: map['transliteration'],
    script: map['script'],
    language: map['language'],
    category: WordCategory.values.firstWhere((e) => e.name == map['category']),
  );
}

class VocabStage {
  final int id;
  final String title;
  final String subtitle;
  final WordCategory category;
  final String language;
  final List<WordModel> words;
  final int xpReward;

  const VocabStage({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.language,
    required this.words,
    this.xpReward = 100,
  });

  int get wordCount => words.length;
}
