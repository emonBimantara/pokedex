import 'package:flutter/material.dart';
import 'package:pokedex/Model/pokemon_list_model.dart';
import 'package:pokedex/Model/pokemon_detail_model.dart';
import 'package:pokedex/Service/poke_service.dart';
import 'package:pokedex/Widgets/info_box.dart';
import 'package:pokedex/Widgets/stat_row.dart';

class DetailPage extends StatefulWidget {
  final PokemonListModel pokemon;

  const DetailPage({super.key, required this.pokemon});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final PokeService service = PokeService();
  late Future<PokemonDetailModel> detail;

  @override
  void initState() {
    super.initState();
    detail = service.getPokemonDetailByUrl(widget.pokemon.url);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F9FA),

      body: SafeArea(
        child: FutureBuilder<PokemonDetailModel>(
          future: detail,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFB51A25),
                ),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Text("Failed to load Pokémon"),
              );
            }

            final data = snapshot.data!;

            return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Row(
                      children: [
                        BackButton(),
                        SizedBox(width: 10),
                        Text(
                          "PokéDex",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFFB51A25),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 20),

                        Image.network(
                          data.image,
                          height: 200,
                          fit: BoxFit.contain,
                        ),

                        SizedBox(height: 15),

                        Text(
                          data.name.toUpperCase(),
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "#${data.id.toString().padLeft(3, '0')}",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade500,
                          ),
                        ),

                        SizedBox(height: 20),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Wrap(
                            spacing: 10,
                            children: data.types
                                .map(
                                  (type) => Chip(
                                    label: Text(
                                      type.toUpperCase(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFFB51A25),
                                      ),
                                    ),
                                    backgroundColor: Colors.red.shade50,
                                    side: BorderSide.none,
                                  ),
                                )
                                .toList(),
                          ),
                        ),

                        SizedBox(height: 30),

                        Row(
                          children: [
                            Expanded(
                              child: InfoBox(
                                title: "Weight",
                                value: "${data.weight / 10} kg",
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: InfoBox(
                                title: "Height",
                                value: "${data.height / 10} m",
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 30),

                        Text(
                          "Abilities",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),

                        SizedBox(height: 10),

                        Wrap(
                          spacing: 8,
                          children: data.abilities
                              .map(
                                (a) => Chip(
                                  label: Text(a),
                                  backgroundColor: Colors.grey.shade200,
                                  side: BorderSide.none,
                                ),
                              )
                              .toList(),
                        ),

                        SizedBox(height: 30),

                        Text(
                          "Base Stats",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),

                        SizedBox(height: 15),

                        StatRow(label: "HP", value: data.hp),
                        StatRow(label: "Attack", value: data.attack),
                        StatRow(label: "Defense", value: data.defense),
                        StatRow(label: "Speed", value: data.speed),

                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}