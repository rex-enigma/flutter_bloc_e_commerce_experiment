import 'package:flutter/material.dart';

class StyledQuantityCounterView extends StatelessWidget {
  final Widget child;
  const StyledQuantityCounterView({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(6),
      ),
      child: child,
    );
  }
}
