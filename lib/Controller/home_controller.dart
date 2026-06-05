import 'package:pokedex/Model/pokemon_list_model.dart';
import 'package:pokedex/Service/poke_service.dart';

class HomeController {
  final PokeService _service = PokeService();

  List<PokemonListModel> all = [];
  List<PokemonListModel> filtered = [];

  int offset = 0;
  final int limit = 10;

  bool isLoading = false;
  bool isLoadingMore = false;

  Future<void> fetchInitial() async {
    isLoading = true;

    final data = await _service.getPokemonList(offset: offset, limit: limit);

    all = data;
    filtered = data;

    offset += limit;
    isLoading = false;
  }

  Future<void> fetchMore() async {
    if (isLoadingMore) return;

    isLoadingMore = true;

    final newData = await _service.getPokemonList(offset: offset, limit: limit);

    all.addAll(newData);
    filtered = all;

    offset += limit;
    isLoadingMore = false;
  }

  void search(String query) {
    if (query.isEmpty) {
      filtered = all;
      return;
    }

    filtered = all
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
