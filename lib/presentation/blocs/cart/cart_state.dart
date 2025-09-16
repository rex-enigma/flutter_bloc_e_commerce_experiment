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
    const listEq = ListEquality();
    return listEq.equals(a, b);
  }

  CartSuccess copyWith({List<CartItemModel>? cartItems}) {
    return CartSuccess(cartItems: cartItems ?? this.cartItems);
  }

  @override
  String toString() {
    return "CartSuccess: ( cartItems:$cartItems )";
  }
}

final class CartFailure extends CartState {
  final String message;
  CartFailure({required this.message});
}
