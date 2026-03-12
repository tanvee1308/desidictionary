/// ── Content architecture ─────────────────────────────────────
/// 40 Stages × 20 Lessons × 10 Phrases = 8,000 items per language
enum PType { normal, culture, nuance, pron }

class Phrase {
  final String r;
  final String n;
  final String e;
  final String? nuance;
  final String? ctx;
  final PType type;

  const Phrase({required this.r, required this.n, required this.e, this.nuance, this.ctx, this.type = PType.normal});
  const Phrase.pron({required this.r, required this.n, required this.e, this.nuance, this.ctx}) : type = PType.pron;
  const Phrase.culture({required this.r, required this.n, required this.e, this.nuance, this.ctx}) : type = PType.culture;
  const Phrase.nuanceType({required this.r, required this.n, required this.e, this.nuance, this.ctx}) : type = PType.nuance;
}

class Lesson {
  final int number;
  final String title;
  final List<Phrase> phrases;
  const Lesson({required this.number, required this.title, required this.phrases});
}

class Stage {
  final int number;
  final String title;
  final String cefr;
  final String icon;
  final String colorHex;
  final List<Lesson> lessons;

  const Stage({required this.number, required this.title, required this.cefr, required this.icon, required this.colorHex, required this.lessons});
}

/// Stage icon & colour lookup for the 40 stages
/// Title + "cefr" here are user-facing progress labels rather than strict CEFR levels.
const kStageMetadata = [
  // Foundations — script, sounds, first survival phrases
  (1,  'Script & Sounds',           'Foundations', 'wave',     '8C1A38'),
  (2,  'First Conversations',       'Foundations', 'peacock',  'C96A00'),
  (3,  'Numbers & Time',            'Foundations', 'star8',    '006858'),
  // Everyday journeys
  (4,  'Home & Family',             'Everyday',    'lotus',    'A01448'),
  (5,  'Food & Hospitality',        'Everyday',    'elephant', '1B4080'),
  (6,  'Body & Health',             'Everyday',    'mango',    '5B3FA0'),
  (7,  'Body & Health',     'A1', 'leaf',     '006858'),
  (8,  'Time & Days',       'A1', 'sun',      'A07000'),
  (9,  'Home & Objects',    'A2', 'home',     '8C1A38'),
  (10, 'Clothes',           'A2', 'star8',    '7C2D12'),
  (11, 'Transport',         'A2', 'arrow',    'C96A00'),
  (12, 'Shopping',          'A2', 'key',      '006858'),
  (13, 'Directions',        'A2', 'mountain', '1B4080'),
  (14, 'Weather',           'A2', 'wave',     '5B3FA0'),
  (15, 'School & Study',    'A2', 'book',     'A07000'),
  (16, 'Work & Office',     'A2', 'person',   '8C1A38'),
  (17, 'Feelings',          'B1', 'flame',    'A01448'),
  (18, 'Daily Routine',     'B1', 'diya',     'C96A00'),
  (19, 'Making Friends',    'B1', 'chat',     '006858'),
  (20, 'Describing People', 'B1', 'person',   '7C2D12'),
  (21, 'Food Culture',      'B1', 'mango',    'A07000'),
  (22, 'Festivals',         'B1', 'lotus',    '8C1A38'),
  (23, 'Markets & Bazaar',  'B1', 'star8',    'C96A00'),
  (24, 'Travel',            'B1', 'mountain', '1B4080'),
  (25, 'Storytelling',      'B2', 'book',     '5B3FA0'),
  (26, 'Opinions',          'B2', 'chat',     'A07000'),
  (27, 'Past & Memories',   'B2', 'moon',     '8C1A38'),
  (28, 'Future & Hopes',    'B2', 'sun',      '006858'),
  (29, 'Relationships',     'B2', 'lotus',    'A01448'),
  (30, 'Weddings & Rishta', 'B2', 'peacock',  'C96A00'),
  (31, 'Code-Switching',    'C1', 'key',      '5B3FA0'),
  (32, 'Slang & Banter',    'C1', 'flame',    '8C1A38'),
  (33, 'Proverbs',          'C1', 'tree',     'A07000'),
  (34, 'Diaspora Life',     'C1', 'deer',     '1B4080'),
  (35, 'Spirituality',      'C1', 'chakra',   '5B3FA0'),
  (36, 'Business & Formal', 'C1', 'trophy',   '7C2D12'),
  (37, 'Poetry & Shayari',  'C2', 'moon',     'A01448'),
  (38, 'Idioms & Folk',     'C2', 'fish',     'C96A00'),
  (39, 'Classical Vocab',   'C2', 'temple',   '8C1A38'),
  (40, 'Near-Native Mastery','C2','peacock',  'A07000'),
];
