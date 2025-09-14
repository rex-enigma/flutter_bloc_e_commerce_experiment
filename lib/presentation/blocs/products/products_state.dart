part of 'products_bloc.dart';

sealed class ProductsState {}

final class ProductsInitial extends ProductsState {}

final class ProductsLoadInProgress extends ProductsState {}

final class ProductsSuccess extends ProductsState {
  final List<ProductModel> products;

  /// products that match the [searchPattern] and are sorted using [sortType].
  final List<ProductModel> visibleProducts;
  final SortType sortType;
  final String searchPattern;

  ProductsSuccess({
    required this.products,
    required this.visibleProducts,
    required this.sortType,
    required this.searchPattern,
  });

  @override
  int get hashCode =>
      Object.hashAll(products) ^ Object.hashAll(visibleProducts) ^ sortType.hashCode ^ searchPattern.hashCode;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return (other is ProductsSuccess) &&
        _listEquals(products, other.products) &&
        _listEquals(visibleProducts, other.visibleProducts) &&
        other.sortType == sortType &&
        other.searchPattern == searchPattern;
  }

  bool _listEquals(List<ProductModel> a, List<ProductModel> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  ProductsSuccess copyWith({
    List<ProductModel>? products,
    List<ProductModel>? visibleProducts,
    SortType? sortType,
    String? searchPattern,
  }) {
    return ProductsSuccess(
      products: products ?? this.products,
      visibleProducts: visibleProducts ?? this.visibleProducts,
      sortType: sortType ?? this.sortType,
      searchPattern: searchPattern ?? this.searchPattern,
    );
  }

  @override
  String toString() {
    return 'ProductsSuccess: ('
        'products: $products, '
        'visibleProducts: $visibleProducts, '
        'sortType: $sortType, '
        'searchPattern: "$searchPattern")';
  }
}

final class ProductsFailure extends ProductsState {
  String message;
  ProductsFailure(this.message);
}
