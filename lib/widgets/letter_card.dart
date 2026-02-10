import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/models/letter.dart';

class LetterCard extends StatelessWidget {
  final UkrainianLetter letter;
  final VoidCallback? onTap;

  const LetterCard({super.key, required this.letter, this.onTap});

  Color _categoryColor(LetterCategory category) {
    switch (category) {
      case LetterCategory.vowel:
        return const Color(0xFF0057B8); // blue
      case LetterCategory.voicedConsonant:
        return const Color(0xFF2E7D32); // green
      case LetterCategory.voicelessConsonant:
        return const Color(0xFFC62828); // red
      case LetterCategory.special:
        return const Color(0xFF6A1B9A); // purple
    }
  }

  String _categoryLabel(LetterCategory category) {
    switch (category) {
      case LetterCategory.vowel:
        return 'Vowel';
      case LetterCategory.voicedConsonant:
        return 'Voiced';
      case LetterCategory.voicelessConsonant:
        return 'Voiceless';
      case LetterCategory.special:
        return 'Special';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final catColor = _categoryColor(letter.category);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Category indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: catColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _categoryLabel(letter.category),
                  style: GoogleFonts.nunito(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: catColor,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              // Large letter display
              Hero(
                tag: 'letter_${letter.uppercase}',
                child: Material(
                  color: Colors.transparent,
                  child: Text(
                    '${letter.uppercase} ${letter.lowercase}',
                    style: GoogleFonts.nunito(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: catColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              // IPA sound
              if (letter.sound.isNotEmpty)
                Text(
                  letter.sound,
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
              const SizedBox(height: 2),
              // Like English
              Text(
                letter.likeEnglish,
                style: GoogleFonts.nunito(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              // Example word
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    Text(
                      letter.exampleWord,
                      style: GoogleFonts.nunito(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      letter.meaning,
                      style: GoogleFonts.nunito(
                        fontSize: 11,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
