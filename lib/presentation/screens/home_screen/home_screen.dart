import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:e_commerce_bloc_test/presentation/blocs/products/products_bloc.dart';
import 'package:e_commerce_bloc_test/presentation/reusable_widgets/badged_cart_icon.dart';
import 'package:e_commerce_bloc_test/presentation/screens/home_screen/widgets/empty_search_products_view.dart';
import 'package:e_commerce_bloc_test/presentation/screens/home_screen/widgets/product_card.dart';
import 'package:e_commerce_bloc_test/presentation/screens/home_screen/widgets/product_sort_menu.dart';
import 'package:e_commerce_bloc_test/utils/debouncer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _productNameSearchController = TextEditingController();
  final Debouncer _debouncer = Debouncer(milliseconds: 3000);

  @override
  void initState() {
    // initialize _ProductNameSearchController with searchPattern from Product's state object.
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Text("Shop", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          BadgedCartIcon(
            onCartIconPressed: () {
              context.push("/productDetail");
            },
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12),
            child: Column(
              children: [
                Expanded(
                  child: TextField(
                    controller: _productNameSearchController,
                    onChanged: (value) {
                      _debouncer.run(() {
                        context.read<ProductsBloc>().add(ProductsSearchPatternChanged(searchPattern: value));
                      });
                    },
                    decoration: InputDecoration(prefixIcon: IconButton(onPressed: null, icon: Icon(Icons.search))),
                  ),
                ),
                Spacer(),
                const ProductsSortMenu(),
              ],
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: BlocBuilder<ProductsBloc, ProductsState>(
              builder: (context, state) {
                return switch (state) {
                  ProductsInitial() || ProductsLoadInProgress() => CircularProgressIndicator(),
                  ProductsSuccess(visibleProducts: var visibleProducts) when visibleProducts.isEmpty =>
                    EmptySearchProductsView(),
                  ProductsSuccess(visibleProducts: var visibleProducts) when visibleProducts.isNotEmpty =>
                    GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemCount: state.visibleProducts.length,
                      itemBuilder: (context, index) {
                        final ProductModel product = state.visibleProducts.elementAt(index);
                        return ProductCard(
                          productId: product.id,
                          imageUrl: product.imageUrl,
                          name: product.name,
                          price: product.price,
                        );
                      },
                    ),
                  ProductsFailure(message: var message) => Center(
                    child: Text("An error has occurred when fetching products \n Error message: $message"),
                  ),
                  _ => Center(child: Text("Unable to handle this state: ${state.runtimeType}")),
                };
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _productNameSearchController.dispose();
    _debouncer.cancelTimer();
  }
}
