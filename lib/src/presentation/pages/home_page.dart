import 'package:flutter/material.dart';

import 'package:clean_shop/src/presentation/pages/favorites_page.dart';
import 'package:clean_shop/src/presentation/pages/products_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    // Страницы создаются заново при переключении (не IndexedStack),
    // поэтому FavoritesPage каждый раз перечитывает локальные данные.
    final pages = const [ProductsPage(), FavoritesPage()];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.store), label: 'Товары'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Избранное'),
        ],
      ),
    );
  }
}
