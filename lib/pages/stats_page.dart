import 'package:flutter/material.dart';
import '../services/api.dart';


class StatsPage extends StatefulWidget {
  const StatsPage({super.key});

  @override
  State<StatsPage> createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage> {
  Map<String, int> typeCount = {};

  @override
  void initState() {
    super.initState();
    loadStats();
  }

  Future<void> loadStats() async {
    final list = await PokeApi.fetchPokemons();
    final count = <String, int>{};

    for (final p in list) {
      for (final t in p.types) {
        count[t] = (count[t] ?? 0) + 1;
      }
    }

    setState(() => typeCount = count);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Type Statistics")),
      body: typeCount.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  for (final entry in typeCount.entries)
                    Row(
                      children: [
                        SizedBox(width: 80, child: Text(entry.key)),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            height: 20,
                            color: Colors.blue,
                            width: entry.value * 5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text("${entry.value}")
                      ],
                    )
                ],
              ),
            ),
    );
  }
}
