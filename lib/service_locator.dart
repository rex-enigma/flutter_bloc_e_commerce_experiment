import 'package:e_commerce_bloc_test/data/repositories/cart_items_repository_impl.dart';
import 'package:e_commerce_bloc_test/data/repositories/products_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/cart_items_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/products_repository_interface.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

Future<void> initServiceLocator() async {
  locator.registerLazySingleton<CartItemsRepositoryInterface>(() => CartItemsRepositoryImpl());
  locator.registerLazySingleton<ProductsRepositoryInterface>(() => ProductsRepositoryImpl());
}
