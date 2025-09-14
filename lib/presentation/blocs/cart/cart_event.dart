part of 'cart_bloc.dart';

sealed class CartEvent {}

final class CartStarted extends CartEvent {}

final class AddProductToCart extends CartEvent {
  final int productId;
  final int quantity;
  AddProductToCart({required this.productId, required this.quantity});
}

final class RemoveProductFromCart extends CartEvent {
  final int cartItemId;
  RemoveProductFromCart({required this.cartItemId});
}

final class DecrementCartProductQuantity extends CartEvent {
  final int cartItemId;
  DecrementCartProductQuantity({required this.cartItemId});
}
