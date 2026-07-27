import 'package:flutter/material.dart';

/// A single tile in the Phrases/Vocabulary home grids: emoji + title,
/// wrapping to at most two lines so longer category names still fit at
/// four columns wide.
class CategoryGridTile extends StatelessWidget {
  final String emoji;
  final String title;
  final VoidCallback onTap;

  const CategoryGridTile({super.key, required this.emoji, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 30)),
              const SizedBox(height: 6),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
