import 'package:e_commerce_bloc_test/data/data_models/cart_item_model.dart';

abstract class CartItemsRepositoryInterface {
  Future<CartItemModel> addCartItem(int productId, int quantity);

  Future<int> removeCartItem(int cartItemId);

  Future<CartItemModel> updateCartItemQuantity(int productId, int quantity);

  Future<bool> containsCartItem(int productId);
}
