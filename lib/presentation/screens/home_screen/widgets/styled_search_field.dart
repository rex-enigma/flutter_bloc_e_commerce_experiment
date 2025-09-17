import 'package:flutter/material.dart';

class StyledSearchField extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String) onChanged;
  const StyledSearchField({super.key, required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search products by name',
        filled: true,
        fillColor: Colors.grey.shade300,
        prefixIcon: IconButton(onPressed: null, icon: const Icon(Icons.search)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Colors.grey.shade600),
        ),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(6), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Colors.grey.shade600),
        ),
      ),
      controller: controller,
      onChanged: onChanged,
    );
  }
}
