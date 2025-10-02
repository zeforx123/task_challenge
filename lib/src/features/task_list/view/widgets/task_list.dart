import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_challenge/src/logic/task_bloc/task_bloc.dart';
import 'package:task_challenge/src/logic/task_bloc/task_event.dart';
import 'package:task_challenge/src/logic/task_bloc/task_state.dart';

import 'task_item.dart';

class TaskList extends StatelessWidget {
  final String searchQuery;
  const TaskList({super.key, required this.searchQuery});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskBloc, TaskState>(
      builder: (context, state) {
        if (state is TaskLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is TaskLoaded) {
          final filtered = state.task.where((t) {
            return t.todo.toLowerCase().contains(searchQuery);
          }).toList();

          return RefreshIndicator(
            onRefresh: () async => context.read<TaskBloc>().add(RefreshTask()),
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                return TaskItem(todo: filtered[index]);
              },
            ),
          );
        } else if (state is TaskError) {
          return Center(child: Text("Error: ${state.message}"));
        }
        return const Center(child: Text("No hay tareas"));
      },
    );
  }
}
