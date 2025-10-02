import 'package:flutter/material.dart';

class TaskSearchField extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const TaskSearchField({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: TextField(
        decoration: const InputDecoration(
          labelText: "Buscar tarea...",
          prefixIcon: Icon(Icons.search),
          border: OutlineInputBorder(),
        ),
        onChanged: (value) => onChanged(value.toLowerCase()),
      ),
    );
  }
}
