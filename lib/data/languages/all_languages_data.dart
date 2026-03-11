import '../models/word_model.dart';

// ─────────────────────────────────────────────────────────────
// GUJARATI
// ─────────────────────────────────────────────────────────────

final List<VocabStage> gujaratiStages = [
  VocabStage(
    id: 1, title: 'Greetings', subtitle: 'Kem cho!', category: WordCategory.greetings, language: 'Gujarati', words: gujaratiGreetings,
  ),
  VocabStage(
    id: 2, title: 'Family', subtitle: 'Kutumb', category: WordCategory.family, language: 'Gujarati', words: gujaratiFamily,
  ),
  VocabStage(
    id: 3, title: 'Food', subtitle: 'Khana pina', category: WordCategory.food, language: 'Gujarati', words: gujaratiFood,
  ),
];

const List<WordModel> gujaratiGreetings = [
  WordModel(id: 'gu_g_1', english: 'Hello / How are you?', transliteration: 'Kem cho?', script: 'કેમ છો?', language: 'Gujarati', category: WordCategory.greetings, culturalNote: '"Kem cho" is both a greeting and asking how you are — the most quintessential Gujarati phrase.'),
  WordModel(id: 'gu_g_2', english: 'I\'m fine / Good', transliteration: 'Majama / Saaru che', script: 'મઝામાં / સારું છે', language: 'Gujarati', category: WordCategory.greetings),
  WordModel(id: 'gu_g_3', english: 'Come in / Welcome', transliteration: 'Aavo padharo', script: 'આવો, પધારો', language: 'Gujarati', category: WordCategory.greetings, culturalNote: '"Padharo" is a respectful invitation — you\'ll hear this constantly in Gujarat.'),
  WordModel(id: 'gu_g_4', english: 'Thank you', transliteration: 'Aabhar', script: 'આભાર', language: 'Gujarati', category: WordCategory.greetings),
  WordModel(id: 'gu_g_5', english: 'Good morning', transliteration: 'Shubh sakal', script: 'શુભ સવાર', language: 'Gujarati', category: WordCategory.greetings),
  WordModel(id: 'gu_g_6', english: 'Goodbye', transliteration: 'Jai Shree Krishna', script: 'જય શ્રી કૃષ્ણ', language: 'Gujarati', category: WordCategory.greetings, culturalNote: 'A devotional farewell used across Gujarat, regardless of religiosity.'),
  WordModel(id: 'gu_g_7', english: 'Sorry', transliteration: 'Maaf karo', script: 'માફ કરો', language: 'Gujarati', category: WordCategory.greetings),
  WordModel(id: 'gu_g_8', english: 'Yes', transliteration: 'Haa', script: 'હા', language: 'Gujarati', category: WordCategory.greetings),
  WordModel(id: 'gu_g_9', english: 'No', transliteration: 'Naa', script: 'ના', language: 'Gujarati', category: WordCategory.greetings),
  WordModel(id: 'gu_g_10', english: 'Please', transliteration: 'Maherbani karine', script: 'મહેરબાની કરીને', language: 'Gujarati', category: WordCategory.greetings),
];

const List<WordModel> gujaratiFamily = [
  WordModel(id: 'gu_f_1', english: 'Mother', transliteration: 'Maa / Ba', script: 'મા / બા', language: 'Gujarati', category: WordCategory.family, culturalNote: '"Ba" is how you\'d affectionately refer to your mother in Gujarati.'),
  WordModel(id: 'gu_f_2', english: 'Father', transliteration: 'Papa / Bapuji', script: 'પાપા / બાપુજી', language: 'Gujarati', category: WordCategory.family),
  WordModel(id: 'gu_f_3', english: 'Grandmother', transliteration: 'Dadi / Nani', script: 'દાદી / નાની', language: 'Gujarati', category: WordCategory.family),
  WordModel(id: 'gu_f_4', english: 'Grandfather', transliteration: 'Dada / Nana', script: 'દાદા / નાના', language: 'Gujarati', category: WordCategory.family),
  WordModel(id: 'gu_f_5', english: 'Older brother', transliteration: 'Bhai', script: 'ભાઈ', language: 'Gujarati', category: WordCategory.family),
  WordModel(id: 'gu_f_6', english: 'Older sister', transliteration: 'Ben / Didi', script: 'બહેન / દીદી', language: 'Gujarati', category: WordCategory.family),
  WordModel(id: 'gu_f_7', english: 'Uncle', transliteration: 'Kaka', script: 'કાકા', language: 'Gujarati', category: WordCategory.family),
  WordModel(id: 'gu_f_8', english: 'Aunt', transliteration: 'Kaki', script: 'કાકી', language: 'Gujarati', category: WordCategory.family),
  WordModel(id: 'gu_f_9', english: 'Family', transliteration: 'Kutumb / Parivaar', script: 'કુટુંબ / પરિવાર', language: 'Gujarati', category: WordCategory.family),
  WordModel(id: 'gu_f_10', english: 'Son', transliteration: 'Dikro', script: 'દીકરો', language: 'Gujarati', category: WordCategory.family, culturalNote: '"Dikro" is used as a term of endearment for boys.'),
];

const List<WordModel> gujaratiFood = [
  WordModel(id: 'gu_fd_1', english: 'Flatbread', transliteration: 'Rotli', script: 'રોટલી', language: 'Gujarati', category: WordCategory.food, culturalNote: '"Rotli" in Gujarati is the thin, soft version of roti.'),
  WordModel(id: 'gu_fd_2', english: 'Rice', transliteration: 'Bhat', script: 'ભાત', language: 'Gujarati', category: WordCategory.food),
  WordModel(id: 'gu_fd_3', english: 'Dal', transliteration: 'Dal', script: 'દાળ', language: 'Gujarati', category: WordCategory.food),
  WordModel(id: 'gu_fd_4', english: 'Buttermilk', transliteration: 'Chaas', script: 'છાશ', language: 'Gujarati', category: WordCategory.food, culturalNote: 'Chaas is a staple of the Gujarati thali — cooling and digestive.'),
  WordModel(id: 'gu_fd_5', english: 'Sweet', transliteration: 'Meethu', script: 'મીઠું', language: 'Gujarati', category: WordCategory.food),
  WordModel(id: 'gu_fd_6', english: 'Snack', transliteration: 'Nashto', script: 'નાસ્તો', language: 'Gujarati', category: WordCategory.food),
  WordModel(id: 'gu_fd_7', english: 'Delicious', transliteration: 'Maja aavi gayi', script: 'મઝા આવી ગઈ', language: 'Gujarati', category: WordCategory.food),
  WordModel(id: 'gu_fd_8', english: 'Hungry', transliteration: 'Bhukh lagi', script: 'ભૂખ લાગી', language: 'Gujarati', category: WordCategory.food),
  WordModel(id: 'gu_fd_9', english: 'Water', transliteration: 'Paani', script: 'પાણી', language: 'Gujarati', category: WordCategory.food),
  WordModel(id: 'gu_fd_10', english: 'Tea', transliteration: 'Chai', script: 'ચા', language: 'Gujarati', category: WordCategory.food),
];

// ─────────────────────────────────────────────────────────────
// MARATHI
// ─────────────────────────────────────────────────────────────

final List<VocabStage> marathiStages = [
  VocabStage(id: 1, title: 'Greetings', subtitle: 'Namaskar!', category: WordCategory.greetings, language: 'Marathi', words: marathiGreetings),
  VocabStage(id: 2, title: 'Family', subtitle: 'Kutumb', category: WordCategory.family, language: 'Marathi', words: marathiFamily),
  VocabStage(id: 3, title: 'Food', subtitle: 'Khaaṇa', category: WordCategory.food, language: 'Marathi', words: marathiFood),
];

const List<WordModel> marathiGreetings = [
  WordModel(id: 'mr_g_1', english: 'Hello / Greetings', transliteration: 'Namaskar', script: 'नमस्कार', language: 'Marathi', category: WordCategory.greetings),
  WordModel(id: 'mr_g_2', english: 'How are you?', transliteration: 'Kasa aahaat? (m) / Kashi aahat? (f)', script: 'कसे आहात?', language: 'Marathi', category: WordCategory.greetings),
  WordModel(id: 'mr_g_3', english: 'I am well', transliteration: 'Mi baari aahey', script: 'मी बरी आहे', language: 'Marathi', category: WordCategory.greetings),
  WordModel(id: 'mr_g_4', english: 'Come in', transliteration: 'Ya / Yaa', script: 'या', language: 'Marathi', category: WordCategory.greetings),
  WordModel(id: 'mr_g_5', english: 'Thank you', transliteration: 'Dhanyawaad', script: 'धन्यवाद', language: 'Marathi', category: WordCategory.greetings),
  WordModel(id: 'mr_g_6', english: 'Yes', transliteration: 'Ho', script: 'हो', language: 'Marathi', category: WordCategory.greetings),
  WordModel(id: 'mr_g_7', english: 'No', transliteration: 'Nahi', script: 'नाही', language: 'Marathi', category: WordCategory.greetings),
  WordModel(id: 'mr_g_8', english: 'Good morning', transliteration: 'Shubh sakal', script: 'शुभ सकाळ', language: 'Marathi', category: WordCategory.greetings),
  WordModel(id: 'mr_g_9', english: 'Good night', transliteration: 'Shubh raatri', script: 'शुभ रात्री', language: 'Marathi', category: WordCategory.greetings),
  WordModel(id: 'mr_g_10', english: 'Sorry', transliteration: 'Maafi kara', script: 'माफी करा', language: 'Marathi', category: WordCategory.greetings),
];

const List<WordModel> marathiFamily = [
  WordModel(id: 'mr_f_1', english: 'Mother', transliteration: 'Aai', script: 'आई', language: 'Marathi', category: WordCategory.family, culturalNote: '"Aai" is one of the most beautiful words in Marathi — pure, simple, warm.'),
  WordModel(id: 'mr_f_2', english: 'Father', transliteration: 'Baba', script: 'बाबा', language: 'Marathi', category: WordCategory.family),
  WordModel(id: 'mr_f_3', english: 'Grandmother', transliteration: 'Aajji', script: 'आजी', language: 'Marathi', category: WordCategory.family),
  WordModel(id: 'mr_f_4', english: 'Grandfather', transliteration: 'Aajoba', script: 'आजोबा', language: 'Marathi', category: WordCategory.family),
  WordModel(id: 'mr_f_5', english: 'Older brother', transliteration: 'Dada', script: 'दादा', language: 'Marathi', category: WordCategory.family),
  WordModel(id: 'mr_f_6', english: 'Older sister', transliteration: 'Tai', script: 'ताई', language: 'Marathi', category: WordCategory.family),
  WordModel(id: 'mr_f_7', english: 'Uncle (father\'s brother)', transliteration: 'Kaka', script: 'काका', language: 'Marathi', category: WordCategory.family),
  WordModel(id: 'mr_f_8', english: 'Aunt', transliteration: 'Kaku', script: 'काकू', language: 'Marathi', category: WordCategory.family),
  WordModel(id: 'mr_f_9', english: 'Family', transliteration: 'Kutumb', script: 'कुटुंब', language: 'Marathi', category: WordCategory.family),
  WordModel(id: 'mr_f_10', english: 'Son', transliteration: 'Mulga', script: 'मुलगा', language: 'Marathi', category: WordCategory.family),
];

const List<WordModel> marathiFood = [
  WordModel(id: 'mr_fd_1', english: 'Food / Meal', transliteration: 'Jevan', script: 'जेवण', language: 'Marathi', category: WordCategory.food),
  WordModel(id: 'mr_fd_2', english: 'Rice', transliteration: 'Bhat', script: 'भात', language: 'Marathi', category: WordCategory.food),
  WordModel(id: 'mr_fd_3', english: 'Flatbread', transliteration: 'Poli', script: 'पोळी', language: 'Marathi', category: WordCategory.food),
  WordModel(id: 'mr_fd_4', english: 'Dal', transliteration: 'Amti / Varan', script: 'आमटी / वरण', language: 'Marathi', category: WordCategory.food, culturalNote: '"Varan bhat" — plain dal rice — is the ultimate Marathi comfort food.'),
  WordModel(id: 'mr_fd_5', english: 'Vegetables', transliteration: 'Bhaji', script: 'भाजी', language: 'Marathi', category: WordCategory.food),
  WordModel(id: 'mr_fd_6', english: 'Tea', transliteration: 'Chaha', script: 'चहा', language: 'Marathi', category: WordCategory.food),
  WordModel(id: 'mr_fd_7', english: 'Water', transliteration: 'Paani', script: 'पाणी', language: 'Marathi', category: WordCategory.food),
  WordModel(id: 'mr_fd_8', english: 'Sweet / Dessert', transliteration: 'Godh', script: 'गोड', language: 'Marathi', category: WordCategory.food),
  WordModel(id: 'mr_fd_9', english: 'Hungry', transliteration: 'Bhuk lagli', script: 'भूक लागली', language: 'Marathi', category: WordCategory.food),
  WordModel(id: 'mr_fd_10', english: 'Delicious', transliteration: 'Chaangla ahe', script: 'चांगला आहे', language: 'Marathi', category: WordCategory.food),
];

// ─────────────────────────────────────────────────────────────
// PUNJABI
// ─────────────────────────────────────────────────────────────

final List<VocabStage> punjabiStages = [
  VocabStage(id: 1, title: 'Greetings', subtitle: 'Sat Sri Akaal!', category: WordCategory.greetings, language: 'Punjabi', words: punjabiGreetings),
  VocabStage(id: 2, title: 'Family', subtitle: 'Parivar', category: WordCategory.family, language: 'Punjabi', words: punjabiFamily),
  VocabStage(id: 3, title: 'Food', subtitle: 'Khana', category: WordCategory.food, language: 'Punjabi', words: punjabiFood),
];

const List<WordModel> punjabiGreetings = [
  WordModel(id: 'pa_g_1', english: 'Hello (Sikh)', transliteration: 'Sat Sri Akaal', script: 'ਸਤਿ ਸ੍ਰੀ ਅਕਾਲ', language: 'Punjabi', category: WordCategory.greetings, culturalNote: '"Sat Sri Akaal" means "God is the ultimate truth" — a Sikh greeting and blessing.'),
  WordModel(id: 'pa_g_2', english: 'Hello (Hindu/general)', transliteration: 'Namaste', script: 'ਨਮਸਤੇ', language: 'Punjabi', category: WordCategory.greetings),
  WordModel(id: 'pa_g_3', english: 'How are you?', transliteration: 'Ki haal hai? / Tussi kive ho?', script: 'ਕਿ ਹਾਲ ਹੈ?', language: 'Punjabi', category: WordCategory.greetings),
  WordModel(id: 'pa_g_4', english: 'I\'m well', transliteration: 'Main theek haan', script: 'ਮੈਂ ਠੀਕ ਹਾਂ', language: 'Punjabi', category: WordCategory.greetings),
  WordModel(id: 'pa_g_5', english: 'Thank you', transliteration: 'Shukriya / Dhanyavaad', script: 'ਸ਼ੁਕਰੀਆ', language: 'Punjabi', category: WordCategory.greetings),
  WordModel(id: 'pa_g_6', english: 'Yes', transliteration: 'Haan', script: 'ਹਾਂ', language: 'Punjabi', category: WordCategory.greetings),
  WordModel(id: 'pa_g_7', english: 'No', transliteration: 'Nahi', script: 'ਨਹੀਂ', language: 'Punjabi', category: WordCategory.greetings),
  WordModel(id: 'pa_g_8', english: 'Come in / Welcome', transliteration: 'Jee aayan nu', script: 'ਜੀ ਆਇਆਂ ਨੂੰ', language: 'Punjabi', category: WordCategory.greetings, culturalNote: '"Jee aayan nu" is one of the warmest welcomes — "welcome, you have come".'),
  WordModel(id: 'pa_g_9', english: 'Good morning', transliteration: 'Subh savera', script: 'ਸ਼ੁਭ ਸਵੇਰਾ', language: 'Punjabi', category: WordCategory.greetings),
  WordModel(id: 'pa_g_10', english: 'Goodbye', transliteration: 'Rabb rakha', script: 'ਰੱਬ ਰੱਖਾ', language: 'Punjabi', category: WordCategory.greetings, culturalNote: '"Rabb rakha" means "may God keep you safe" — a heartfelt farewell.'),
];

const List<WordModel> punjabiFamily = [
  WordModel(id: 'pa_f_1', english: 'Mother', transliteration: 'Maa / Bebe', script: 'ਮਾਂ / ਬੇਬੇ', language: 'Punjabi', category: WordCategory.family, culturalNote: '"Bebe" is the affectionate Punjabi term for mother.'),
  WordModel(id: 'pa_f_2', english: 'Father', transliteration: 'Papa / Bapu', script: 'ਪਾਪਾ / ਬਾਪੂ', language: 'Punjabi', category: WordCategory.family),
  WordModel(id: 'pa_f_3', english: 'Grandmother', transliteration: 'Dadi / Nani', script: 'ਦਾਦੀ / ਨਾਨੀ', language: 'Punjabi', category: WordCategory.family),
  WordModel(id: 'pa_f_4', english: 'Grandfather', transliteration: 'Dada / Nana', script: 'ਦਾਦਾ / ਨਾਨਾ', language: 'Punjabi', category: WordCategory.family),
  WordModel(id: 'pa_f_5', english: 'Older brother', transliteration: 'Veer / Bhai', script: 'ਵੀਰ / ਭਾਈ', language: 'Punjabi', category: WordCategory.family),
  WordModel(id: 'pa_f_6', english: 'Older sister', transliteration: 'Bhain / Didi', script: 'ਭੈਣ / ਦੀਦੀ', language: 'Punjabi', category: WordCategory.family),
  WordModel(id: 'pa_f_7', english: 'Uncle (father\'s brother)', transliteration: 'Chacha', script: 'ਚਾਚਾ', language: 'Punjabi', category: WordCategory.family),
  WordModel(id: 'pa_f_8', english: 'Family', transliteration: 'Parivar', script: 'ਪਰਿਵਾਰ', language: 'Punjabi', category: WordCategory.family),
  WordModel(id: 'pa_f_9', english: 'Son', transliteration: 'Putt', script: 'ਪੁੱਤ', language: 'Punjabi', category: WordCategory.family, culturalNote: '"Putt" is used as a term of endearment, even by strangers to children.'),
  WordModel(id: 'pa_f_10', english: 'Daughter', transliteration: 'Dhee', script: 'ਧੀ', language: 'Punjabi', category: WordCategory.family),
];

const List<WordModel> punjabiFood = [
  WordModel(id: 'pa_fd_1', english: 'Flatbread', transliteration: 'Roti', script: 'ਰੋਟੀ', language: 'Punjabi', category: WordCategory.food),
  WordModel(id: 'pa_fd_2', english: 'Lentils', transliteration: 'Dal', script: 'ਦਾਲ', language: 'Punjabi', category: WordCategory.food),
  WordModel(id: 'pa_fd_3', english: 'Butter', transliteration: 'Makhan', script: 'ਮੱਖਣ', language: 'Punjabi', category: WordCategory.food, culturalNote: 'Makhan on roti is a Punjabi institution.'),
  WordModel(id: 'pa_fd_4', english: 'Lassi', transliteration: 'Lassi', script: 'ਲੱਸੀ', language: 'Punjabi', category: WordCategory.food),
  WordModel(id: 'pa_fd_5', english: 'Mustard greens', transliteration: 'Sarson da saag', script: 'ਸਰਸੋਂ ਦਾ ਸਾਗ', language: 'Punjabi', category: WordCategory.food, culturalNote: 'With makki di roti — the iconic Punjabi winter dish.'),
  WordModel(id: 'pa_fd_6', english: 'Delicious', transliteration: 'Bahut swaadishta', script: 'ਬਹੁਤ ਸੁਆਦੀ', language: 'Punjabi', category: WordCategory.food),
  WordModel(id: 'pa_fd_7', english: 'Water', transliteration: 'Paani', script: 'ਪਾਣੀ', language: 'Punjabi', category: WordCategory.food),
  WordModel(id: 'pa_fd_8', english: 'Tea', transliteration: 'Chai', script: 'ਚਾਹ', language: 'Punjabi', category: WordCategory.food),
  WordModel(id: 'pa_fd_9', english: 'Hungry', transliteration: 'Bhukh lagghi', script: 'ਭੁੱਖ ਲੱਗੀ', language: 'Punjabi', category: WordCategory.food),
  WordModel(id: 'pa_fd_10', english: 'Eat more!', transliteration: 'Hor khaao!', script: 'ਹੋਰ ਖਾਓ!', language: 'Punjabi', category: WordCategory.food, culturalNote: 'The most Punjabi thing you can say to a guest.'),
];

// ─────────────────────────────────────────────────────────────
// URDU
// ─────────────────────────────────────────────────────────────

final List<VocabStage> urduStages = [
  VocabStage(id: 1, title: 'Greetings', subtitle: 'Assalamu Alaikum', category: WordCategory.greetings, language: 'Urdu', words: urduGreetings),
  VocabStage(id: 2, title: 'Family', subtitle: 'Khandaan', category: WordCategory.family, language: 'Urdu', words: urduFamily),
  VocabStage(id: 3, title: 'Food', subtitle: 'Khana', category: WordCategory.food, language: 'Urdu', words: urduFood),
];

const List<WordModel> urduGreetings = [
  WordModel(id: 'ur_g_1', english: 'Peace be upon you', transliteration: 'Assalamu Alaikum', script: 'السلام علیکم', language: 'Urdu', category: WordCategory.greetings, culturalNote: 'The traditional Islamic greeting. The response is "Wa Alaikum Assalam".'),
  WordModel(id: 'ur_g_2', english: 'Response to greeting', transliteration: 'Wa Alaikum Assalam', script: 'وعلیکم السلام', language: 'Urdu', category: WordCategory.greetings),
  WordModel(id: 'ur_g_3', english: 'How are you?', transliteration: 'Aap kaise hain? (m) / Kaisi hain? (f)', script: 'آپ کیسے ہیں؟', language: 'Urdu', category: WordCategory.greetings),
  WordModel(id: 'ur_g_4', english: 'I\'m well, by God\'s grace', transliteration: 'Main theek hoon, Alhamdulillah', script: 'میں ٹھیک ہوں، الحمدللہ', language: 'Urdu', category: WordCategory.greetings),
  WordModel(id: 'ur_g_5', english: 'Thank you', transliteration: 'Shukriya', script: 'شکریہ', language: 'Urdu', category: WordCategory.greetings),
  WordModel(id: 'ur_g_6', english: 'Please', transliteration: 'Meherbani', script: 'مہربانی', language: 'Urdu', category: WordCategory.greetings),
  WordModel(id: 'ur_g_7', english: 'Sorry', transliteration: 'Maafi chahta/chahti hoon', script: 'معافی چاہتا ہوں', language: 'Urdu', category: WordCategory.greetings),
  WordModel(id: 'ur_g_8', english: 'Welcome', transliteration: 'Khoosh aamdeed', script: 'خوش آمدید', language: 'Urdu', category: WordCategory.greetings),
  WordModel(id: 'ur_g_9', english: 'Goodbye', transliteration: 'Allah Hafiz / Khuda Hafiz', script: 'اللہ حافظ', language: 'Urdu', category: WordCategory.greetings, culturalNote: '"Allah Hafiz" (may God be your guardian) has largely replaced "Khuda Hafiz" in contemporary use.'),
  WordModel(id: 'ur_g_10', english: 'Good night', transliteration: 'Shab bakhair', script: 'شب بخیر', language: 'Urdu', category: WordCategory.greetings),
];

const List<WordModel> urduFamily = [
  WordModel(id: 'ur_f_1', english: 'Mother', transliteration: 'Ammi / Amma', script: 'امّی / امّا', language: 'Urdu', category: WordCategory.family, culturalNote: '"Ammi" is the most common Urdu/Muslim South Asian term for mother.'),
  WordModel(id: 'ur_f_2', english: 'Father', transliteration: 'Abbu / Abba', script: 'ابّو / ابّا', language: 'Urdu', category: WordCategory.family),
  WordModel(id: 'ur_f_3', english: 'Grandmother', transliteration: 'Dadi / Nani', script: 'دادی / نانی', language: 'Urdu', category: WordCategory.family),
  WordModel(id: 'ur_f_4', english: 'Grandfather', transliteration: 'Dada / Nana', script: 'دادا / نانا', language: 'Urdu', category: WordCategory.family),
  WordModel(id: 'ur_f_5', english: 'Older brother', transliteration: 'Bhai / Bhaijaan', script: 'بھائی / بھائی جان', language: 'Urdu', category: WordCategory.family),
  WordModel(id: 'ur_f_6', english: 'Older sister', transliteration: 'Apa / Aapi', script: 'آپا / آپی', language: 'Urdu', category: WordCategory.family, culturalNote: '"Aapi" is also used as a respectful address to older women outside the family.'),
  WordModel(id: 'ur_f_7', english: 'Family / Household', transliteration: 'Khandaan / Ghar waale', script: 'خاندان / گھر والے', language: 'Urdu', category: WordCategory.family),
  WordModel(id: 'ur_f_8', english: 'Uncle (mother\'s brother)', transliteration: 'Mamu', script: 'ماموں', language: 'Urdu', category: WordCategory.family),
  WordModel(id: 'ur_f_9', english: 'Uncle (father\'s brother)', transliteration: 'Chacha', script: 'چچا', language: 'Urdu', category: WordCategory.family),
  WordModel(id: 'ur_f_10', english: 'Son', transliteration: 'Beta', script: 'بیٹا', language: 'Urdu', category: WordCategory.family),
];

const List<WordModel> urduFood = [
  WordModel(id: 'ur_fd_1', english: 'Bread', transliteration: 'Roti / Naan', script: 'روٹی / نان', language: 'Urdu', category: WordCategory.food),
  WordModel(id: 'ur_fd_2', english: 'Rice dish', transliteration: 'Biryani', script: 'بریانی', language: 'Urdu', category: WordCategory.food, culturalNote: 'Biryani is practically a religion in Urdu-speaking households.'),
  WordModel(id: 'ur_fd_3', english: 'Meat', transliteration: 'Gosht', script: 'گوشت', language: 'Urdu', category: WordCategory.food),
  WordModel(id: 'ur_fd_4', english: 'Dal', transliteration: 'Dal', script: 'دال', language: 'Urdu', category: WordCategory.food),
  WordModel(id: 'ur_fd_5', english: 'Tea', transliteration: 'Chai / Qahwa', script: 'چائے', language: 'Urdu', category: WordCategory.food),
  WordModel(id: 'ur_fd_6', english: 'Sweet dish', transliteration: 'Mithai / Meetha', script: 'مٹھائی', language: 'Urdu', category: WordCategory.food),
  WordModel(id: 'ur_fd_7', english: 'Delicious', transliteration: 'Lazeez', script: 'لذیذ', language: 'Urdu', category: WordCategory.food, culturalNote: '"Lazeez" is a particularly poetic word for delicious — used in ghazals too.'),
  WordModel(id: 'ur_fd_8', english: 'Hungry', transliteration: 'Bhuuk lagi', script: 'بھوک لگی', language: 'Urdu', category: WordCategory.food),
  WordModel(id: 'ur_fd_9', english: 'Water', transliteration: 'Paani', script: 'پانی', language: 'Urdu', category: WordCategory.food),
  WordModel(id: 'ur_fd_10', english: 'Eat!', transliteration: 'Khaiye!', script: 'کھائیے!', language: 'Urdu', category: WordCategory.food),
];
