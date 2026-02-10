import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/ukrainian_data.dart';
import '../widgets/syllable_grid.dart';

class SyllablesScreen extends StatelessWidget {
  const SyllablesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Склади / Syllables')),
      body: Column(
        children: [
          Expanded(
            child: SyllableGrid(
              title: 'Склади / Syllables',
              rowHeaders: UkrainianData.consonantHeaders,
              columnHeaders: UkrainianData.vowelHeaders,
              gridData: UkrainianData.consonantVowelGrid,
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              border: Border(
                top: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ї does not combine with consonants \u2014 it always carries its own /j/ onset.',
                  style: GoogleFonts.nunito(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Combinations with Ю and Я after a consonant indicate softening (\u043F\u0430\u043B\u0430\u0442\u0430\u043B\u0456\u0437\u0430\u0446\u0456\u044F) of that consonant.',
                  style: GoogleFonts.nunito(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
