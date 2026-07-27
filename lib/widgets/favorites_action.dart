import 'package:flutter/material.dart';

import '../screens/favorites_screen.dart';

/// Star icon for AppBar actions, opening [FavoritesScreen].
class FavoritesAction extends StatelessWidget {
  const FavoritesAction({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.star_outline_rounded),
      tooltip: 'Favorites',
      onPressed: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const FavoritesScreen()));
      },
    );
  }
}
