import 'package:e_commerce_bloc_test/data/repository_impl/cart_items_repository_impl.dart';
import 'package:e_commerce_bloc_test/data/repository_impl/products_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/cart_items_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/products_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/add_cart_item_to_cart_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/get_product_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/get_products_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/remove_cart_item_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/update_cart_item_quantity_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/update_product_wish_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/watch_product_use_case.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

Future<void> initServiceLocator() async {
  // repository registration
  locator.registerLazySingleton<CartItemsRepositoryInterface>(() => CartItemsRepositoryImpl());
  locator.registerLazySingleton<ProductsRepositoryInterface>(() => ProductsRepositoryImpl());
  // use cases registration
  locator.registerLazySingleton<AddCartItemToCartUseCase>(() => AddCartItemToCartUseCase());
  locator.registerLazySingleton<RemoveCartItemUseCase>(() => RemoveCartItemUseCase());
  locator.registerLazySingleton<UpdateCartItemQuantityUseCase>(() => UpdateCartItemQuantityUseCase());
  locator.registerLazySingleton<WatchProductUseCase>(() => WatchProductUseCase());
  locator.registerLazySingleton<GetProductUseCase>(() => GetProductUseCase());
  locator.registerLazySingleton<GetProductsUseCase>(() => GetProductsUseCase());
  locator.registerLazySingleton<UpdateProductWishUseCase>(() => UpdateProductWishUseCase());
}
