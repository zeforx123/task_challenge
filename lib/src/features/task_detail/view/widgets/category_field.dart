import 'package:flutter/material.dart';

class CategoryField extends StatelessWidget {
  final TextEditingController controller;
  const CategoryField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: const InputDecoration(labelText: "Categoría"),
    );
  }
}
