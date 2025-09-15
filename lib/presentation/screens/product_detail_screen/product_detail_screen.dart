import 'package:e_commerce_bloc_test/presentation/blocs/cart/cart_bloc.dart';
import 'package:e_commerce_bloc_test/presentation/blocs/quantity/quantity_bloc.dart';
import 'package:e_commerce_bloc_test/presentation/reusable_widgets/badged_cart_icon.dart';
import 'package:e_commerce_bloc_test/presentation/reusable_widgets/wish_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductDetailScreen extends StatelessWidget {
  final int productId;
  final String imageUrl;
  final String name;
  final double price;
  final String description;

  const ProductDetailScreen({
    super.key,
    required this.productId,
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            context.pop();
          },
        ),
        actions: [BadgedCartIcon()],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 250,
            width: double.infinity,
            child: Stack(
              children: [
                Image.network(imageUrl, width: double.infinity, height: double.infinity, fit: BoxFit.cover),
                Positioned(right: 8, top: 8, child: WishIcon(productId: productId)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    "\$${price.toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  const SizedBox(height: 16),
                  const Text("Description", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(description, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 24),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    spacing: 4,
                    children: [
                      const Text("Quantity", style: TextStyle(fontWeight: FontWeight.bold)),
                      BlocProvider(
                        create: (context) => QuantityBloc(),
                        child: Row(
                          children: [
                            DecrementButton(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: BlocBuilder<QuantityBloc, QuantityState>(
                                builder: (context, state) {
                                  return switch (state) {
                                    QuantityInitial() => Text('1'),
                                    QuantitySuccess() => Text(
                                      "${state.quantity}",
                                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                                    ),
                                    QuantityFailure() => Text('N/A'),
                                  };
                                },
                              ),
                            ),
                            IncrementButton(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Divider(),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: BlocBuilder<QuantityBloc, QuantityState>(
              builder: (context, state) {
                VoidCallback? onPressed;
                int quantity = 1;

                if (state is QuantitySuccess) {
                  quantity = state.quantity;
                  onPressed = () {
                    context.read<QuantityBloc>().add(QuantityReset());
                    context.read<CartBloc>().add(AddProductToCart(productId: productId, quantity: quantity));
                  };
                }

                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: onPressed,
                  child: Text(
                    "Add $quantity to Cart - \$${(price * quantity).toStringAsFixed(2)}",
                    style: const TextStyle(fontSize: 16, color: Colors.white),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DecrementButton extends StatelessWidget {
  const DecrementButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuantityBloc, QuantityState>(
      builder: (context, state) {
        return switch (state) {
          QuantityInitial() => CircularProgressIndicator(),
          QuantitySuccess() => Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              border: Border.all(color: state.quantity > 1 ? Colors.grey.shade300 : Colors.grey.shade100),
              borderRadius: BorderRadius.circular(6),
            ),
            child: IconButton(
              onPressed: state.quantity > 1
                  ? () {
                      context.read<QuantityBloc>().add(QuantityDecrementPressed());
                    }
                  : null,
              icon: const Icon(Icons.remove),
            ),
          ),
          QuantityFailure(message: var message) => Text("Error has occurred: $message"),
        };
      },
    );
  }
}

class IncrementButton extends StatelessWidget {
  const IncrementButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: IconButton(
        onPressed: () {
          context.read<QuantityBloc>().add(QuantityIncrementPressed());
        },
        icon: const Icon(Icons.add),
      ),
    );
  }
}





// PopScope(
//       // Set to `true` to make sure this DetailScreen can be popped. When false, popping of this screen will be blocked
//       // and [onPopInvokedWithResult] will be executed with didPop = false, result = null.
//       canPop: true,
//       // Since can pop is true, [onPopInvokedWithResult] will be executed after DetailScreen is popped and will get a
//       // chance to reset the counterState in CounterBloc to 1 so that other detail screens' quantity can start with value of 1.
//       onPopInvokedWithResult: (didPop, result) {
//         if (didPop) {
//           if (context.read<CounterBloc>().state is CounterSuccess && context.read<CounterBloc>().state.counter > 1) {
//             context.read<CounterBloc>().add(CounterReset());
//           }
//         }
//       },