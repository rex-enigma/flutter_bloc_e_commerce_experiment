abstract class UseCase<RT, Params> {
  Future<RT> call(Params p);
}

abstract class StreamUseCase<RT, Params> {
  Stream<RT> call(Params params);
}

class NoParams {}

class CartItemParams {
  final int productId;
  final int quantity;
  CartItemParams({required this.productId, required this.quantity});
}
