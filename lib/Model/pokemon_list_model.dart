class PokemonListModel {
  final String name;
  final String url;
  final String imageUrl;

  PokemonListModel({
    required this.name,
    required this.url,
    required this.imageUrl,
  });

  factory PokemonListModel.fromJson(Map<String, dynamic> json) {
    final url = json['url'];
    final segments = url.split('/');
    final id = segments[segments.length - 2];

    return PokemonListModel(
      name: json['name'],
      url: url,
      imageUrl:
          'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png',
    );
  }
}
