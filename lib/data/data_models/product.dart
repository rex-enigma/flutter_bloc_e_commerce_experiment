class Product {
  final int id;
  final String name;
  final double price;
  final String image;
  final String description;
  final bool isWishItem;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    this.isWishItem = false,
  });
}
