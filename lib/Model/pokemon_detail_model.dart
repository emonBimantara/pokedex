class PokemonDetailModel {
  final int id;
  final String name;
  final String image;

  final List<String> types;
  final List<String> abilities;

  final int height;
  final int weight;

  final int hp;
  final int attack;
  final int defense;
  final int speed;

  PokemonDetailModel({
    required this.id,
    required this.name,
    required this.image,
    required this.types,
    required this.abilities,
    required this.height,
    required this.weight,
    required this.hp,
    required this.attack,
    required this.defense,
    required this.speed,
  });

  factory PokemonDetailModel.fromJson(Map<String, dynamic> json) {
    return PokemonDetailModel(
      id: json['id'],
      name: json['name'],

      image: json['sprites']['other']['official-artwork']['front_default'],

      types: (json['types'] as List)
          .map((e) => e['type']['name'].toString())
          .toList(),

      abilities: (json['abilities'] as List)
          .map((e) => e['ability']['name'].toString())
          .toList(),

      height: json['height'],
      weight: json['weight'],

      hp: json['stats'][0]['base_stat'],
      attack: json['stats'][1]['base_stat'],
      defense: json['stats'][2]['base_stat'],
      speed: json['stats'][5]['base_stat'],
    );
  }
}
