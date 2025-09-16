import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:e_commerce_bloc_test/data/repository_impl/products_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/products_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/use_case.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';

class GetProductsUseCase extends UseCase<List<ProductModel>, NoParams> {
  final ProductsRepositoryInterface _productsRepositoryImpl;

  GetProductsUseCase({ProductsRepositoryInterface? productsRepositoryImpl})
    : _productsRepositoryImpl = productsRepositoryImpl ?? locator<ProductsRepositoryImpl>();

  @override
  Future<List<ProductModel>> call(NoParams p) async {
    return _productsRepositoryImpl.getProducts();
  }
}
