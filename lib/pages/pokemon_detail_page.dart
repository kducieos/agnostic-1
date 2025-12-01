import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/pokemon.dart';
import '../services/api.dart';

class PokemonDetailPage extends StatefulWidget {
  final int id;
  const PokemonDetailPage({super.key, required this.id});

  @override
  State<PokemonDetailPage> createState() => _PokemonDetailPageState();
}

class _PokemonDetailPageState extends State<PokemonDetailPage> {
  Pokemon? pokemon;
  bool isFavorite = false;
  final TextEditingController notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
    loadLocalData();
  }

  Future<void> loadData() async {
    final p = await PokeApi.fetchPokemon(widget.id);
    setState(() => pokemon = p);
  }

  Future<void> loadLocalData() async {
    final prefs = await SharedPreferences.getInstance();

    isFavorite = prefs.getBool("fav_${widget.id}") ?? false;
    notesController.text = prefs.getString("note_${widget.id}") ?? "";
    setState(() {});
  }

  Future<void> saveLocalData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool("fav_${widget.id}", isFavorite);
    await prefs.setString("note_${widget.id}", notesController.text);
  }

  @override
  Widget build(BuildContext context) {
    if (pokemon == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Loading...")),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(pokemon!.name.toUpperCase()),
        actions: [
          IconButton(
            icon: Icon(isFavorite ? Icons.star : Icons.star_border),
            onPressed: () {
              setState(() => isFavorite = !isFavorite);
              saveLocalData();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Image.network(
              pokemon!.imageUrl,
              height: 150,
            ),
            const SizedBox(height: 16),
            Text("ID: ${pokemon!.id}", style: const TextStyle(fontSize: 18)),
            Text("Height: ${pokemon!.height} "),
            Text("Weight: ${pokemon!.weight} "),

            const SizedBox(height: 20),
            const Text("Notes:", style: TextStyle(fontSize: 20)),

            TextField(
              controller: notesController,
              maxLines: 4,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Write something…",
              ),
              onChanged: (_) => saveLocalData(),
            ),
          ],
        ),
      ),
    );
  }
}
