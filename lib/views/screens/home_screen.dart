import 'package:flutter/material.dart';
import 'package:pokemon_list/data/pokemon_data.dart';
import 'package:pokemon_list/models/pokemon_model.dart';
import 'package:pokemon_list/views/widgets/pokemon_grid.dart';
import 'package:pokemon_list/views/widgets/pokemon_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.name});
  final String? name;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final String? getName;
  List<PokemonModel> _filteredPokemonList = [];
  bool _isGridView = false;

  @override
  void initState() {
    super.initState();
    getName = widget.name!.isEmpty ? "Trainer" : widget.name;
  }

  Future<List<PokemonModel>> getPokemonList() async {
    await Future.delayed(const Duration(seconds: 1));
    return pokemonList
        .map(
          (e) => PokemonModel(
            id: e["id"],
            name: e["name"],
            type: List<String>.from(e["type"]),
            image: e["image"],
            description: e["description"],
          ),
        )
        .toList();
  }

  void _filterPokemonList(String query) async {
    final allPokemon = await getPokemonList();
    setState(() {
      _filteredPokemonList = allPokemon
          .where(
            (pokemon) =>
                pokemon.name.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        title: Text(
          "Hello $getName, welcome..",
          style: const TextStyle(
            fontFamily: "Pokemon",
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isGridView = !_isGridView;
                });
              },
              child: Icon(_isGridView ? Icons.grid_view : Icons.list),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged: _filterPokemonList,
              decoration: InputDecoration(
                hintText: "Search Pokemon...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<PokemonModel>>(
              future: getPokemonList(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("No Pokemon found."));
                } else {
                  final pokemonData = _filteredPokemonList.isEmpty
                      ? snapshot.data!
                      : _filteredPokemonList;
                  return _isGridView
                      ? PokemonGrid(pokemonList: pokemonData)
                      : PokemonList(pokemonList: pokemonData);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
