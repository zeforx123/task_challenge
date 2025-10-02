import 'package:flutter/material.dart';

import 'widgets/task_list.dart';
import 'widgets/task_search_field.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mis Tareas")),
      body: Column(
        children: [
          TaskSearchField(
            onChanged: (value) => setState(() => _searchQuery = value),
          ),
          Expanded(child: TaskList(searchQuery: _searchQuery)),
        ],
      ),
    );
  }
}
