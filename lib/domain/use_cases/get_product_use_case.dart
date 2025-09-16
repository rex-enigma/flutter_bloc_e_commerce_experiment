import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:e_commerce_bloc_test/data/repository_impl/products_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/products_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/use_case.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';

class GetProductUseCase extends UseCase<ProductModel, ProductIdParam> {
  final ProductsRepositoryInterface _productsRepositoryImpl;

  GetProductUseCase({ProductsRepositoryInterface? productsRepositoryImpl})
    : _productsRepositoryImpl = productsRepositoryImpl ?? locator<ProductsRepositoryImpl>();

  @override
  Future<ProductModel> call(ProductIdParam p) async {
    return _productsRepositoryImpl.getProduct(p.productId);
  }
}

class ProductIdParam {
  final int productId;
  ProductIdParam({required this.productId});
}
