part of 'wish_bloc.dart';

sealed class WishState {}

final class WishInitial extends WishState {}

final class WishLoadInProgress extends WishState {}

final class WishSuccess extends WishState {
  final List<ProductModel> wishProducts;

  WishSuccess({required this.wishProducts});

  @override
  int get hashCode => Object.hashAll(wishProducts);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WishSuccess && _listEquals(wishProducts, other.wishProducts);
  }

  bool _listEquals(List<ProductModel> a, List<ProductModel> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  WishSuccess copyWith({List<ProductModel>? wishProducts}) {
    return WishSuccess(wishProducts: wishProducts ?? this.wishProducts);
  }

  @override
  String toString() => 'WishSuccess: (wishProducts: ${wishProducts.length} items)';
}

final class WishFailure extends WishState {
  final String message;
  WishFailure({required this.message});
}
