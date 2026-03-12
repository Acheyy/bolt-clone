class Promotion {
  final String id;
  final String title;
  final String description;
  final String code;
  final double discountPercent;
  final DateTime expiresAt;
  final bool isUsed;

  const Promotion({
    required this.id,
    required this.title,
    required this.description,
    required this.code,
    required this.discountPercent,
    required this.expiresAt,
    this.isUsed = false,
  });
}
