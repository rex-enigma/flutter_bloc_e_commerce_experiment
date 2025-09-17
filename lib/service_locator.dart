import 'package:e_commerce_bloc_test/data/repository_impl/cart_items_repository_impl.dart';
import 'package:e_commerce_bloc_test/data/repository_impl/products_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/add_cart_item_to_cart_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/get_products_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/remove_cart_item_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/update_cart_item_quantity_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/update_product_wish_use_case.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/watch_product_use_case.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

Future<void> initServiceLocator() async {
  // repository registration
  locator.registerLazySingleton(() => ProductsRepositoryImpl());
  locator.registerLazySingleton(() => CartItemsRepositoryImpl());
  // use cases registration
  locator.registerLazySingleton(() => GetProductsUseCase());
  locator.registerLazySingleton(() => AddCartItemToCartUseCase());
  locator.registerLazySingleton(() => RemoveCartItemUseCase());
  locator.registerLazySingleton(() => UpdateCartItemQuantityUseCase());
  locator.registerLazySingleton(() => WatchProductUseCase());
  // locator.registerLazySingleton(() => GetProductUseCase());
  locator.registerLazySingleton(() => UpdateProductWishUseCase());
}
