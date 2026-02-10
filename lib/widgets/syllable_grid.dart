import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SyllableGrid extends StatefulWidget {
  final List<String> rowHeaders;
  final List<String> columnHeaders;
  final List<List<String>> gridData;
  final String title;

  const SyllableGrid({
    super.key,
    required this.rowHeaders,
    required this.columnHeaders,
    required this.gridData,
    required this.title,
  });

  @override
  State<SyllableGrid> createState() => _SyllableGridState();
}

class _SyllableGridState extends State<SyllableGrid> {
  final ScrollController _verticalController = ScrollController();
  final ScrollController _horizontalController = ScrollController();
  final ScrollController _rowHeaderVerticalController = ScrollController();
  final ScrollController _columnHeaderHorizontalController = ScrollController();

  static const double _cellWidth = 52.0;
  static const double _cellHeight = 48.0;
  static const double _headerWidth = 44.0;
  static const double _headerHeight = 44.0;

  String? _highlightedCell;

  @override
  void initState() {
    super.initState();
    _verticalController.addListener(_syncVerticalScroll);
    _horizontalController.addListener(_syncHorizontalScroll);
  }

  void _syncVerticalScroll() {
    if (_rowHeaderVerticalController.hasClients) {
      _rowHeaderVerticalController.jumpTo(_verticalController.offset);
    }
  }

  void _syncHorizontalScroll() {
    if (_columnHeaderHorizontalController.hasClients) {
      _columnHeaderHorizontalController.jumpTo(_horizontalController.offset);
    }
  }

  @override
  void dispose() {
    _verticalController.removeListener(_syncVerticalScroll);
    _horizontalController.removeListener(_syncHorizontalScroll);
    _verticalController.dispose();
    _horizontalController.dispose();
    _rowHeaderVerticalController.dispose();
    _columnHeaderHorizontalController.dispose();
    super.dispose();
  }

  void _onCellTap(String syllable, int row, int col) {
    if (syllable == '—') return;

    setState(() {
      _highlightedCell = '$row-$col';
    });

    final rowHeader = widget.rowHeaders[row];
    final colHeader = widget.columnHeaders[col];

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$rowHeader + $colHeader = $syllable',
          style: GoogleFonts.nunito(fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _highlightedCell = null;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top row: corner + column headers
        Row(
          children: [
            // Corner cell (empty)
            Container(
              width: _headerWidth,
              height: _headerHeight,
              decoration: BoxDecoration(
                color: primaryColor,
                border: Border.all(color: primaryColor),
              ),
            ),
            // Column headers (horizontally scrollable)
            Expanded(
              child: SizedBox(
                height: _headerHeight,
                child: ListView.builder(
                  controller: _columnHeaderHorizontalController,
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.columnHeaders.length,
                  itemBuilder: (context, index) => Container(
                    width: _cellWidth,
                    height: _headerHeight,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      border: Border(
                        right: BorderSide(
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                        bottom: BorderSide(
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      widget.columnHeaders[index],
                      style: GoogleFonts.nunito(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        // Body: row headers + grid cells
        Expanded(
          child: Row(
            children: [
              // Row headers (vertically scrollable)
              SizedBox(
                width: _headerWidth,
                child: ListView.builder(
                  controller: _rowHeaderVerticalController,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.rowHeaders.length,
                  itemBuilder: (context, index) => Container(
                    width: _headerWidth,
                    height: _cellHeight,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                        right: BorderSide(
                          color: Colors.white.withValues(alpha: 0.3),
                        ),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      widget.rowHeaders[index],
                      style: GoogleFonts.nunito(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              // Grid body (scrollable both directions)
              Expanded(
                child: SingleChildScrollView(
                  controller: _horizontalController,
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: widget.columnHeaders.length * _cellWidth,
                    child: ListView.builder(
                      controller: _verticalController,
                      itemCount: widget.rowHeaders.length,
                      itemBuilder: (context, rowIndex) => SizedBox(
                        height: _cellHeight,
                        child: Row(
                          children: List.generate(
                            widget.columnHeaders.length,
                            (colIndex) => _buildCell(
                              rowIndex,
                              colIndex,
                              theme,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCell(int row, int col, ThemeData theme) {
    final syllable = widget.gridData[row][col];
    final isDash = syllable == '—';
    final isHighlighted = _highlightedCell == '$row-$col';

    return GestureDetector(
      onTap: () => _onCellTap(syllable, row, col),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: _cellWidth,
        height: _cellHeight,
        decoration: BoxDecoration(
          color: isHighlighted
              ? theme.colorScheme.secondary.withValues(alpha: 0.4)
              : isDash
                  ? theme.colorScheme.onSurface.withValues(alpha: 0.05)
                  : theme.colorScheme.surface,
          border: Border.all(
            color: isHighlighted
                ? theme.colorScheme.secondary
                : theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          syllable,
          style: GoogleFonts.nunito(
            fontSize: isDash ? 14 : 16,
            fontWeight: isDash ? FontWeight.normal : FontWeight.w600,
            color: isDash
                ? theme.colorScheme.onSurface.withValues(alpha: 0.3)
                : theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
