import 'dart:async';
import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';

abstract class ProductsRepositoryInterface {
  Stream<ProductModel> get watchProduct;

  Future<List<ProductModel>> getProducts();

  Future<ProductModel> getProduct(int productId);

  Future<void> updateProductWish(int productId, bool isWish);
}
