class Card {
  final String id;
  final String number;
  final String category;
  final String name;
  final String type; // visa, mastercard, etc.
  final DateTime expiryDate;

  Card({
    required this.id,
    required this.number,
    required this.category,
    required this.name,
    required this.type,
    required this.expiryDate,
  });
}

enum CardCategory {
  school('Escuela'),
  work('Trabajo'),
  bank('Banco');

  final String displayName;
  const CardCategory(this.displayName);
}
