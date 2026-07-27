import 'package:flutter/material.dart';

/// A grid of category tiles whose column count adapts to the available
/// width: at least [minColumns] (comfortable on a phone) and at most
/// [maxColumns] (so a wide desktop window doesn't stretch tiles huge).
class ResponsiveCategoryGrid extends StatelessWidget {
  final int itemCount;
  final Widget Function(BuildContext context, int index) itemBuilder;

  const ResponsiveCategoryGrid({super.key, required this.itemCount, required this.itemBuilder});

  static const double _idealTileWidth = 130;
  static const int minColumns = 4;
  static const int maxColumns = 8;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final rawColumns = (constraints.maxWidth / _idealTileWidth).floor();
        final columns = rawColumns.clamp(minColumns, maxColumns);
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            // Taller than before (was 0.85) to give the larger emoji room
            // above the two-line title without clipping.
            childAspectRatio: 0.68,
          ),
          itemCount: itemCount,
          itemBuilder: itemBuilder,
        );
      },
    );
  }
}
