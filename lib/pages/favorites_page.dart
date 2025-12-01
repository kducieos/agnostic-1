import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../services/api.dart';
import '../models/pokemon.dart';
import '../widgets/pokemon_card.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<Pokemon> favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<Pokemon> temp = [];

    for (int i = 1; i <= 50; i++) {
      if (prefs.getBool("fav_$i") == true) {
        temp.add(await PokeApi.fetchPokemon(i));
      }
    }

    setState(() => favorites = temp);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : GridView.count(
              crossAxisCount: 3,
              children: [
                for (final p in favorites) PokemonCard(pokemon: p),
              ],
            ),
    );
  }
}

