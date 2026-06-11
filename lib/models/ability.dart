class Ability {
  final String id;
  final String name;
  final String description;
  final String iconAsset;

  const Ability({
    required this.id,
    required this.name,
    required this.description,
    this.iconAsset = '',
  });
}
