part of 'products_bloc.dart';

sealed class ProductsEvent {}

final class ProductsStarted extends ProductsEvent {}

final class ProductsSortTypeChanged extends ProductsEvent {
  final SortType sortType;
  ProductsSortTypeChanged({required this.sortType});
}

final class ProductsSearchPatternChanged extends ProductsEvent {
  final String searchPattern;
  ProductsSearchPatternChanged({required this.searchPattern});
}

// final class ProductWishToggled extends ProductsEvent{
//   final int productId;
//   ProductWishToggled({required this.productId});
// }

// triggered when data changes from the 'db'(when a product's wish property changes in 'db'). This is diff from UI trigger.
// its private to make sure its only dispatched within ProductsBloc.
// product-wish-updated, meaning the product's wish property updated.
final class _ProductWishUpdated extends ProductsEvent {
  final ProductModel product;
  _ProductWishUpdated({required this.product});
}
