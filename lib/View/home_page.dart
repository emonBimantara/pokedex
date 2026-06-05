import 'package:flutter/material.dart';
import 'package:pokedex/View/detail_page.dart';
import 'package:pokedex/Widgets/custom_search_bar.dart';
import 'package:pokedex/Widgets/poke_card.dart';
import 'package:pokedex/Controller/home_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController controller = HomeController();

  final TextEditingController searchController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    initData();
    scrollController.addListener(_onScroll);
  }

  Future<void> initData() async {
    await controller.fetchInitial();
    setState(() {});
  }

  Future<void> fetchMore() async {
    await controller.fetchMore();
    setState(() {});
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent) {
      fetchMore();
    }
  }

  void onSearch(String query) {
    setState(() {
      controller.search(query);
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Color(0xFFF8F9FA),

        body: Padding(
          padding: const EdgeInsets.only(top: 20, left: 15, right: 15),
          child: Column(
            children: [
              SizedBox(height: 30),
              Align(
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset('assets/icons/logo.png', height: 30),
                    SizedBox(width: 12),
                    Text(
                      "PokéDex",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFB51A25),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              CustomSearchBar(
                hintText: 'Search Pokemon',
                controller: searchController,
                onChanged: onSearch,
              ),

              Expanded(
                child: controller.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFB51A25),
                        ),
                      )
                    : ListView.builder(
                        controller: scrollController,
                        physics: const BouncingScrollPhysics(),
                        itemCount:
                            controller.filtered.length +
                            (controller.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == controller.filtered.length) {
                            return Padding(
                              padding: EdgeInsets.all(10),
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: Color(0xFFB51A25),
                                ),
                              ),
                            );
                          }

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: PokeCard(
                              pokemon: controller.filtered[index],
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DetailPage(
                                      pokemon: controller.filtered[index],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
