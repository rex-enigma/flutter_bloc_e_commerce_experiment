import 'dart:async';
import 'package:collection/collection.dart';
import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/get_products_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/watch_product_use_case.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'products_event.dart';
part 'products_state.dart';

enum SortType {
  nameAZ,
  priceHighLow,
  priceLowHigh;

  String toStr() {
    return switch (this) {
      SortType.nameAZ => "Name (A-Z)",
      SortType.priceHighLow => "Price (High to Low)",
      SortType.priceLowHigh => "Price (Low to High)",
    };
  }
}

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  final GetProductsUseCase _getProductsUseCase;
  final WatchProductUseCase _watchProductUseCase;
  late final StreamSubscription _subscription;
  ProductsBloc({GetProductsUseCase? getProductsUseCase, WatchProductUseCase? watchProductUseCase})
    : _getProductsUseCase = getProductsUseCase ?? locator<GetProductsUseCase>(),
      _watchProductUseCase = watchProductUseCase ?? locator<WatchProductUseCase>(),
      super(ProductsInitial()) {
    on<ProductsStarted>(_onProductsStarted);
    on<ProductsSortTypeChanged>(_onProductsSortTypeChanged);
    on<ProductsSearchPatternChanged>(_onProductsSearchPatternChanged);
    on<_ProductWishUpdated>(_onProductWishUpdated);

    _subscription = _watchProductUseCase(NoParams()).listen((productModel) {
      add(_ProductWishUpdated(product: productModel));
    });
  }

  void _onProductsStarted(ProductsStarted event, Emitter<ProductsState> emit) async {
    emit(ProductsLoadInProgress());
    final sortedProductModels = await _getProductsUseCase(NoParams())
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    final newProductsSuccessState = ProductsSuccess(
      products: sortedProductModels,
      visibleProducts: sortedProductModels,
      sortType: SortType.nameAZ,
      searchPattern: '',
    );
    emit(newProductsSuccessState);
  }

  void _onProductsSortTypeChanged(ProductsSortTypeChanged event, Emitter<ProductsState> emit) {
    final currentState = state;

    final sortOrder = switch (event.sortType) {
      // sorts list alphabetically by product name (A-z)
      SortType.nameAZ => (ProductModel a, ProductModel b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      // sorts list by product price in ascending order (low to high)
      SortType.priceLowHigh => (ProductModel a, ProductModel b) => a.price.compareTo(b.price),
      // sorts list by product price in descending order (high to low)
      SortType.priceHighLow => (ProductModel a, ProductModel b) => b.price.compareTo(a.price),
    };

    if (currentState is ProductsSuccess) {
      final sortedOriginalProducts = [...currentState.products]..sort(sortOrder);
      final sortedVisibleProducts = [...currentState.visibleProducts]..sort(sortOrder);

      final newProductsSuccess = currentState.copyWith(
        products: sortedOriginalProducts,
        visibleProducts: sortedVisibleProducts,
        sortType: event.sortType,
      );

      emit(newProductsSuccess);
    }
  }

  void _onProductsSearchPatternChanged(ProductsSearchPatternChanged event, Emitter<ProductsState> emit) {
    final currentState = state;

    if (currentState is ProductsSuccess) {
      if (event.searchPattern.isNotEmpty) {
        final filteredVisibleProducts = [
          ...currentState.products,
        ].where((productModel) => productModel.name.toLowerCase().contains(event.searchPattern.toLowerCase())).toList();

        final newProductsSuccess = currentState.copyWith(
          visibleProducts: filteredVisibleProducts,
          searchPattern: event.searchPattern,
        );
        emit(newProductsSuccess);
        // user has deleted search value, reset ProductsSuccess state to display the original sorted products as visible products.
      } else {
        final newVisibleProducts = [...currentState.products];
        final newProductsSuccess = currentState.copyWith(visibleProducts: newVisibleProducts, searchPattern: '');
        emit(newProductsSuccess);
      }
    }
  }

  // Ensures that if a product's data changes in the store,
  // the corresponding product inside the ProductSuccess state is updated to stay in sync.
  void _onProductWishUpdated(_ProductWishUpdated event, Emitter<ProductsState> emit) {
    final currentState = state;

    if (currentState is ProductsSuccess) {
      final updatedOriginalProducts = _replaceProduct(currentState.products, event.product);
      final updatedVisibleProducts = _replaceProduct(currentState.visibleProducts, event.product);

      if (!identical(updatedOriginalProducts, currentState.products) ||
          !identical(updatedVisibleProducts, currentState.visibleProducts)) {
        emit(currentState.copyWith(products: updatedOriginalProducts, visibleProducts: updatedVisibleProducts));
      }
    }
  }

  List<ProductModel> _replaceProduct(List<ProductModel> list, ProductModel modifiedProduct) {
    final index = list.indexWhere((p) => p.id == modifiedProduct.id);
    // the modified product in the store does not exist in ProductsSuccess state products or ProductsSuccess state visible products.
    if (index == -1) return list;
    return [...list]..[index] = modifiedProduct;
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
