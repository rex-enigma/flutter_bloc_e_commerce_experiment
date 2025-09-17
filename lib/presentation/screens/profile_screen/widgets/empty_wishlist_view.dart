import 'package:flutter/material.dart';

class EmptyWishListView extends StatelessWidget {
  const EmptyWishListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 80),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 6,
          children: [
            Icon(Icons.favorite_border_outlined, size: 40, color: Colors.grey),
            Text("Your wishList is empty", style: TextStyle(fontSize: 16, color: Colors.grey.shade600)),
            Text(
              "Add Products to your wishlist to see them here",
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
