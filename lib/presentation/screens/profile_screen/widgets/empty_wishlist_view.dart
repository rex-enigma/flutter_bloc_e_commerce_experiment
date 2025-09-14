import 'package:flutter/material.dart';

class EmptyWishListView extends StatelessWidget {
  const EmptyWishListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 6,
        children: [
          Icon(Icons.favorite_border_outlined, size: 40, color: Colors.grey),
          Text("Your wishList is empty", style: TextStyle(fontSize: 6, color: Colors.grey.shade300)),
          Text(
            "And Products to your wishlist to see them here",
            style: TextStyle(fontSize: 2, color: Colors.grey.shade300),
          ),
        ],
      ),
    );
  }
}
