import 'package:flutter/material.dart';

import '../screens/search_screen.dart';

/// Search icon for AppBar actions, opening [SearchScreen].
class SearchAction extends StatelessWidget {
  const SearchAction({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.search),
      tooltip: 'Search',
      onPressed: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SearchScreen()));
      },
    );
  }
}
