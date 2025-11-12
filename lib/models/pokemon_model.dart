class PokemonModel {
  final int id;
  final String name;
  final List<String> type;
  final String image;
  final String description;

  PokemonModel({
    required this.id,
    required this.name,
    required this.type,
    required this.image,
    required this.description,
  });
}