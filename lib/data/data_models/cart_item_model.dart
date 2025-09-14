import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';

class CartItemModel {
  final int id;
  final ProductModel product;
  final int quantity;

  CartItemModel({required this.id, required this.product, required this.quantity});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return (other is CartItemModel) && other.id == id && other.product == product && other.quantity == quantity;
  }

  @override
  int get hashCode => Object.hash(id, product, quantity);

  CartItemModel copyWith({int? id, ProductModel? product, int? quantity}) {
    return CartItemModel(id: id ?? this.id, product: product ?? this.product, quantity: quantity ?? this.quantity);
  }

  @override
  String toString() => 'CartItem: (id: $id, product: $product, quantity: $quantity)';
}
