import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/pokemon_detail_page.dart';
import 'pages/favorites_page.dart';
import 'pages/stats_page.dart';

void main() {
  runApp(const PokedexApp());
}

class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokédex',
      routes: {
        '/': (context) => const HomePage(),
        '/favorites': (context) => const FavoritesPage(),
        '/stats': (context) => const StatsPage(),
      },
      onGenerateRoute: (settings) {
        final uri = Uri.parse(settings.name!);

        if (uri.pathSegments.length == 2 &&
            uri.pathSegments.first == 'pokemon') {
          final id = int.parse(uri.pathSegments[1]);
          return MaterialPageRoute(
            builder: (context) => PokemonDetailPage(id: id),
          );
        }

        return null;
      },
    );
  }
}

