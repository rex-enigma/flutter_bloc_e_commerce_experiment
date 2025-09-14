class ProductModel {
  final int id;
  final String name;
  final double price;
  final String imageUrl;
  final String description;
  final bool isWishItem;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.description,
    this.isWishItem = false,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return (other is ProductModel) &&
        other.id == id &&
        other.name == name &&
        other.price == price &&
        other.imageUrl == imageUrl &&
        other.description == description &&
        other.isWishItem == isWishItem;
  }

  @override
  int get hashCode => Object.hash(id, name, price, imageUrl, description, isWishItem);

  ProductModel copyWith({
    int? id,
    String? name,
    double? price,
    String? imageUrl,
    String? description,
    bool? isWishItem,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      isWishItem: isWishItem ?? this.isWishItem,
    );
  }

  @override
  String toString() => 'Product: (id: $id, name: $name, price: $price, isWishItem: $isWishItem)';
}
