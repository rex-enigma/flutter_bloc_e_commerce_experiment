import 'package:e_commerce_bloc_test/data/repositories/products_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/products_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/use_case.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';

class UpdateProductWish extends UseCase<void, UpdateProductWishParams> {
  final ProductsRepositoryInterface _productsRepositoryImpl;

  UpdateProductWish({ProductsRepositoryInterface? productsRepositoryImpl})
    : _productsRepositoryImpl = productsRepositoryImpl ?? locator<ProductsRepositoryImpl>();
  @override
  Future<void> call(UpdateProductWishParams p) async {
    _productsRepositoryImpl.updateProductWish(p.productId, p.isWish);
  }
}

class UpdateProductWishParams {
  final int productId;
  final bool isWish;

  UpdateProductWishParams({required this.productId, required this.isWish});
}
