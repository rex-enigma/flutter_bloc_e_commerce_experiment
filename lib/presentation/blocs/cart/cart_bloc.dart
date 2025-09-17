import 'dart:async';

import 'package:collection/collection.dart';
import 'package:e_commerce_bloc_test/data/data_models/cart_item_model.dart';
import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/add_cart_item_to_cart_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/remove_cart_item_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/update_cart_item_quantity_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/watch_product_use_case.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final AddCartItemToCartUseCase _addCartItemToCartUseCase;
  final RemoveCartItemUseCase _removeCartItemUseCase;
  final UpdateCartItemQuantityUseCase _updateCartItemQuantityUseCase;
  final WatchProductUseCase _watchProductUseCase;
  late final StreamSubscription _subscription;

  CartBloc({
    AddCartItemToCartUseCase? addCartItemToCartUseCase,
    RemoveCartItemUseCase? removeCartItemUseCase,
    UpdateCartItemQuantityUseCase? updateCartItemQuantityUseCase,
    WatchProductUseCase? watchProductUseCase,
  }) : _addCartItemToCartUseCase = addCartItemToCartUseCase ?? locator<AddCartItemToCartUseCase>(),
       _removeCartItemUseCase = removeCartItemUseCase ?? locator<RemoveCartItemUseCase>(),
       _updateCartItemQuantityUseCase = updateCartItemQuantityUseCase ?? locator<UpdateCartItemQuantityUseCase>(),
       _watchProductUseCase = watchProductUseCase ?? locator<WatchProductUseCase>(),
       super(CartInitial()) {
    on<CartStarted>((event, emit) {
      // does nothing useful for now.
    });
    on<AddProductToCart>(_onAddProductToCart);
    on<RemoveProductFromCart>(_onRemoveProductFromCart);
    on<DecrementCartProductQuantity>(_onDecrementCartProductQuantity);
    on<_CartProductUpdated>(_onCartProductUpdated);

    _subscription = _watchProductUseCase(NoParams()).listen((productModel) {
      add(_CartProductUpdated(product: productModel));
    });
  }

  void _onAddProductToCart(AddProductToCart event, Emitter<CartState> emit) async {
    final currentState = state;
    emit(CartLoadInProgress());

    final CartItemModel cartItemModel = await _addCartItemToCartUseCase(
      CartItemParams(productId: event.productId, quantity: event.quantity),
    );

    if (currentState is CartSuccess) {
      // checks if our cartItems in the current CartSuccess state contains the same [cartItemModel] gotten from the store,
      // if it does, it returns its index, if not, -1 is returned.
      int cartItemIndex = currentState.cartItems.indexWhere((element) => element.id == cartItemModel.id);

      if (cartItemIndex != -1) {
        // we replace at the same position to maintain the order
        final newCartItems = [...currentState.cartItems]..[cartItemIndex] = cartItemModel;
        final newCartSuccessState = currentState.copyWith(cartItems: newCartItems);
        emit(newCartSuccessState);
      } else {
        final newCartItems = [...currentState.cartItems, cartItemModel];
        final newCartSuccessState = currentState.copyWith(cartItems: newCartItems);
        emit(newCartSuccessState);
      }
    } else if (currentState is CartInitial) {
      emit(CartSuccess(cartItems: [cartItemModel]));
    }
  }

  void _onRemoveProductFromCart(RemoveProductFromCart event, Emitter<CartState> emit) async {
    final currentState = state;

    await _removeCartItemUseCase(RemoveCartItemParam(cartItemId: event.productId));

    if (currentState is CartSuccess) {
      final newCartItems = [...currentState.cartItems]
        ..removeWhere((cartItem) => cartItem.productModel.id == event.productId);
      if (newCartItems.isEmpty) {
        emit(CartInitial());
      } else {
        final newCartSuccessState = currentState.copyWith(cartItems: newCartItems);
        emit(newCartSuccessState);
      }
    }
    debugPrint(state.runtimeType.toString());
  }

  void _onDecrementCartProductQuantity(DecrementCartProductQuantity event, Emitter<CartState> emit) async {
    final currentState = state;

    final updatedCartItem = await _updateCartItemQuantityUseCase(
      CartItemParams(productId: event.productId, quantity: -1),
    );

    if (currentState is CartSuccess) {
      final newCartItems = [...currentState.cartItems]
        ..removeWhere((cartItemModel) => cartItemModel.productModel.id == event.productId)
        ..add(updatedCartItem);

      final newCartSuccessState = currentState.copyWith(cartItems: newCartItems);
      emit(newCartSuccessState);
    }
  }

  // Ensures that if a product's data changes in the store,
  // the corresponding product inside the cartSuccess state is updated to stay in sync.
  void _onCartProductUpdated(_CartProductUpdated event, Emitter<CartState> emit) {
    final currentState = state;

    if (currentState is CartSuccess) {
      final newProductModel = event.product;
      final productExistInCartState = currentState.cartItems.any(
        (cartItem) => cartItem.productModel.id == newProductModel.id,
      );

      if (productExistInCartState) {
        final newCartItemModel = currentState.cartItems
            .firstWhere((cartItemModel) => cartItemModel.productModel.id == newProductModel.id)
            .copyWith(productModel: newProductModel);

        final newCartItems = [...currentState.cartItems]
          ..removeWhere((cartItemModel) => cartItemModel.productModel.id == newProductModel.id)
          ..add(newCartItemModel);

        final newCartSuccessState = currentState.copyWith(cartItems: newCartItems);
        emit(newCartSuccessState);
      }
    }
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
