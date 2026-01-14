class Product {
  final String id;
  final String name;
  final String image;
  final String unit;
  final double price;
  final bool isFavorite;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.unit,
    required this.price,
    this.isFavorite = false,
  });
}
