import 'package:flutter/material.dart';
import '../services/api.dart';
import '../widgets/pokemon_card.dart';
import '../widgets/responsive_layout.dart';
import '../models/pokemon.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Pokemon> pokemons = [];
  List<Pokemon> filtered = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final data = await PokeApi.fetchPokemons();
    setState(() {
      pokemons = data;
      filtered = data;
    });
  }

  void search(String text) {
    setState(() {
      filtered = pokemons
          .where((p) => p.name.toLowerCase().contains(text.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pokédex")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                labelText: "Search Pokémon",
                border: OutlineInputBorder(),
              ),
              onChanged: search,
            ),
          ),
          Expanded(
            child: ResponsiveLayout(
              mobile: _buildGrid(2),
              tablet: _buildGrid(3),
              desktop: _buildGrid(5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(int count) {
    return GridView.count(
      crossAxisCount: count,
      children: [
        for (final p in filtered) PokemonCard(pokemon: p),
      ],
    );
  }
}

