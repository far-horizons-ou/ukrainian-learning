import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/models/example_word.dart';
import '../data/ukrainian_data.dart';

class WordsScreen extends StatefulWidget {
  const WordsScreen({super.key});

  @override
  State<WordsScreen> createState() => _WordsScreenState();
}

class _WordsScreenState extends State<WordsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  /// Group words by their letter, preserving the order from the data.
  Map<String, List<ExampleWord>> _groupedWords() {
    final allWords = UkrainianData.exampleWords;
    final filtered = _searchQuery.isEmpty
        ? allWords
        : allWords.where((w) {
            final query = _searchQuery.toLowerCase();
            return w.word.toLowerCase().contains(query) ||
                w.meaning.toLowerCase().contains(query);
          }).toList();

    final grouped = <String, List<ExampleWord>>{};
    for (final word in filtered) {
      grouped.putIfAbsent(word.letter, () => []).add(word);
    }
    return grouped;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final grouped = _groupedWords();
    final letters = grouped.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Слова / Words'),
        actions: [
          Icon(Icons.search, color: theme.appBarTheme.foregroundColor),
          const SizedBox(width: 12),
        ],
      ),
      body: Column(
        children: [
          // Search field
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search words / Пошук слів...',
                hintStyle: GoogleFonts.nunito(fontSize: 14),
                prefixIcon: const Icon(Icons.search, size: 20),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 20),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
          ),
          // Word list
          Expanded(
            child: letters.isEmpty
                ? Center(
                    child: Text(
                      'No words found',
                      style: GoogleFonts.nunito(
                        fontSize: 16,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 24),
                    itemCount: _itemCount(grouped, letters),
                    itemBuilder: (context, index) =>
                        _buildItem(context, index, grouped, letters, theme),
                  ),
          ),
        ],
      ),
    );
  }

  /// Total items = one header per letter group + all words in each group.
  int _itemCount(
      Map<String, List<ExampleWord>> grouped, List<String> letters) {
    int count = 0;
    for (final letter in letters) {
      count += 1 + grouped[letter]!.length; // header + words
    }
    return count;
  }

  /// Determine whether the index corresponds to a header or a word.
  Widget _buildItem(
    BuildContext context,
    int index,
    Map<String, List<ExampleWord>> grouped,
    List<String> letters,
    ThemeData theme,
  ) {
    int cursor = 0;
    for (final letter in letters) {
      final words = grouped[letter]!;
      if (index == cursor) {
        return _buildHeader(letter, theme);
      }
      cursor++;
      if (index < cursor + words.length) {
        return _buildWordTile(words[index - cursor], theme);
      }
      cursor += words.length;
    }
    return const SizedBox.shrink();
  }

  Widget _buildHeader(String letter, ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
      color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
      child: Text(
        letter,
        style: GoogleFonts.nunito(
          fontSize: 22,
          fontWeight: FontWeight.w900,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildWordTile(ExampleWord word, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              word.word,
              style: GoogleFonts.nunito(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              word.meaning,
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
