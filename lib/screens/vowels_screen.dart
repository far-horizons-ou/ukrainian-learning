import 'package:flutter/material.dart';

import '../data/ukrainian_data.dart';
import '../widgets/letter_card.dart';
import 'letter_detail_screen.dart';

class VowelsScreen extends StatelessWidget {
  const VowelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vowels = UkrainianData.vowels;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Голосні / Vowels'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 0.78,
        ),
        itemCount: vowels.length,
        itemBuilder: (context, index) {
          final letter = vowels[index];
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
      ),
    );
  }
}
