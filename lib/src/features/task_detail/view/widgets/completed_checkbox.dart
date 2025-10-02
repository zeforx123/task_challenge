import 'package:flutter/material.dart';

class CompletedCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  const CompletedCheckbox(
      {super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(value: value, onChanged: onChanged),
        const Text("Completada"),
      ],
    );
  }
}
