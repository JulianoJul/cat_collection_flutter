enum Rarity { common, uncommon, rare, epic, legendary }

extension RarityExtension on Rarity {
  String get label {
    switch (this) {
      case Rarity.common:
        return 'Common';
      case Rarity.uncommon:
        return 'Uncommon';
      case Rarity.rare:
        return 'Rare';
      case Rarity.epic:
        return 'Epic';
      case Rarity.legendary:
        return 'Legendary';
    }
  }
}

class Cat {
  final String id;
  final String name;
  final String description;
  final String? photoPath;
  final Rarity rarity;

  Cat({
    required this.id,
    required this.name,
    required this.description,
    this.photoPath,
    required this.rarity,
  });
}
