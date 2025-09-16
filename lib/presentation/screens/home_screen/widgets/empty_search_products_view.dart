import 'package:flutter/widgets.dart';

class EmptySearchProductsView extends StatelessWidget {
  const EmptySearchProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 60, horizontal: 32),
      child: Text("No products found matching your search"),
    );
  }
}
