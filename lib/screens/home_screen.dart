import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'consonants_screen.dart';
import 'reverse_syllables_screen.dart';
import 'syllables_screen.dart';
import 'vowels_screen.dart';
import 'words_screen.dart';

class _CategoryItem {
  final String ukrainianName;
  final String englishName;
  final IconData icon;
  final String previewLetter;

  const _CategoryItem({
    required this.ukrainianName,
    required this.englishName,
    required this.icon,
    required this.previewLetter,
  });
}

const _categories = [
  _CategoryItem(
    ukrainianName: 'Голосні',
    englishName: 'Vowels',
    icon: Icons.record_voice_over,
    previewLetter: 'А',
  ),
  _CategoryItem(
    ukrainianName: 'Приголосні',
    englishName: 'Consonants',
    icon: Icons.abc,
    previewLetter: 'Б',
  ),
  _CategoryItem(
    ukrainianName: 'Склади',
    englishName: 'Syllables',
    icon: Icons.grid_view,
    previewLetter: 'Ба',
  ),
  _CategoryItem(
    ukrainianName: 'Зворотні склади',
    englishName: 'Reverse Syllables',
    icon: Icons.swap_horiz,
    previewLetter: 'Аб',
  ),
  _CategoryItem(
    ukrainianName: 'Слова',
    englishName: 'Words',
    icon: Icons.menu_book,
    previewLetter: 'Книга',
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _onCategoryTap(BuildContext context, _CategoryItem category) {
    final Widget screen;
    switch (category.ukrainianName) {
      case 'Голосні':
        screen = const VowelsScreen();
      case 'Приголосні':
        screen = const ConsonantsScreen();
      case 'Склади':
        screen = const SyllablesScreen();
      case 'Зворотні склади':
        screen = const ReverseSyllablesScreen();
      case 'Слова':
        screen = const WordsScreen();
      default:
        return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(theme, isDark)),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => _buildCategoryCard(
                    context,
                    _categories[index],
                    theme,
                    isDark,
                  ),
                  childCount: _categories.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withValues(alpha: 0.8),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'UA',
                  style: GoogleFonts.nunito(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFFFFD700),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Вивчай Українську',
                      style: GoogleFonts.nunito(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Learn Ukrainian',
                      style: GoogleFonts.nunito(
                        fontSize: 14,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.auto_stories,
                  color: const Color(0xFFFFD700),
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Start with vowels and consonants, then build syllables and words!',
                    style: GoogleFonts.nunito(
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context,
    _CategoryItem category,
    ThemeData theme,
    bool isDark,
  ) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _onCategoryTap(context, category),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(
                  category.previewLetter,
                  style: GoogleFonts.nunito(
                    fontSize: category.previewLetter.length > 2 ? 20 : 30,
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Icon(
                category.icon,
                size: 20,
                color: const Color(0xFFFFD700),
              ),
              const SizedBox(height: 6),
              Text(
                category.ukrainianName,
                style: GoogleFonts.nunito(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                category.englishName,
                style: GoogleFonts.nunito(
                  fontSize: 12,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
