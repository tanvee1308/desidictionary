class FestivalModel {
  final String id;
  final String name;
  final String transliteration;
  final String description;
  final String emoji;
  final String month;
  final List<String> languages;
  final List<FestivalPhrase> phrases;
  final String culturalContext;
  final String imagePath;
  final List<String> traditions;

  const FestivalModel({
    required this.id,
    required this.name,
    required this.transliteration,
    required this.description,
    required this.emoji,
    required this.month,
    required this.languages,
    required this.phrases,
    required this.culturalContext,
    this.imagePath = '',
    this.traditions = const [],
  });
}

class FestivalPhrase {
  final String english;
  final String transliteration;
  final String script;
  final String language;
  final String context;

  const FestivalPhrase({
    required this.english,
    required this.transliteration,
    required this.script,
    required this.language,
    required this.context,
  });
}

const List<FestivalModel> allFestivals = [
  FestivalModel(
    id: 'diwali',
    name: 'Diwali',
    transliteration: 'Diwali / Deepavali',
    description: 'The festival of lights — celebrating victory of light over darkness.',
    emoji: '🪔',
    month: 'October/November',
    languages: ['Hindi', 'Gujarati', 'Marathi', 'Punjabi', 'Urdu'],
    culturalContext: 'Diwali is celebrated across South Asia and the diaspora. Families light diyas, exchange mithai, burst crackers, and pray to Lakshmi. The word "Diwali" comes from Sanskrit "Deepavali" — a row of lights.',
    traditions: ['Lighting diyas', 'Rangoli', 'Exchanging mithai', 'Fireworks', 'Puja to Lakshmi'],
    phrases: [
      FestivalPhrase(
        english: 'Happy Diwali!',
        transliteration: 'Shubh Diwali!',
        script: 'शुभ दिवाली!',
        language: 'Hindi',
        context: 'Greeting on Diwali day',
      ),
      FestivalPhrase(
        english: 'May there be light in your home',
        transliteration: 'Aapke ghar mein roshni ho',
        script: 'आपके घर में रोशनी हो',
        language: 'Hindi',
        context: 'Heartfelt Diwali blessing',
      ),
      FestivalPhrase(
        english: 'Happy Diwali (Gujarati)',
        transliteration: 'Sal Mubarak',
        script: 'સાલ મુબારક',
        language: 'Gujarati',
        context: 'New Year greeting (Gujarati new year falls on Diwali)',
      ),
    ],
  ),
  FestivalModel(
    id: 'eid',
    name: 'Eid ul-Fitr',
    transliteration: 'Eid ul-Fitr',
    description: 'Celebration marking the end of Ramadan, the holy month of fasting.',
    emoji: '🌙',
    month: 'Varies (Islamic calendar)',
    languages: ['Urdu', 'Hindi'],
    culturalContext: 'Eid is a joyful celebration after a month of fasting, prayer and reflection. Families gather, wear new clothes (Eid ka jooda), eat biryani and sheer khurma, and give Eidi (money) to children.',
    traditions: ['Eid namaz', 'Wearing new clothes', 'Sheer khurma', 'Giving Eidi', 'Visiting family'],
    phrases: [
      FestivalPhrase(
        english: 'Eid Mubarak!',
        transliteration: 'Eid Mubarak!',
        script: 'عید مبارک!',
        language: 'Urdu',
        context: 'The classic Eid greeting',
      ),
      FestivalPhrase(
        english: 'May your Eid be blessed',
        transliteration: 'Aapki Eid mubarak ho',
        script: 'آپ کی عید مبارک ہو',
        language: 'Urdu',
        context: 'Formal Eid blessing',
      ),
    ],
  ),
  FestivalModel(
    id: 'holi',
    name: 'Holi',
    transliteration: 'Holi',
    description: 'The festival of colours — celebrating spring and the triumph of good.',
    emoji: '🎨',
    month: 'March',
    languages: ['Hindi', 'Gujarati', 'Marathi', 'Punjabi'],
    culturalContext: 'Holi marks the arrival of spring and the victory of good over evil. On Holika Dahan, a bonfire is lit. The next day, people drench each other in coloured powder (gulal) and water, eat gujiya, and dance to dholak.',
    traditions: ['Holika Dahan bonfire', 'Playing with colours', 'Eating gujiya', 'Thandai', 'Dancing'],
    phrases: [
      FestivalPhrase(
        english: 'Happy Holi!',
        transliteration: 'Holi Mubarak / Happy Holi',
        script: 'होली मुबारक!',
        language: 'Hindi',
        context: 'Standard Holi greeting',
      ),
      FestivalPhrase(
        english: 'Let\'s play with colours',
        transliteration: 'Chalo rang khelein',
        script: 'चलो रंग खेलें',
        language: 'Hindi',
        context: 'Inviting someone to join the celebrations',
      ),
    ],
  ),
  FestivalModel(
    id: 'vaisakhi',
    name: 'Vaisakhi',
    transliteration: 'Vaisakhi',
    description: 'Punjabi harvest festival and the birth of the Khalsa.',
    emoji: '🌾',
    month: 'April',
    languages: ['Punjabi'],
    culturalContext: 'Vaisakhi celebrates the harvest and is deeply significant for Sikhs as the founding of the Khalsa Panth by Guru Gobind Singh in 1699. People attend Gurdwara, participate in Nagar Kirtan, and dance bhangra and gidda.',
    traditions: ['Gurdwara seva', 'Nagar Kirtan', 'Bhangra & Gidda', 'Langaar', 'Harvesting wheat'],
    phrases: [
      FestivalPhrase(
        english: 'Happy Vaisakhi!',
        transliteration: 'Vaisakhi diyan wadhaiyan!',
        script: 'ਵਿਸਾਖੀ ਦੀਆਂ ਵਧਾਈਆਂ!',
        language: 'Punjabi',
        context: 'Vaisakhi greeting',
      ),
    ],
  ),
  FestivalModel(
    id: 'navratri',
    name: 'Navratri',
    transliteration: 'Navratri',
    description: 'Nine nights of Goddess worship, dancing, and devotion.',
    emoji: '🕺',
    month: 'September/October',
    languages: ['Hindi', 'Gujarati'],
    culturalContext: 'Navratri celebrates Goddess Durga across nine nights. In Gujarat, it\'s famous for Garba and Dandiya Raas — nights of dancing in traditional dress. The festival ends with Dussehra, burning the effigy of Ravana.',
    traditions: ['Garba dancing', 'Dandiya Raas', 'Fasting', 'Puja', 'Dussehra on day 10'],
    phrases: [
      FestivalPhrase(
        english: 'Happy Navratri!',
        transliteration: 'Navratri ni shubhkamna!',
        script: 'નવરાત્રીની શુભકામના!',
        language: 'Gujarati',
        context: 'Navratri greeting in Gujarati',
      ),
      FestivalPhrase(
        english: 'Shall we dance Garba?',
        transliteration: 'Garba kheliye?',
        script: 'ગરબા ખેલીએ?',
        language: 'Gujarati',
        context: 'Inviting someone to dance',
      ),
    ],
  ),
];
