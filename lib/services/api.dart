import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/pokemon.dart';

class PokeApi {
  static const String baseUrl = "https://pokeapi.co/api/v2/pokemon";

  /// 获取前 151 个宝可梦
  static Future<List<Pokemon>> fetchPokemons() async {
    final List<Pokemon> result = [];

    for (int i = 1; i <= 151; i++) {
      final response = await http.get(Uri.parse("$baseUrl/$i"));

      if (response.statusCode == 200) {
        result.add(Pokemon.fromJson(json.decode(response.body)));
      }
    }

    return result;
  }

  /// 获取单个宝可梦
  static Future<Pokemon> fetchPokemon(int id) async {
    final response = await http.get(Uri.parse("$baseUrl/$id"));

    if (response.statusCode == 200) {
      return Pokemon.fromJson(json.decode(response.body));
    }
    throw Exception("Failed to load pokemon");
  }
}
