part of 'cart_bloc.dart';

sealed class CartState {}

final class CartInitial extends CartState {}

final class CartLoadInProgress extends CartState {}

final class CartSuccess extends CartState {
  final List<CartItemModel> cartItems;

  CartSuccess({required this.cartItems});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return (other is CartSuccess) && _listEquals(other.cartItems, cartItems);
  }

  @override
  int get hashCode => Object.hashAll(cartItems);

  bool _listEquals(List<CartItemModel> a, List<CartItemModel> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  CartSuccess copyWith({List<CartItemModel>? cartItems}) {
    return CartSuccess(cartItems: cartItems ?? this.cartItems);
  }

  @override
  String toString() {
    return "CartSuccess: ( $cartItems )";
  }
}

final class CartFailure extends CartState {
  final String message;
  CartFailure({required this.message});
}
