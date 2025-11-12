import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:pokemon_list/data/pokemon_data.dart';
import 'package:pokemon_list/models/pokemon_model.dart';
import 'package:pokemon_list/views/screens/detail_screen.dart';

class GachaPokemonScreen extends StatefulWidget {
  const GachaPokemonScreen({super.key});

  @override
  State<GachaPokemonScreen> createState() => _GachaPokemonScreenState();
}

class _GachaPokemonScreenState extends State<GachaPokemonScreen> {
  late List<PokemonModel> _pokemonList;
  PokemonModel? _selectedPokemon;
  bool _isSpinning = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pokemonList = pokemonList
        .map(
          (p) => PokemonModel(
            id: p['id'],
            name: p['name'],
            image: p['image'],
            type: List<String>.from(p['type']),
            description: p['description'],
          ),
        )
        .toList();
  }

  void _spinGacha() {
    if (_isSpinning) return;

    setState(() => _isSpinning = true);

    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _selectedPokemon = _pokemonList[Random().nextInt(_pokemonList.length)];
      });
    });

    Future.delayed(const Duration(seconds: 3), () {
      _timer?.cancel();
      setState(() {
        _isSpinning = false;
        _selectedPokemon = _pokemonList[Random().nextInt(_pokemonList.length)];
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _goToDetail(PokemonModel pokemon) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          name: pokemon.name,
          type: pokemon.type.join(", "),
          image: pokemon.image,
          description: pokemon.description,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Gacha Pokemon",
          style: TextStyle(fontFamily: "Pokemon", fontWeight: FontWeight.bold),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isLandscape = constraints.maxWidth > constraints.maxHeight;
          final imageSize = isLandscape
              ? constraints.maxHeight * 0.5
              : constraints.maxWidth * 0.6;

          final pokemonDisplay = _PokemonSection(
            pokemon: _selectedPokemon,
            imageSize: imageSize,
          );

          final gachaButtons = _ButtonSection(
            isSpinning: _isSpinning,
            selectedPokemon: _selectedPokemon,
            onSpin: _spinGacha,
            onReset: () => setState(() => _selectedPokemon = null),
            onDetail: _selectedPokemon == null
                ? null
                : () => _goToDetail(_selectedPokemon!),
          );

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: isLandscape
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(flex: 5, child: Center(child: pokemonDisplay)),
                        const SizedBox(width: 32),
                        Expanded(
                          flex: 4,
                          child: Align(
                            alignment: Alignment.center,
                            child: gachaButtons,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        pokemonDisplay,
                        const SizedBox(height: 24),
                        gachaButtons,
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }
}

class _PokemonSection extends StatelessWidget {
  final PokemonModel? pokemon;
  final double imageSize;

  const _PokemonSection({required this.pokemon, required this.imageSize});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          pokemon?.image ?? "assets/images/pokeball.png",
          height: imageSize,
          width: imageSize,
        ),
        const SizedBox(height: 12),
        Text(
          pokemon?.name ?? "Let's get your Pokemon!",
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            fontFamily: "Pokemon",
          ),
        ),
      ],
    );
  }
}

class _ButtonSection extends StatelessWidget {
  final bool isSpinning;
  final PokemonModel? selectedPokemon;
  final VoidCallback onSpin;
  final VoidCallback? onReset;
  final VoidCallback? onDetail;

  const _ButtonSection({
    required this.isSpinning,
    required this.selectedPokemon,
    required this.onSpin,
    required this.onReset,
    required this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (selectedPokemon != null && !isSpinning)
          IconButton(
            icon: const Icon(Icons.question_mark, size: 40),
            onPressed: onDetail,
          ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: isSpinning ? null : onSpin,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.yellow.shade700,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            isSpinning ? "Spinning..." : "Spin Gacha",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        if (selectedPokemon != null && !isSpinning) ...[
          const SizedBox(height: 8),
          TextButton(
            onPressed: onReset,
            child: const Text(
              "Reset",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ],
    );
  }
}
