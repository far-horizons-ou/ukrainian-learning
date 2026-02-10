enum LetterCategory { vowel, voicedConsonant, voicelessConsonant, special }

class UkrainianLetter {
  final String letter;
  final String uppercase;
  final String lowercase;
  final String sound;
  final String likeEnglish;
  final String exampleWord;
  final String meaning;
  final LetterCategory category;

  const UkrainianLetter({
    required this.letter,
    required this.uppercase,
    required this.lowercase,
    required this.sound,
    required this.likeEnglish,
    required this.exampleWord,
    required this.meaning,
    required this.category,
  });
}
