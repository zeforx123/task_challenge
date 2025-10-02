import 'package:flutter/material.dart';

class DueDateTile extends StatelessWidget {
  final DateTime? dueDate;
  final VoidCallback onTap;

  const DueDateTile({super.key, this.dueDate, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(dueDate != null
          ? "Vence: ${dueDate!.toLocal()}".split(" ")[0]
          : "Sin fecha de vencimiento"),
      trailing: const Icon(Icons.calendar_today),
      onTap: onTap,
    );
  }
}
