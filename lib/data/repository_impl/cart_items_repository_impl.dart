import 'package:collection/collection.dart';
import 'package:e_commerce_bloc_test/data/data_models/cart_item_model.dart';
import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:e_commerce_bloc_test/data/repository_impl/products_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/cart_items_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/products_repository_interface.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';

// use result pattern to allow exceptions to flow like normal object without having to write try-catch everywhere. (But am just experimenting bloc use, so no biggie)

class CartItemsRepositoryImpl implements CartItemsRepositoryInterface {
  final ProductsRepositoryInterface _productsRepositoryImp;
  int _cartItemId = 0;

  CartItemsRepositoryImpl([ProductsRepositoryInterface? productRepositoryImp])
    : _productsRepositoryImp = productRepositoryImp ?? locator<ProductsRepositoryImpl>();

  /// should be called only when adding a new CartItem to the cart
  /// will throw an Exception when the same product already exist in the cart.
  @override
  Future<CartItemModel> addCartItem(int productId, int quantity) async {
    try {
      if (_mockCartItems.firstWhereOrNull((cartItemModel) => cartItemModel.productModel.id == productId) != null) {
        throw Exception('Failed to add new cart item — a cart item with productId=$productId already exists.');
      }
      final ProductModel productModel = await _productsRepositoryImp.getProduct(productId);
      final CartItemModel newCartItemModel = CartItemModel(
        id: _generateCartItemId(),
        productModel: productModel,
        quantity: quantity,
      );

      _mockCartItems.add(newCartItemModel);
      return newCartItemModel;
    } catch (e) {
      rethrow;
    }
  }

  /// will throw an Exception if a cartItem of the given product id doesn't exist.
  @override
  Future<int> removeCartItem(int productId) async {
    try {
      _mockCartItems.removeWhere((cartItem) => cartItem.productModel.id == productId);
      return productId;
    } catch (e) {
      throw Exception("Failed to remove cart item — no cart item exists with product id=$productId");
    }
  }

  @override
  Future<bool> containsCartItem(int productId) async {
    return _mockCartItems.firstWhereOrNull((cartItemModel) => cartItemModel.productModel.id == productId) == null
        ? false
        : true;
  }

  /// will throw an Exception if a cartItem to be updated doesn't exist or attempting to reduce its quantity to 0 or below.
  @override
  Future<CartItemModel> updateCartItemQuantity(int productId, int quantity) async {
    CartItemModel? cartItemModel = _mockCartItems.firstWhereOrNull(
      (cartItemModel) => cartItemModel.productModel.id == productId,
    );
    if (cartItemModel == null) {
      throw Exception("Failed to update cart item's 'quantity' — no cart item exist with productId=$productId.");
    }

    // ensures cart item quantity can't be reduced to 0 or less.
    if (cartItemModel.quantity == 1 && quantity.isNegative) {
      throw Exception("Failed to update cart item's 'quantity' — Cart item quantity can't be 0 or less");
    }

    try {
      final cartItemModelPosition = _mockCartItems.indexOf(cartItemModel);

      final int updatedQuantity = cartItemModel.quantity + quantity;

      final CartItemModel updatedCartItemModel = cartItemModel.copyWith(quantity: updatedQuantity);

      _mockCartItems[cartItemModelPosition] = updatedCartItemModel;

      return updatedCartItemModel;
    } catch (e) {
      throw Exception("Failed to update cart item's 'quantity' — no cart item exist with productId=$productId.");
    }
  }

  int _generateCartItemId() {
    final int id = _cartItemId;
    _cartItemId += 1;
    return id;
  }

  final List<CartItemModel> _mockCartItems = [];
}
