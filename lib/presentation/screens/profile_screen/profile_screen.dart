import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:e_commerce_bloc_test/presentation/blocs/wish/wish_bloc.dart';
import 'package:e_commerce_bloc_test/presentation/screens/profile_screen/widgets/empty_wishlist_view.dart';
import 'package:e_commerce_bloc_test/presentation/screens/profile_screen/widgets/wish_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.grey.shade300),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  spacing: 8,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(radius: 30, child: Icon(Icons.person, size: 40)),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text("John Smith", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              Text("Premium Member", style: TextStyle(color: Colors.blueGrey)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(children: [Icon(Icons.email, size: 16), SizedBox(width: 6), Text("john.smith@example.com")]),
                    Row(children: [Icon(Icons.location_on, size: 16), SizedBox(width: 6), Text("San Francisco, CA")]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.favorite_border_outlined, color: Colors.black),
                      const SizedBox(width: 8),
                      BlocBuilder<WishBloc, WishState>(
                        builder: (context, state) {
                          int wishCount = 0;
                          if (state is WishSuccess) wishCount = state.wishProducts.length;
                          return Text(
                            "Wishlist ($wishCount)",
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  BlocBuilder<WishBloc, WishState>(
                    builder: (context, state) {
                      return switch (state) {
                        WishInitial() => EmptyWishListView(),
                        WishLoadInProgress() => CircularProgressIndicator(),
                        WishSuccess(wishProducts: var wishProducts) when wishProducts.isEmpty => EmptyWishListView(),
                        WishSuccess(wishProducts: var wishProducts) when wishProducts.isNotEmpty => ListView.builder(
                          itemCount: state.wishProducts.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final ProductModel product = state.wishProducts[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: WishItemCard(
                                productId: product.id,
                                imageUrl: product.imageUrl,
                                name: product.name,
                                price: product.price,
                              ),
                            );
                          },
                        ),
                        WishFailure(message: var message) => Text(
                          'An error has occurred when fetching wish list: $message',
                        ),
                        _ => Center(child: Text("Unable to handle this state: ${state.runtimeType}")),
                      };
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
