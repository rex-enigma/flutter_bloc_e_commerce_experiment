part of 'cart_bloc.dart';

sealed class CartEvent {}

final class CartStarted extends CartEvent {}

final class AddProductToCart extends CartEvent {
  final int productId;
  final int quantity;
  AddProductToCart({required this.productId, required this.quantity});
}

final class RemoveProductFromCart extends CartEvent {
  final int productId;
  RemoveProductFromCart({required this.productId});
}

final class DecrementCartProductQuantity extends CartEvent {
  final int productId;
  DecrementCartProductQuantity({required this.productId});
}

// when a product in the store get updated, this event should be dispatched so that the product in the cart reflect the changes
final class _CartProductUpdated extends CartEvent {
  final ProductModel product;
  _CartProductUpdated({required this.product});
}
