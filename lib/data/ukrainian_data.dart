import 'models/letter.dart';
import 'models/example_word.dart';

class UkrainianData {
  UkrainianData._();

  // ─── Vowels ───────────────────────────────────────────────────────────

  static const List<UkrainianLetter> vowels = [
    UkrainianLetter(
      letter: 'А а',
      uppercase: 'А',
      lowercase: 'а',
      sound: '/ɑ/',
      likeEnglish: 'father',
      exampleWord: 'адреса',
      meaning: 'address',
      category: LetterCategory.vowel,
    ),
    UkrainianLetter(
      letter: 'Е е',
      uppercase: 'Е',
      lowercase: 'е',
      sound: '/ɛ/',
      likeEnglish: 'bed',
      exampleWord: 'енергія',
      meaning: 'energy',
      category: LetterCategory.vowel,
    ),
    UkrainianLetter(
      letter: 'И и',
      uppercase: 'И',
      lowercase: 'и',
      sound: '/ɪ/',
      likeEnglish: 'bit',
      exampleWord: "ім'я",
      meaning: 'name',
      category: LetterCategory.vowel,
    ),
    UkrainianLetter(
      letter: 'І і',
      uppercase: 'І',
      lowercase: 'і',
      sound: '/i/',
      likeEnglish: 'see',
      exampleWord: 'історія',
      meaning: 'history',
      category: LetterCategory.vowel,
    ),
    UkrainianLetter(
      letter: 'Ї ї',
      uppercase: 'Ї',
      lowercase: 'ї',
      sound: '/ji/',
      likeEnglish: 'yeeld',
      exampleWord: 'їжак',
      meaning: 'hedgehog',
      category: LetterCategory.vowel,
    ),
    UkrainianLetter(
      letter: 'О о',
      uppercase: 'О',
      lowercase: 'о',
      sound: '/ɔ/',
      likeEnglish: 'hot',
      exampleWord: 'око',
      meaning: 'eye',
      category: LetterCategory.vowel,
    ),
    UkrainianLetter(
      letter: 'У у',
      uppercase: 'У',
      lowercase: 'у',
      sound: '/u/',
      likeEnglish: 'boot',
      exampleWord: 'учень',
      meaning: 'student',
      category: LetterCategory.vowel,
    ),
    UkrainianLetter(
      letter: 'Ю ю',
      uppercase: 'Ю',
      lowercase: 'ю',
      sound: '/ju/',
      likeEnglish: 'you',
      exampleWord: 'юнак',
      meaning: 'young man',
      category: LetterCategory.vowel,
    ),
    UkrainianLetter(
      letter: 'Я я',
      uppercase: 'Я',
      lowercase: 'я',
      sound: '/jɑ/',
      likeEnglish: 'yard',
      exampleWord: 'яблуко',
      meaning: 'apple',
      category: LetterCategory.vowel,
    ),
  ];

  // ─── Voiced Consonants ────────────────────────────────────────────────

  static const List<UkrainianLetter> voicedConsonants = [
    UkrainianLetter(
      letter: 'Б б',
      uppercase: 'Б',
      lowercase: 'б',
      sound: '/b/',
      likeEnglish: 'bat',
      exampleWord: 'батько',
      meaning: 'father',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'В в',
      uppercase: 'В',
      lowercase: 'в',
      sound: '/w~v/',
      likeEnglish: 'vine / wine',
      exampleWord: 'вода',
      meaning: 'water',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'Г г',
      uppercase: 'Г',
      lowercase: 'г',
      sound: '/ɦ/',
      likeEnglish: 'breathy h',
      exampleWord: 'гора',
      meaning: 'mountain',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'Ґ ґ',
      uppercase: 'Ґ',
      lowercase: 'ґ',
      sound: '/ɡ/',
      likeEnglish: 'go',
      exampleWord: 'ґанок',
      meaning: 'porch',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'Д д',
      uppercase: 'Д',
      lowercase: 'д',
      sound: '/d/',
      likeEnglish: 'dog',
      exampleWord: 'дім',
      meaning: 'home',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'Ж ж',
      uppercase: 'Ж',
      lowercase: 'ж',
      sound: '/ʒ/',
      likeEnglish: 'pleasure',
      exampleWord: 'жінка',
      meaning: 'woman',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'З з',
      uppercase: 'З',
      lowercase: 'з',
      sound: '/z/',
      likeEnglish: 'zoo',
      exampleWord: 'зірка',
      meaning: 'star',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'Дж дж',
      uppercase: 'Дж',
      lowercase: 'дж',
      sound: '/dʒ/',
      likeEnglish: 'joy',
      exampleWord: 'джерело',
      meaning: 'spring/source',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'Дз дз',
      uppercase: 'Дз',
      lowercase: 'дз',
      sound: '/dz/',
      likeEnglish: 'ads',
      exampleWord: 'дзвоник',
      meaning: 'bell',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'Л л',
      uppercase: 'Л',
      lowercase: 'л',
      sound: '/l/',
      likeEnglish: 'lamp',
      exampleWord: 'любов',
      meaning: 'love',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'М м',
      uppercase: 'М',
      lowercase: 'м',
      sound: '/m/',
      likeEnglish: 'man',
      exampleWord: 'мама',
      meaning: 'mum',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'Н н',
      uppercase: 'Н',
      lowercase: 'н',
      sound: '/n/',
      likeEnglish: 'not',
      exampleWord: 'небо',
      meaning: 'sky',
      category: LetterCategory.voicedConsonant,
    ),
    UkrainianLetter(
      letter: 'Р р',
      uppercase: 'Р',
      lowercase: 'р',
      sound: '/r/',
      likeEnglish: 'rolled r',
      exampleWord: 'рука',
      meaning: 'hand',
      category: LetterCategory.voicedConsonant,
    ),
  ];

  // ─── Voiceless Consonants ─────────────────────────────────────────────

  static const List<UkrainianLetter> voicelessConsonants = [
    UkrainianLetter(
      letter: 'К к',
      uppercase: 'К',
      lowercase: 'к',
      sound: '/k/',
      likeEnglish: 'kite',
      exampleWord: 'кава',
      meaning: 'coffee',
      category: LetterCategory.voicelessConsonant,
    ),
    UkrainianLetter(
      letter: 'П п',
      uppercase: 'П',
      lowercase: 'п',
      sound: '/p/',
      likeEnglish: 'pen',
      exampleWord: 'птах',
      meaning: 'bird',
      category: LetterCategory.voicelessConsonant,
    ),
    UkrainianLetter(
      letter: 'С с',
      uppercase: 'С',
      lowercase: 'с',
      sound: '/s/',
      likeEnglish: 'sun',
      exampleWord: 'сонце',
      meaning: 'sun',
      category: LetterCategory.voicelessConsonant,
    ),
    UkrainianLetter(
      letter: 'Т т',
      uppercase: 'Т',
      lowercase: 'т',
      sound: '/t/',
      likeEnglish: 'top',
      exampleWord: 'тато',
      meaning: 'dad',
      category: LetterCategory.voicelessConsonant,
    ),
    UkrainianLetter(
      letter: 'Ф ф',
      uppercase: 'Ф',
      lowercase: 'ф',
      sound: '/f/',
      likeEnglish: 'fan',
      exampleWord: 'фільм',
      meaning: 'film',
      category: LetterCategory.voicelessConsonant,
    ),
    UkrainianLetter(
      letter: 'Х х',
      uppercase: 'Х',
      lowercase: 'х',
      sound: '/x/',
      likeEnglish: 'loch (Scottish)',
      exampleWord: 'хліб',
      meaning: 'bread',
      category: LetterCategory.voicelessConsonant,
    ),
    UkrainianLetter(
      letter: 'Ц ц',
      uppercase: 'Ц',
      lowercase: 'ц',
      sound: '/ts/',
      likeEnglish: 'cats',
      exampleWord: 'цукор',
      meaning: 'sugar',
      category: LetterCategory.voicelessConsonant,
    ),
    UkrainianLetter(
      letter: 'Ч ч',
      uppercase: 'Ч',
      lowercase: 'ч',
      sound: '/tʃ/',
      likeEnglish: 'chair',
      exampleWord: 'чай',
      meaning: 'tea',
      category: LetterCategory.voicelessConsonant,
    ),
    UkrainianLetter(
      letter: 'Ш ш',
      uppercase: 'Ш',
      lowercase: 'ш',
      sound: '/ʃ/',
      likeEnglish: 'ship',
      exampleWord: 'школа',
      meaning: 'school',
      category: LetterCategory.voicelessConsonant,
    ),
    UkrainianLetter(
      letter: 'Щ щ',
      uppercase: 'Щ',
      lowercase: 'щ',
      sound: '/ʃtʃ/',
      likeEnglish: 'fresh cheese',
      exampleWord: 'щастя',
      meaning: 'happiness',
      category: LetterCategory.voicelessConsonant,
    ),
  ];

  // ─── Special Signs ────────────────────────────────────────────────────

  static const List<UkrainianLetter> specialSigns = [
    UkrainianLetter(
      letter: 'Ь ь',
      uppercase: 'Ь',
      lowercase: 'ь',
      sound: '',
      likeEnglish: 'softens the preceding consonant',
      exampleWord: 'день',
      meaning: 'day',
      category: LetterCategory.special,
    ),
    UkrainianLetter(
      letter: "' (apostrophe)",
      uppercase: "'",
      lowercase: "'",
      sound: '',
      likeEnglish: 'separates a consonant from a following iotated vowel',
      exampleWord: "сім'я",
      meaning: 'family',
      category: LetterCategory.special,
    ),
  ];

  // ─── All Letters Combined ─────────────────────────────────────────────

  static const List<UkrainianLetter> allLetters = [
    ...vowels,
    ...voicedConsonants,
    ...voicelessConsonants,
    ...specialSigns,
  ];

  // ─── Consonant + Vowel Syllable Grid ──────────────────────────────────

  static const List<String> consonantHeaders = [
    'Б', 'В', 'Г', 'Ґ', 'Д', 'Ж', 'З',
    'К', 'Л', 'М', 'Н', 'П', 'Р', 'С',
    'Т', 'Ф', 'Х', 'Ц', 'Ч', 'Ш', 'Щ',
  ];

  static const List<String> vowelHeaders = [
    'А', 'О', 'У', 'Е', 'И', 'І', 'Ї', 'Ю', 'Я',
  ];

  /// 21 rows (consonants) x 9 columns (vowels).
  /// Row order matches [consonantHeaders], column order matches [vowelHeaders].
  static const List<List<String>> consonantVowelGrid = [
    // Б
    ['ба', 'бо', 'бу', 'бе', 'би', 'бі', '—', 'бю', 'бя'],
    // В
    ['ва', 'во', 'ву', 'ве', 'ви', 'ві', '—', 'вю', 'вя'],
    // Г
    ['га', 'го', 'гу', 'ге', 'ги', 'гі', '—', 'гю', 'гя'],
    // Ґ
    ['ґа', 'ґо', 'ґу', 'ґе', 'ґи', 'ґі', '—', 'ґю', 'ґя'],
    // Д
    ['да', 'до', 'ду', 'де', 'ди', 'ді', '—', 'дю', 'дя'],
    // Ж
    ['жа', 'жо', 'жу', 'же', 'жи', 'жі', '—', 'жю', 'жя'],
    // З
    ['за', 'зо', 'зу', 'зе', 'зи', 'зі', '—', 'зю', 'зя'],
    // К
    ['ка', 'ко', 'ку', 'ке', 'ки', 'кі', '—', 'кю', 'кя'],
    // Л
    ['ла', 'ло', 'лу', 'ле', 'ли', 'лі', '—', 'лю', 'ля'],
    // М
    ['ма', 'мо', 'му', 'ме', 'ми', 'мі', '—', 'мю', 'мя'],
    // Н
    ['на', 'но', 'ну', 'не', 'ни', 'ні', '—', 'ню', 'ня'],
    // П
    ['па', 'по', 'пу', 'пе', 'пи', 'пі', '—', 'пю', 'пя'],
    // Р
    ['ра', 'ро', 'ру', 'ре', 'ри', 'рі', '—', 'рю', 'ря'],
    // С
    ['са', 'со', 'су', 'се', 'си', 'сі', '—', 'сю', 'ся'],
    // Т
    ['та', 'то', 'ту', 'те', 'ти', 'ті', '—', 'тю', 'тя'],
    // Ф
    ['фа', 'фо', 'фу', 'фе', 'фи', 'фі', '—', 'фю', 'фя'],
    // Х
    ['ха', 'хо', 'ху', 'хе', 'хи', 'хі', '—', 'хю', 'хя'],
    // Ц
    ['ца', 'цо', 'цу', 'це', 'ци', 'ці', '—', 'цю', 'ця'],
    // Ч
    ['ча', 'чо', 'чу', 'че', 'чи', 'чі', '—', 'чю', 'чя'],
    // Ш
    ['ша', 'шо', 'шу', 'ше', 'ши', 'ші', '—', 'шю', 'шя'],
    // Щ
    ['ща', 'що', 'щу', 'ще', 'щи', 'щі', '—', 'щю', 'щя'],
  ];

  // ─── Vowel + Consonant Reverse Syllable Grid ─────────────────────────

  static const List<String> reverseVowelHeaders = [
    'А', 'О', 'У', 'Е', 'И', 'І',
  ];

  static const List<String> reverseConsonantHeaders = [
    'Б', 'В', 'Г', 'Д', 'Ж', 'З', 'К', 'Л', 'М', 'Н',
    'П', 'Р', 'С', 'Т', 'Ф', 'Х', 'Ц', 'Ч', 'Ш', 'Щ',
  ];

  /// 6 rows (vowels) x 20 columns (consonants).
  /// Row order matches [reverseVowelHeaders], column order matches [reverseConsonantHeaders].
  static const List<List<String>> vowelConsonantGrid = [
    // А
    ['аб', 'ав', 'аг', 'ад', 'аж', 'аз', 'ак', 'ал', 'ам', 'ан', 'ап', 'ар', 'ас', 'ат', 'аф', 'ах', 'ац', 'ач', 'аш', 'ащ'],
    // О
    ['об', 'ов', 'ог', 'од', 'ож', 'оз', 'ок', 'ол', 'ом', 'он', 'оп', 'ор', 'ос', 'от', 'оф', 'ох', 'оц', 'оч', 'ош', 'ощ'],
    // У
    ['уб', 'ув', 'уг', 'уд', 'уж', 'уз', 'ук', 'ул', 'ум', 'ун', 'уп', 'ур', 'ус', 'ут', 'уф', 'ух', 'уц', 'уч', 'уш', 'ущ'],
    // Е
    ['еб', 'ев', 'ег', 'ед', 'еж', 'ез', 'ек', 'ел', 'ем', 'ен', 'еп', 'ер', 'ес', 'ет', 'еф', 'ех', 'ец', 'еч', 'еш', 'ещ'],
    // И
    ['иб', 'ив', 'иг', 'ид', 'иж', 'из', 'ик', 'ил', 'им', 'ин', 'ип', 'ир', 'ис', 'ит', 'иф', 'их', 'иц', 'ич', 'иш', 'ищ'],
    // І
    ['іб', 'ів', 'іг', 'ід', 'іж', 'із', 'ік', 'іл', 'ім', 'ін', 'іп', 'ір', 'іс', 'іт', 'іф', 'іх', 'іц', 'іч', 'іш', 'іщ'],
  ];

  // ─── Example Words ────────────────────────────────────────────────────

  static const List<ExampleWord> exampleWords = [
    // А
    ExampleWord(letter: 'А', word: 'абетка', meaning: 'alphabet'),
    ExampleWord(letter: 'А', word: 'авто', meaning: 'car'),
    ExampleWord(letter: 'А', word: 'арбуз', meaning: 'watermelon'),
    // Б
    ExampleWord(letter: 'Б', word: 'банан', meaning: 'banana'),
    ExampleWord(letter: 'Б', word: 'білий', meaning: 'white'),
    ExampleWord(letter: 'Б', word: 'будинок', meaning: 'building'),
    // В
    ExampleWord(letter: 'В', word: 'вікно', meaning: 'window'),
    ExampleWord(letter: 'В', word: 'вечір', meaning: 'evening'),
    ExampleWord(letter: 'В', word: 'вулиця', meaning: 'street'),
    // Г
    ExampleWord(letter: 'Г', word: 'голова', meaning: 'head'),
    ExampleWord(letter: 'Г', word: 'гарний', meaning: 'beautiful'),
    ExampleWord(letter: 'Г', word: 'гроші', meaning: 'money'),
    // Ґ
    ExampleWord(letter: 'Ґ', word: 'ґудзик', meaning: 'button'),
    ExampleWord(letter: 'Ґ', word: 'ґанок', meaning: 'porch'),
    ExampleWord(letter: 'Ґ', word: 'ґрунт', meaning: 'soil'),
    // Д
    ExampleWord(letter: 'Д', word: 'дерево', meaning: 'tree'),
    ExampleWord(letter: 'Д', word: 'добрий', meaning: 'good'),
    ExampleWord(letter: 'Д', word: 'друг', meaning: 'friend'),
    // Е
    ExampleWord(letter: 'Е', word: 'екран', meaning: 'screen'),
    ExampleWord(letter: 'Е', word: 'естафета', meaning: 'relay'),
    ExampleWord(letter: 'Е', word: 'елемент', meaning: 'element'),
    // Є
    ExampleWord(letter: 'Є', word: 'Європа', meaning: 'Europe'),
    ExampleWord(letter: 'Є', word: 'єдиний', meaning: 'only'),
    ExampleWord(letter: 'Є', word: 'єнот', meaning: 'raccoon'),
    // Ж
    ExampleWord(letter: 'Ж', word: 'жовтий', meaning: 'yellow'),
    ExampleWord(letter: 'Ж', word: 'жити', meaning: 'to live'),
    ExampleWord(letter: 'Ж', word: 'жінка', meaning: 'woman'),
    // З
    ExampleWord(letter: 'З', word: 'земля', meaning: 'earth'),
    ExampleWord(letter: 'З', word: 'зелений', meaning: 'green'),
    ExampleWord(letter: 'З', word: 'зима', meaning: 'winter'),
    // И
    ExampleWord(letter: 'И', word: "ім'я", meaning: 'name'),
    ExampleWord(letter: 'И', word: 'інший', meaning: 'other'),
    ExampleWord(letter: 'И', word: 'ирій', meaning: 'paradise'),
    // І
    ExampleWord(letter: 'І', word: 'історія', meaning: 'history'),
    ExampleWord(letter: 'І', word: 'іти', meaning: 'to go'),
    ExampleWord(letter: 'І', word: 'іграшка', meaning: 'toy'),
    // Ї
    ExampleWord(letter: 'Ї', word: 'їжак', meaning: 'hedgehog'),
    ExampleWord(letter: 'Ї', word: 'їсти', meaning: 'to eat'),
    ExampleWord(letter: 'Ї', word: 'їхати', meaning: 'to ride'),
    // Й
    ExampleWord(letter: 'Й', word: 'йогурт', meaning: 'yoghurt'),
    ExampleWord(letter: 'Й', word: 'його', meaning: 'his'),
    ExampleWord(letter: 'Й', word: 'йод', meaning: 'iodine'),
    // К
    ExampleWord(letter: 'К', word: 'книга', meaning: 'book'),
    ExampleWord(letter: 'К', word: 'кіт', meaning: 'cat'),
    ExampleWord(letter: 'К', word: 'квітка', meaning: 'flower'),
    // Л
    ExampleWord(letter: 'Л', word: 'любов', meaning: 'love'),
    ExampleWord(letter: 'Л', word: 'лист', meaning: 'letter/leaf'),
    ExampleWord(letter: 'Л', word: 'літо', meaning: 'summer'),
    // М
    ExampleWord(letter: 'М', word: 'місто', meaning: 'city'),
    ExampleWord(letter: 'М', word: 'молоко', meaning: 'milk'),
    ExampleWord(letter: 'М', word: 'море', meaning: 'sea'),
    // Н
    ExampleWord(letter: 'Н', word: 'ніч', meaning: 'night'),
    ExampleWord(letter: 'Н', word: 'новий', meaning: 'new'),
    ExampleWord(letter: 'Н', word: 'небо', meaning: 'sky'),
    // О
    ExampleWord(letter: 'О', word: 'острів', meaning: 'island'),
    ExampleWord(letter: 'О', word: 'очі', meaning: 'eyes'),
    ExampleWord(letter: 'О', word: 'осінь', meaning: 'autumn'),
    // П
    ExampleWord(letter: 'П', word: 'привіт', meaning: 'hello'),
    ExampleWord(letter: 'П', word: 'пісня', meaning: 'song'),
    ExampleWord(letter: 'П', word: 'птах', meaning: 'bird'),
    // Р
    ExampleWord(letter: 'Р', word: 'ранок', meaning: 'morning'),
    ExampleWord(letter: 'Р', word: 'рідний', meaning: 'native'),
    ExampleWord(letter: 'Р', word: 'ріка', meaning: 'river'),
    // С
    ExampleWord(letter: 'С', word: 'серце', meaning: 'heart'),
    ExampleWord(letter: 'С', word: 'сонце', meaning: 'sun'),
    ExampleWord(letter: 'С', word: 'сніг', meaning: 'snow'),
    // Т
    ExampleWord(letter: 'Т', word: 'тиждень', meaning: 'week'),
    ExampleWord(letter: 'Т', word: 'тихий', meaning: 'quiet'),
    ExampleWord(letter: 'Т', word: 'трава', meaning: 'grass'),
    // У
    ExampleWord(letter: 'У', word: 'учитель', meaning: 'teacher'),
    ExampleWord(letter: 'У', word: 'усмішка', meaning: 'smile'),
    ExampleWord(letter: 'У', word: 'успіх', meaning: 'success'),
    // Ф
    ExampleWord(letter: 'Ф', word: 'фарба', meaning: 'paint'),
    ExampleWord(letter: 'Ф', word: 'фото', meaning: 'photo'),
    ExampleWord(letter: 'Ф', word: 'фрукт', meaning: 'fruit'),
    // Х
    ExampleWord(letter: 'Х', word: 'хата', meaning: 'house'),
    ExampleWord(letter: 'Х', word: 'хлопець', meaning: 'boy'),
    ExampleWord(letter: 'Х', word: 'хмара', meaning: 'cloud'),
    // Ц
    ExampleWord(letter: 'Ц', word: 'цукерка', meaning: 'candy'),
    ExampleWord(letter: 'Ц', word: 'цікавий', meaning: 'interesting'),
    ExampleWord(letter: 'Ц', word: 'цвіт', meaning: 'bloom'),
    // Ч
    ExampleWord(letter: 'Ч', word: 'час', meaning: 'time'),
    ExampleWord(letter: 'Ч', word: 'червоний', meaning: 'red'),
    ExampleWord(letter: 'Ч', word: 'читати', meaning: 'to read'),
    // Ш
    ExampleWord(letter: 'Ш', word: 'школа', meaning: 'school'),
    ExampleWord(letter: 'Ш', word: 'шлях', meaning: 'path'),
    ExampleWord(letter: 'Ш', word: 'шукати', meaning: 'to search'),
    // Щ
    ExampleWord(letter: 'Щ', word: 'щастя', meaning: 'happiness'),
    ExampleWord(letter: 'Щ', word: 'щоденник', meaning: 'diary'),
    ExampleWord(letter: 'Щ', word: 'щирий', meaning: 'sincere'),
    // Ю
    ExampleWord(letter: 'Ю', word: 'юнак', meaning: 'young man'),
    ExampleWord(letter: 'Ю', word: 'юність', meaning: 'youth'),
    ExampleWord(letter: 'Ю', word: 'юрба', meaning: 'crowd'),
    // Я
    ExampleWord(letter: 'Я', word: 'яблуко', meaning: 'apple'),
    ExampleWord(letter: 'Я', word: 'язик', meaning: 'tongue'),
    ExampleWord(letter: 'Я', word: 'яскравий', meaning: 'bright'),
  ];
}
