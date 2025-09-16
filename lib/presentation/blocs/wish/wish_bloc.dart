import 'dart:async';

import 'package:collection/collection.dart';
import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/update_product_wish_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/watch_product_use_case.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'wish_event.dart';
part 'wish_state.dart';

class WishBloc extends Bloc<WishEvent, WishState> {
  final UpdateProductWishUseCase _updateProductWishUseCase;
  final WatchProductUseCase _watchProductUseCase;
  late final StreamSubscription _subscription;
  WishBloc({UpdateProductWishUseCase? updateProductWishUseCase, WatchProductUseCase? watchProductUseCase})
    : _updateProductWishUseCase = updateProductWishUseCase ?? locator<UpdateProductWishUseCase>(),
      _watchProductUseCase = watchProductUseCase ?? locator<WatchProductUseCase>(),
      super(WishInitial()) {
    on<WishToggled>(_onWishToggled);
    on<_WishProductUpdated>(_onWishProductUpdated);

    _subscription = _watchProductUseCase(NoParams()).listen((productModel) {
      add(_WishProductUpdated(product: productModel));
    });
  }

  void _onWishToggled(WishToggled event, Emitter<WishState> emit) {
    _updateProductWishUseCase(UpdateProductWishParams(productId: event.productId, isWish: event.isWish));
  }

  void _onWishProductUpdated(_WishProductUpdated event, Emitter<WishState> emit) {
    final currentState = state;
    if (event.product.isWishItem) {
      if (currentState is WishSuccess) {
        final index = currentState.wishProducts.indexWhere((productModel) => productModel.id == event.product.id);
        final updatedWishProduct = [...currentState.wishProducts];
        // update existing product where isWishItem is still true but other properties might have changed.
        if (index != -1) {
          updatedWishProduct[index] = event.product;
        } else {
          updatedWishProduct.add(event.product);
        }

        emit(currentState.copyWith(wishProducts: updatedWishProduct));
      } else if (currentState is WishInitial) {
        emit(WishSuccess(wishProducts: [event.product]));
      }
    } else {
      if (currentState is WishSuccess) {
        final newWishProducts = [...currentState.wishProducts]
          ..removeWhere((productModel) => productModel.id == event.product.id);

        newWishProducts.isEmpty ? emit(WishInitial()) : emit(currentState.copyWith(wishProducts: newWishProducts));
      }
    }
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
