import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';

class CartItemModel {
  final int id;
  final ProductModel productModel;
  final int quantity;

  CartItemModel({required this.id, required this.productModel, required this.quantity});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return (other is CartItemModel) &&
        other.id == id &&
        other.productModel == productModel &&
        other.quantity == quantity;
  }

  @override
  int get hashCode => Object.hash(id, productModel, quantity);

  CartItemModel copyWith({int? id, ProductModel? productModel, int? quantity}) {
    return CartItemModel(
      id: id ?? this.id,
      productModel: productModel ?? this.productModel,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  String toString() => 'CartItem: (id: $id, product: $productModel, quantity: $quantity)';
}
