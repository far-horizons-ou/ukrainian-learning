import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/models/letter.dart';
import '../data/ukrainian_data.dart';
import '../widgets/letter_card.dart';
import 'letter_detail_screen.dart';

class ConsonantsScreen extends StatelessWidget {
  const ConsonantsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Приголосні / Consonants'),
      ),
      body: CustomScrollView(
        slivers: [
          // Voiced consonants section
          _buildSectionHeader(theme, 'Дзвінкі / Voiced', const Color(0xFF2E7D32)),
          _buildLetterGrid(context, UkrainianData.voicedConsonants),

          // Voiceless consonants section
          _buildSectionHeader(theme, 'Глухі / Voiceless', const Color(0xFFC62828)),
          _buildLetterGrid(context, UkrainianData.voicelessConsonants),

          // Special signs section
          _buildSectionHeader(theme, 'Спеціальні / Special', const Color(0xFF6A1B9A)),
          _buildLetterGrid(context, UkrainianData.specialSigns),

          const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(ThemeData theme, String title, Color color) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 24,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: GoogleFonts.nunito(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverPadding _buildLetterGrid(
    BuildContext context,
    List<UkrainianLetter> letters,
  ) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.78,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final letter = letters[index];
            return LetterCard(
              letter: letter,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => LetterDetailScreen(letter: letter),
                  ),
                );
              },
            );
          },
          childCount: letters.length,
        ),
      ),
    );
  }
}
