import 'dart:async';
import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/products_repository_interface.dart';

class ProductsRepositoryImpl implements ProductsRepositoryInterface {
  final _controller = StreamController<ProductModel>.broadcast();

  @override
  Stream<ProductModel> get watchProduct => _controller.stream;

  @override
  Future<List<ProductModel>> getProducts() async {
    return _mockProducts.values.toList();
  }

  @override
  Future<ProductModel> getProduct(int productId) async {
    final ProductModel? productModel = _mockProducts[productId];
    if (productModel == null) throw Exception('No product exist with the specified id=$productId');
    return productModel;
  }

  @override
  Future<void> updateProductWish(int productId, bool isWish) async {
    final ProductModel? productModel = _mockProducts[productId];
    if (productModel != null) {
      final ProductModel updatedProductModel = productModel.copyWith(isWishItem: isWish);
      _mockProducts[productId] = updatedProductModel;

      _controller.add(updatedProductModel);
      return;
    }
    throw Exception("Failed to update 'isWishItem' — no product exist with the specified id=$productId");
  }

  final Map<int, ProductModel> _mockProducts = {
    0: ProductModel(
      id: 0,
      name: 'iPhone 15 Pro',
      price: 999,
      imageUrl:
          'https://images.unsplash.com/photo-1598327105666-5b89351aff97?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzbWFydHBob25lJTIwZWxlY3Ryb25pY3N8ZW58MXx8fHwxNzU2OTQ3MzY4fDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
      description: 'The latest iPhone with A17 Pro chip, titanium design, and advanced camera system.',
    ),
    1: ProductModel(
      id: 1,
      name: 'MacBook Pro 16"',
      price: 2499,
      imageUrl:
          'https://images.unsplash.com/photo-1511385348-a52b4a160dc2?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxsYXB0b3AlMjBjb21wdXRlcnxlbnwxfHx8fDE3NTY5NTMyNTl8MA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
      description: 'Powerful laptop with M3 Pro chip, stunning Liquid Retina XDR display, and all-day battery life.',
    ),
    2: ProductModel(
      id: 2,
      name: 'AirPods Pro',
      price: 249,
      imageUrl:
          'https://images.unsplash.com/photo-1752055833666-bfca5443136b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxoZWFkcGhvbmVzJTIwYXVkaW98ZW58MXx8fHwxNzU2OTg4NzM3fDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
      description: 'Premium wireless earbuds with active noise cancellation and spatial audio.',
    ),
    3: ProductModel(
      id: 3,
      name: 'iPad Air',
      price: 599,
      imageUrl:
          'https://images.unsplash.com/photo-1621009063622-4467e453c3c1?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx0YWJsZXQlMjBkZXZpY2V8ZW58MXx8fHwxNzU2OTQxOTI4fDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
      description: 'Versatile tablet with M2 chip, perfect for creativity and productivity on the go.',
    ),
    4: ProductModel(
      id: 4,
      name: 'Apple Watch Series 9',
      price: 399,
      imageUrl:
          'https://images.unsplash.com/photo-1716234479503-c460b87bdf98?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzbWFydHdhdGNoJTIwd2VhcmFibGV8ZW58MXx8fHwxNzU2OTkxNTE5fDA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
      description: 'Advanced smartwatch with health monitoring, fitness tracking, and seamless connectivity.',
    ),
    5: ProductModel(
      id: 5,
      name: 'Canon EOS R6',
      price: 1999,
      imageUrl:
          'https://images.unsplash.com/photo-1663639466989-3cd40f807ff6?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxjYW1lcmElMjBwaG90b2dyYXBoeXxlbnwxfHx8fDE3NTY5OTAxOTh8MA&ixlib=rb-4.1.0&q=80&w=1080&utm_source=figma&utm_medium=referral',
      description: 'Professional mirrorless camera with exceptional image quality and advanced autofocus.',
    ),
  };
}
