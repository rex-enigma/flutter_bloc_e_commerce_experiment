part of 'wish_bloc.dart';

sealed class WishEvent {}

final class WishToggled extends WishEvent {
  /// indicates which product's wish button has been toggled.
  final int productId;
  final bool isWish;
  WishToggled({required this.productId, required this.isWish});
}

// triggered when data changes from the 'db'(when a product's wish property changes in 'db'). This is diff from UI trigger.
// its private to make sure its only dispatched within WishBloc.
final class _WishProductUpdated extends WishEvent {
  final ProductModel product;
  _WishProductUpdated({required this.product});
}
