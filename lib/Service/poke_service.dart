import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pokedex/Model/pokemon_list_model.dart';
import 'package:pokedex/Model/pokemon_detail_model.dart';

class PokeService {
  final String baseUrl = "https://pokeapi.co/api/v2/pokemon";

  Future<List<PokemonListModel>> getPokemonList({
    int offset = 0,
    int limit = 10,
  }) async {
    try {
      final resp = await http.get(
        Uri.parse('$baseUrl?offset=$offset&limit=$limit'),
      );

      if (resp.statusCode != 200) {
        throw Exception("Failed to load pokemon list");
      }

      final data = jsonDecode(resp.body);
      final List results = data['results'];

      return results.map((item) => PokemonListModel.fromJson(item)).toList();
    } catch (e) {
      throw Exception("Error getPokemonList: $e");
    }
  }

  Future<PokemonDetailModel> getPokemonDetail(PokemonListModel pokemon) async {
    try {
      final resp = await http.get(Uri.parse(pokemon.url));

      if (resp.statusCode != 200) {
        throw Exception("Failed to load pokemon detail");
      }

      final data = jsonDecode(resp.body);

      return PokemonDetailModel.fromJson(data);
    } catch (e) {
      throw Exception("Error getPokemonDetail: $e");
    }
  }

  Future<PokemonDetailModel> getPokemonDetailByUrl(String url) async {
    try {
      final resp = await http.get(Uri.parse(url));

      if (resp.statusCode != 200) {
        throw Exception("Failed to load pokemon detail");
      }

      final data = jsonDecode(resp.body);

      return PokemonDetailModel.fromJson(data);
    } catch (e) {
      throw Exception("Error getPokemonDetailByUrl: $e");
    }
  }

  Future<List<PokemonDetailModel>> getPokemon({
    int offset = 0,
    int limit = 10,
  }) async {
    try {
      final list = await getPokemonList(offset: offset, limit: limit);

      final detailList = await Future.wait(
        list.map((p) => getPokemonDetail(p)),
      );

      return detailList;
    } catch (e) {
      throw Exception("Error getPokemon: $e");
    }
  }
}
