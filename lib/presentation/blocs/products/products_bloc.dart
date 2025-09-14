import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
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
  ProductsBloc() : super(ProductsInitial());
}
