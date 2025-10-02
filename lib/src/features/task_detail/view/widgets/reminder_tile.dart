import 'package:flutter/material.dart';

class ReminderTile extends StatelessWidget {
  final DateTime? reminderTime;
  final VoidCallback onTap;

  const ReminderTile({super.key, this.reminderTime, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(reminderTime != null
          ? "Recordatorio: ${reminderTime!.toLocal()}".split(" ")[0]
          : "Sin recordatorio"),
      trailing: const Icon(Icons.alarm),
      onTap: onTap,
    );
  }
}
