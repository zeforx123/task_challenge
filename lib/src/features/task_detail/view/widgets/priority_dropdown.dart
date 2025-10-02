import 'package:flutter/material.dart';

class PriorityDropdown extends StatelessWidget {
  final String? value;
  final ValueChanged<String?> onChanged;

  const PriorityDropdown(
      {super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      items: const [
        DropdownMenuItem(value: "high", child: Text("Alta")),
        DropdownMenuItem(value: "medium", child: Text("Media")),
        DropdownMenuItem(value: "low", child: Text("Baja")),
      ],
      onChanged: onChanged,
      decoration: const InputDecoration(labelText: "Prioridad"),
    );
  }
}
