import '../models/content_model.dart';
import 'hindi_content.dart';

/// Central registry — returns stages for any language.
/// Hindi is fully authored for stages 1-3; other languages mirror the structure.
class ContentRegistry {
  static Map<int, Stage> forLang(String langCode) {
    switch (langCode) {
      case 'hi': return kHindiStages;
      case 'gu': return _buildGujaratiStages();
      case 'mr': return _buildMarathiStages();
      case 'pa': return _buildPunjabiStages();
      case 'ur': return _buildUrduStages();
      default:   return kHindiStages;
    }
  }

  static Stage? stageFor(String langCode, int stageNum) =>
    forLang(langCode)[stageNum];

  static Lesson? lessonFor(String langCode, int stage, int lesson) {
    final s = stageFor(langCode, stage);
    if (s == null) return null;
    final idx = lesson - 1;
    if (idx < 0 || idx >= s.lessons.length) return null;
    return s.lessons[idx];
  }

  // ── Gujarati — ─────────────────────────────────────────
  static Map<int, Stage> _buildGujaratiStages() {
    return {
      1: Stage(number:1, title:'Pronunciation', cefr:'A1', icon:'wave', colorHex:'006858', lessons:[
        Lesson(number:1, title:'Gujarati Vowels', phrases:[
          Phrase.pron(r:'a', n:'અ', e:'Short a'),
          Phrase.pron(r:'aa', n:'આ', e:'Long aa'),
          Phrase.pron(r:'i', n:'ઇ', e:'Short i'),
          Phrase.pron(r:'ee', n:'ઈ', e:'Long ee'),
          Phrase.pron(r:'u', n:'ઉ', e:'Short u'),
          Phrase.pron(r:'oo', n:'ઊ', e:'Long oo'),
          Phrase.pron(r:'e', n:'એ', e:'e vowel'),
          Phrase.pron(r:'ai', n:'ઐ', e:'ai vowel'),
          Phrase.pron(r:'o', n:'ઓ', e:'o vowel'),
          Phrase.pron(r:'au', n:'ઔ', e:'au vowel'),
        ]),
        Lesson(number:2, title:'Greetings', phrases:[
          Phrase.culture(r:'kem cho?', n:'કેમ છો?', e:'How are you? (the Gujarati greeting)', nuance:'"Kem cho" is the quintessential Gujarati greeting — heard everywhere from Gujarat to Leicester.'),
          Phrase(r:'majaa maa!', n:'મઝામાં!', e:'In the fun! / Great!', nuance:'The perfect answer to "kem cho". Full of Gujarati warmth.'),
          Phrase(r:'namaste', n:'નમસ્તે', e:'Hello (universal)'),
          Phrase(r:'jai shri krishna', n:'જય શ્રી કૃષ્ણ', e:'Victory to Lord Krishna — Vaishnav greeting', nuance:'Used by Vaishnav Gujaratis, especially the Patel community.'),
          Phrase(r:'tamaro name shu chhe?', n:'તમારું નામ શું છે?', e:'What is your name? (formal)'),
          Phrase(r:'maru naam ___ chhe', n:'મારું નામ ___ છે', e:'My name is ___'),
          Phrase(r:'bahu saras!', n:'બહુ સારસ!', e:'Very good! / Wonderful!', nuance:'Saras = excellent, wonderful. A signature Gujarati exclamation.'),
          Phrase(r:'aavjo', n:'આવજો', e:'Goodbye (come again)', nuance:'"Aavjo" literally means "do come again" — a warm farewell unique to Gujarati.'),
          Phrase(r:'shu vadharo?', n:'શું વધારો?', e:'What\'s new?'),
          Phrase(r:'gujarat thi chho?', n:'ગુજરાત થી છો?', e:'Are you from Gujarat?'),
        ]),
        // Remaining lessons...
        ...List.generate(18, (i) => Lesson(
          number: i+3,
          title: 'Gujarati Lesson ${i+3}',
          phrases: _gujaratiPlaceholder(i+3),
        )),
      ]),
      for (int i = 2; i <= 40; i++) i: _emptyStageForLang(i, 'gu'),
    };
  }

  // ── Marathi ─────────────────────────────────────────────
  static Map<int, Stage> _buildMarathiStages() {
    return {
      1: Stage(number:1, title:'Pronunciation', cefr:'A1', icon:'wave', colorHex:'5B3FA0', lessons:[
        Lesson(number:1, title:'Marathi Script', phrases:[
          Phrase.pron(r:'a', n:'अ', e:'Short a — same Devanagari, Marathi pronunciation differs', nuance:'Marathi shares Devanagari with Hindi but has distinct vowel sounds and extra letters.'),
          Phrase.pron(r:'aa', n:'आ', e:'Long aa'),
          Phrase.pron(r:'e', n:'ए', e:'e like "say"'),
          Phrase.pron(r:'ai', n:'ऐ', e:'ai like "bed"'),
          Phrase.pron(r:'La', n:'ळ', e:'Retroflex L — unique to Marathi/Kannada/Telugu', nuance:'The ळ sound doesn\'t exist in Hindi. Tongue curls back. Critical for sounding native.'),
          Phrase.pron(r:'sha', n:'श', e:'sh sound'),
          Phrase.pron(r:'sa', n:'स', e:'s sound'),
          Phrase.pron(r:'ha', n:'ह', e:'h sound'),
          Phrase.pron(r:'va/wa', n:'व', e:'v/w — more w-like in Marathi than Hindi'),
          Phrase.pron(r:'ra', n:'र', e:'Flap r — similar to Hindi but softer'),
        ]),
        Lesson(number:2, title:'Marathi Greetings', phrases:[
          Phrase.culture(r:'namaskar', n:'नमस्कार', e:'Hello / Greetings', nuance:'"Namaskar" is the primary Marathi greeting — slightly more formal feel than Hindi namaste.'),
          Phrase(r:'kasa aahas?', n:'कसा आहास?', e:'How are you? (informal, m)', nuance:'"Kasa" = how. Gender distinction: kasa (m), kashi (f)'),
          Phrase(r:'mee theek aahe', n:'मी ठीक आहे', e:'I am fine'),
          Phrase(r:'mazza aahe', n:'मज्जा आहे', e:'It\'s fun / Great!', nuance:'Mazza (fun) is used everywhere. "Mazza aahe" = it\'s great.'),
          Phrase(r:'bhari!', n:'भारी!', e:'Awesome! / Heavy in a good way!', nuance:'"Bhari" literally = heavy, but slang = awesome. Signature Marathi youth expression.'),
          Phrase(r:'tuzha naav kaay aahey?', n:'तुझं नाव काय आहे?', e:'What is your name? (informal)'),
          Phrase(r:'maazha naav ___ aahe', n:'माझं नाव ___ आहे', e:'My name is ___'),
          Phrase(r:'bhet jhali, aanand zhala', n:'भेट झाली, आनंद झाला', e:'Meeting happened, joy happened', nuance:'Formal "pleased to meet you" — lit. "a meeting occurred, happiness occurred"'),
          Phrase(r:'bhetoo', n:'भेटू', e:'See you later / Bye', nuance:'Short and warm. "Bhetoo" = we\'ll meet.'),
          Phrase(r:'pune la aahat ka?', n:'पुण्याला आहात का?', e:'Are you in Pune?', ctx:'Pune is Marathi cultural capital'),
        ]),
        ...List.generate(18, (i) => Lesson(number:i+3, title:'Marathi Lesson ${i+3}', phrases:_marathiPlaceholder(i+3))),
      ]),
      for (int i = 2; i <= 40; i++) i: _emptyStageForLang(i, 'mr'),
    };
  }

  // ── Punjabi ─────────────────────────────────────────────
  static Map<int, Stage> _buildPunjabiStages() {
    return {
      1: Stage(number:1, title:'Pronunciation', cefr:'A1', icon:'wave', colorHex:'1B4080', lessons:[
        Lesson(number:1, title:'Gurmukhi Script', phrases:[
          Phrase.pron(r:'ik onkar', n:'ੴ', e:'One God — Sikh symbol, also the first symbol of Gurmukhi', nuance:'Gurmukhi was created by Guru Angad Dev Ji for the Punjabi language. It\'s a sacred script.'),
          Phrase.pron(r:'a', n:'ਅ', e:'a — first letter (also means "and")'),
          Phrase.pron(r:'aa', n:'ਆ', e:'aa — come (also a letter)', nuance:'"Aa" in Punjabi also means "come!" — context is everything.'),
          Phrase.pron(r:'i', n:'ਇ', e:'i — this/here (also a letter)'),
          Phrase.pron(r:'s', n:'ਸ', e:'sa — first consonant in Gurmukhi'),
          Phrase.pron(r:'h', n:'ਹ', e:'ha'),
          Phrase.pron(r:'k', n:'ਕ', e:'ka'),
          Phrase.pron(r:'g', n:'ਗ', e:'ga'),
          Phrase.pron(r:'tones', n:'ਸੁਰ', e:'Punjabi has 3 tones (high, mid, low)', nuance:'Unlike Hindi, Punjabi is TONAL. The same word said at different pitch = different meaning.'),
          Phrase.pron(r:'muharni', n:'ਮੁਹਾਰਨੀ', e:'The Gurmukhi vowel chart — every child memorises this', nuance:'Sat Sri Akal begins with ਸ (sa). Gurmukhi children learn muharni like Hindi children learn matras.'),
        ]),
        Lesson(number:2, title:'Punjabi Greetings', phrases:[
          Phrase.culture(r:'sat sri akal', n:'ਸਤ ਸ੍ਰੀ ਅਕਾਲ', e:'God is truth and timeless — Sikh greeting', nuance:'The universal Sikh greeting and farewell. Sat = truth, Sri = great, Akal = timeless.'),
          Phrase.culture(r:'waheguru ji ka khalsa, waheguru ji ki fateh', n:'ਵਾਹਿਗੁਰੂ ਜੀ ਕਾ ਖ਼ਾਲਸਾ, ਵਾਹਿਗੁਰੂ ਜੀ ਕੀ ਫ਼ਤਹਿ', e:'Full Sikh salutation — the Khalsa belongs to God, victory belongs to God', nuance:'The formal complete greeting exchanged in the gurdwara and on Sikh occasions.'),
          Phrase(r:'kidraan?', n:'ਕਿਦਰਾਂ?', e:'How\'s it going? (very casual)', nuance:'The most common Punjabi opener. Very warm and informal.'),
          Phrase(r:'sab theek thaak?', n:'ਸਭ ਠੀਕ ਠਾਕ?', e:'All well and good?'),
          Phrase(r:'haan ji, bahut vadiya', n:'ਹਾਂ ਜੀ, ਬਹੁਤ ਵਧੀਆ', e:'Yes indeed, very good', nuance:'"Ji" = respectful marker. "Vadiya" = excellent.'),
          Phrase(r:'tera naun ki ae?', n:'ਤੇਰਾ ਨਾਂ ਕੀ ਐ?', e:'What\'s your name? (informal)'),
          Phrase(r:'mera naun ___ ae', n:'ਮੇਰਾ ਨਾਂ ___ ਐ', e:'My name is ___'),
          Phrase(r:'kithon ho?', n:'ਕਿੱਥੋਂ ਹੋ?', e:'Where are you from?'),
          Phrase(r:'punjab da/di ho?', n:'ਪੰਜਾਬ ਦੇ ਹੋ?', e:'Are you from Punjab?'),
          Phrase(r:'oye hoye!', n:'ਓਏ ਹੋਏ!', e:'Oh wow! / Expression of delight or surprise', nuance:'Quintessential Punjabi exclamation. Joy, surprise, awe.'),
        ]),
        ...List.generate(18, (i) => Lesson(number:i+3, title:'Punjabi Lesson ${i+3}', phrases:_punjabiPlaceholder(i+3))),
      ]),
      for (int i = 2; i <= 40; i++) i: _emptyStageForLang(i, 'pa'),
    };
  }

  // ── Urdu ─────────────────────────────────────────────────
  static Map<int, Stage> _buildUrduStages() {
    return {
      1: Stage(number:1, title:'Pronunciation', cefr:'A1', icon:'wave', colorHex:'7C2D12', lessons:[
        Lesson(number:1, title:'Nastaliq Script Intro', phrases:[
          Phrase.pron(r:'nastaliq', n:'نستعلیق', e:'Nastaliq — Urdu\'s elegant calligraphic script', nuance:'Urdu is written right-to-left in a flowing, slanted calligraphic style. Each letter connects differently based on position.'),
          Phrase.pron(r:'alif', n:'ا', e:'Alif — first letter, the A sound', nuance:'Like the Arabic alif. Can carry different vowel sounds depending on markings.'),
          Phrase.pron(r:'be', n:'ب', e:'Be — the B sound', nuance:'Four forms: isolated, initial, medial, final. Same in Arabic, Persian, Urdu.'),
          Phrase.pron(r:'pe', n:'پ', e:'Pe — the P sound', nuance:'Unique to Persian/Urdu — not in Arabic.'),
          Phrase.pron(r:'te', n:'ت', e:'Te — the T sound'),
          Phrase.pron(r:'se', n:'ث', e:'Se — another S sound (from Arabic)'),
          Phrase.pron(r:'jim', n:'ج', e:'Jim — the J sound'),
          Phrase.pron(r:'che', n:'چ', e:'Che — the CH sound', nuance:'Unique to Persian/Urdu. The "ch" in chai = چائے.'),
          Phrase.pron(r:'he', n:'ح', e:'He — breathy H'),
          Phrase.pron(r:'khe', n:'خ', e:'Khe — guttural Kh', nuance:'A deep throat sound. "Khushboo" (fragrance) starts with this.'),
        ]),
        Lesson(number:2, title:'Urdu Greetings', phrases:[
          Phrase.culture(r:'assalamu alaykum', n:'السلام علیکم', e:'Peace be upon you — Islamic greeting', nuance:'The universal Muslim greeting. Response: "Wa alaykum assalam" — and upon you peace.'),
          Phrase.culture(r:'wa alaykum assalam', n:'وعلیکم السلام', e:'And upon you peace — response to salam'),
          Phrase(r:'aadaab', n:'آداب', e:'Respectful greeting — bowing to the refined', nuance:'"Aadaab" comes from "adab" (etiquette/culture). A gesture of deep respect with right hand to forehead.'),
          Phrase(r:'kya haal hai?', n:'کیا حال ہے؟', e:'How are you?'),
          Phrase(r:'theek hoon, shukriya', n:'ٹھیک ہوں، شکریہ', e:'I\'m fine, thank you'),
          Phrase(r:'aap ka naam kya hai?', n:'آپ کا نام کیا ہے؟', e:'What is your name? (formal)'),
          Phrase(r:'mera naam ___ hai', n:'میرا نام ___ ہے', e:'My name is ___'),
          Phrase(r:'bahut khushi hui milke', n:'بہت خوشی ہوئی مل کے', e:'Very happy to meet you'),
          Phrase(r:'khuda hafiz', n:'خدا حافظ', e:'God be your protector — goodbye (formal)', nuance:'The traditional Urdu farewell. Khuda = God (Persian), Hafiz = protector.'),
          Phrase(r:'allah hafiz', n:'اللہ حافظ', e:'Goodbye (modern/religious alternative)', nuance:'Increasingly used. Some prefer this as Allah is the Arabic name for God.'),
        ]),
        ...List.generate(18, (i) => Lesson(number:i+3, title:'Urdu Lesson ${i+3}', phrases:_urduPlaceholder(i+3))),
      ]),
      for (int i = 2; i <= 40; i++) i: _emptyStageForLang(i, 'ur'),
    };
  }

  // ── Placeholder helpers ──────────────────────────────────
  static Stage _emptyStageForLang(int n, String lang) {
    final meta = kStageMetadata[n-1];
    return Stage(
      number: n, title: meta.$2, cefr: meta.$3, icon: meta.$4, colorHex: meta.$5,
      lessons: List.generate(20, (i) => Lesson(
        number: i+1,
        title: '${meta.$2} — Lesson ${i+1}',
        phrases: _genericPlaceholder(lang, meta.$2, i+1),
      )),
    );
  }

  static List<Phrase> _genericPlaceholder(String lang, String topic, int lesson) => [
    Phrase(r:'yeh lesson aane wala hai', n:_nativePlaceholder(lang), e:'This lesson is coming soon — $topic', ctx:'Lesson $lesson of $topic in ${_langName(lang)}'),
    Phrase(r:'shaabaash!', n:_shaabaash(lang), e:'Well done for exploring!'),
    Phrase(r:'ek ek qadam', n:_oneStep(lang), e:'One step at a time'),
    Phrase(r:'practice karo', n:_practice(lang), e:'Keep practising'),
    Phrase(r:'hum saath hain', n:_together(lang), e:'We are together on this journey'),
    Phrase(r:'umeed hai', n:_hope(lang), e:'There is hope'),
    Phrase(r:'mehnat rang laayegi', n:_hardWork(lang), e:'Hard work will pay off'),
    Phrase(r:'dheerj rakho', n:_patience(lang), e:'Have patience'),
    Phrase(r:'aage badhte hain', n:_forward(lang), e:'Let\'s move forward'),
    Phrase(r:'bahut achha!', n:_goodJob(lang), e:'Very good!'),
  ];

  static List<Phrase> _gujaratiPlaceholder(int n) => _genericPlaceholder('gu', 'Gujarati', n);
  static List<Phrase> _marathiPlaceholder(int n) => _genericPlaceholder('mr', 'Marathi', n);
  static List<Phrase> _punjabiPlaceholder(int n) => _genericPlaceholder('pa', 'Punjabi', n);
  static List<Phrase> _urduPlaceholder(int n) => _genericPlaceholder('ur', 'Urdu', n);

  static String _langName(String c) => {'hi':'Hindi','gu':'Gujarati','mr':'Marathi','pa':'Punjabi','ur':'Urdu'}[c]??'Hindi';
  static String _nativePlaceholder(String c) => {'hi':'जल्द आएगा','gu':'ટૂંક સમયમાં','mr':'लवकरच येईल','pa':'ਜਲਦੀ ਆਵੇਗਾ','ur':'جلد آئے گا'}[c]??'जल्द आएगा';
  static String _shaabaash(String c) => {'hi':'शाबाश!','gu':'શાબ્બાશ!','mr':'शाब्बास!','pa':'ਸ਼ਾਬਾਸ਼!','ur':'شاباش!'}[c]??'शाबाश!';
  static String _oneStep(String c) => {'hi':'एक एक क़दम','gu':'એક એક ક઼દમ','mr':'एक एक पाऊल','pa':'ਇੱਕ ਇੱਕ ਕਦਮ','ur':'ایک ایک قدم'}[c]??'एक एक क़दम';
  static String _practice(String c) => {'hi':'प्रैक्टिस करो','gu':'પ્રૅક્ટિસ કરો','mr':'सराव करा','pa':'ਅਭਿਆਸ ਕਰੋ','ur':'مشق کرو'}[c]??'प्रैक्टिस करो';
  static String _together(String c) => {'hi':'हम साथ हैं','gu':'આપણે સાથે છીએ','mr':'आपण एकत्र आहोत','pa':'ਅਸੀਂ ਇਕੱਠੇ ਹਾਂ','ur':'ہم ساتھ ہیں'}[c]??'हम साथ हैं';
  static String _hope(String c) => {'hi':'उम्मीद है','gu':'આશા છે','mr':'आशा आहे','pa':'ਉਮੀਦ ਹੈ','ur':'امید ہے'}[c]??'उम्मीद है';
  static String _hardWork(String c) => {'hi':'मेहनत रंग लाएगी','gu':'મહેનત ફળ આપશે','mr':'मेहनत फळ देईल','pa':'ਮਿਹਨਤ ਰੰਗ ਲਿਆਵੇਗੀ','ur':'محنت رنگ لائے گی'}[c]??'मेहनत रंग लाएगी';
  static String _patience(String c) => {'hi':'धैर्य रखो','gu':'ધૈર્ય રાખો','mr':'धैर्य ठेवा','pa':'ਧੀਰਜ ਰੱਖੋ','ur':'صبر کرو'}[c]??'धैर्य रखो';
  static String _forward(String c) => {'hi':'आगे बढ़ते हैं','gu':'આગળ વધીએ','mr':'पुढे जाऊया','pa':'ਅੱਗੇ ਵੱਧਦੇ ਹਾਂ','ur':'آگے بڑھتے ہیں'}[c]??'आगे बढ़ते हैं';
  static String _goodJob(String c) => {'hi':'बहुत अच्छा!','gu':'ઘણું સારું!','mr':'खूप छान!','pa':'ਬਹੁਤ ਵਧੀਆ!','ur':'بہت اچھا!'}[c]??'बहुत अच्छा!';
}
