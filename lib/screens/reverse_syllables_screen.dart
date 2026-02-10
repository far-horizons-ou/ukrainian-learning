import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/ukrainian_data.dart';
import '../widgets/syllable_grid.dart';

class ReverseSyllablesScreen extends StatelessWidget {
  const ReverseSyllablesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Зворотні склади / Reverse Syllables')),
      body: Column(
        children: [
          Expanded(
            child: SyllableGrid(
              title: 'Зворотні склади / Reverse Syllables',
              rowHeaders: UkrainianData.reverseVowelHeaders,
              columnHeaders: UkrainianData.reverseConsonantHeaders,
              gridData: UkrainianData.vowelConsonantGrid,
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
            child: Text(
              'Reverse syllables (vowel + consonant) practise closing a syllable with a consonant sound.',
              style: GoogleFonts.nunito(
                fontSize: 12,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
