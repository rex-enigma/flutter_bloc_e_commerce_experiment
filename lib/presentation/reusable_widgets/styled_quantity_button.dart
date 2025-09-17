import 'package:flutter/material.dart';

class StyledQuantityButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget icon;
  const StyledQuantityButton({super.key, required this.onPressed, required this.icon});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: ButtonStyle(
        side: WidgetStatePropertyAll(BorderSide(color: Colors.grey.shade400)),
        shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 12)),
      ),
      onPressed: onPressed,
      icon: icon,
    );
  }
}
