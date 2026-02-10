import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/models/letter.dart';
import '../data/models/example_word.dart';
import '../data/ukrainian_data.dart';

class LetterDetailScreen extends StatefulWidget {
  final UkrainianLetter letter;

  const LetterDetailScreen({super.key, required this.letter});

  @override
  State<LetterDetailScreen> createState() => _LetterDetailScreenState();
}

class _LetterDetailScreenState extends State<LetterDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _categoryColor(LetterCategory category) {
    switch (category) {
      case LetterCategory.vowel:
        return const Color(0xFF0057B8);
      case LetterCategory.voicedConsonant:
        return const Color(0xFF2E7D32);
      case LetterCategory.voicelessConsonant:
        return const Color(0xFFC62828);
      case LetterCategory.special:
        return const Color(0xFF6A1B9A);
    }
  }

  String _categoryLabel(LetterCategory category) {
    switch (category) {
      case LetterCategory.vowel:
        return 'Голосна / Vowel';
      case LetterCategory.voicedConsonant:
        return 'Дзвінка приголосна / Voiced Consonant';
      case LetterCategory.voicelessConsonant:
        return 'Глуха приголосна / Voiceless Consonant';
      case LetterCategory.special:
        return 'Спеціальний знак / Special Sign';
    }
  }

  List<ExampleWord> _getExampleWords() {
    return UkrainianData.exampleWords
        .where((w) => w.letter == widget.letter.uppercase)
        .toList();
  }

  List<String> _getSyllables() {
    final upper = widget.letter.uppercase;
    final syllables = <String>[];

    // Check if this letter is a consonant in the syllable grid
    final consonantIndex = UkrainianData.consonantHeaders.indexOf(upper);
    if (consonantIndex != -1) {
      final row = UkrainianData.consonantVowelGrid[consonantIndex];
      for (final s in row) {
        if (s != '—') syllables.add(s);
      }
    }

    // Check if this letter is a vowel in the syllable grid
    final vowelIndex = UkrainianData.vowelHeaders.indexOf(upper);
    if (vowelIndex != -1) {
      for (final row in UkrainianData.consonantVowelGrid) {
        if (row[vowelIndex] != '—') syllables.add(row[vowelIndex]);
      }
    }

    // Check reverse syllable grid
    final reverseVowelIndex =
        UkrainianData.reverseVowelHeaders.indexOf(upper);
    if (reverseVowelIndex != -1) {
      final row = UkrainianData.vowelConsonantGrid[reverseVowelIndex];
      syllables.addAll(row);
    }

    final reverseConsonantIndex =
        UkrainianData.reverseConsonantHeaders.indexOf(upper);
    if (reverseConsonantIndex != -1) {
      for (final row in UkrainianData.vowelConsonantGrid) {
        syllables.add(row[reverseConsonantIndex]);
      }
    }

    return syllables;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final letter = widget.letter;
    final catColor = _categoryColor(letter.category);
    final exampleWords = _getExampleWords();
    final syllables = _getSyllables();

    return Scaffold(
      appBar: AppBar(
        title: Text('${letter.uppercase} ${letter.lowercase}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Large animated letter display
            Center(
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Hero(
                  tag: 'letter_${letter.uppercase}',
                  child: Material(
                    color: Colors.transparent,
                    child: Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            catColor.withValues(alpha: 0.15),
                            catColor.withValues(alpha: 0.05),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(
                          color: catColor.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '${letter.uppercase} ${letter.lowercase}',
                        style: GoogleFonts.nunito(
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          color: catColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Category chip
            Center(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: catColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _categoryLabel(letter.category),
                  style: GoogleFonts.nunito(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: catColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Pronunciation section
            _buildSectionCard(
              theme: theme,
              title: 'Вимова / Pronunciation',
              icon: Icons.record_voice_over,
              child: Column(
                children: [
                  if (letter.sound.isNotEmpty)
                    _buildInfoRow(
                      theme,
                      'IPA',
                      letter.sound,
                      Icons.music_note,
                    ),
                  _buildInfoRow(
                    theme,
                    'Like English',
                    letter.likeEnglish,
                    Icons.translate,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Example words section
            if (exampleWords.isNotEmpty) ...[
              _buildSectionCard(
                theme: theme,
                title: 'Приклади / Examples',
                icon: Icons.menu_book,
                child: Column(
                  children: [
                    // The word from the letter model itself
                    _buildWordTile(
                      theme,
                      letter.exampleWord,
                      letter.meaning,
                      catColor,
                    ),
                    ...exampleWords
                        .where((w) => w.word != letter.exampleWord)
                        .map(
                          (w) =>
                              _buildWordTile(theme, w.word, w.meaning, catColor),
                        ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
            // Syllables section
            if (syllables.isNotEmpty)
              _buildSectionCard(
                theme: theme,
                title: 'Склади / Syllables',
                icon: Icons.grid_view,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: syllables.map((s) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: catColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: catColor.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Text(
                        s,
                        style: GoogleFonts.nunito(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: catColor,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required ThemeData theme,
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: GoogleFonts.nunito(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    ThemeData theme,
    String label,
    String value,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
          ),
          const SizedBox(width: 8),
          Text(
            '$label: ',
            style: GoogleFonts.nunito(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.nunito(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWordTile(
    ThemeData theme,
    String word,
    String meaning,
    Color catColor,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: catColor.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Text(
              word,
              style: GoogleFonts.nunito(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              '— $meaning',
              style: GoogleFonts.nunito(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
