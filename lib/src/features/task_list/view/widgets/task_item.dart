import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_challenge/src/data/models/task_model.dart';
import 'package:task_challenge/src/features/task_detail/view/task_detail_page.dart';
import 'package:task_challenge/src/logic/task_bloc/task_bloc.dart';
import 'package:task_challenge/src/logic/task_bloc/task_event.dart';

class TaskItem extends StatelessWidget {
  final TaskModel todo;
  const TaskItem({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(todo.id),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        // aquí puedes eliminar como ya lo tienes
      },
      child: ListTile(
        title: Text(
          todo.todo,
          style: TextStyle(
            decoration: todo.completed
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        trailing: IconButton(
          icon: Icon(
            todo.isFavorite ? Icons.star : Icons.star_border,
            color: Colors.amber,
          ),
          onPressed: () {
            // 👉 ahora avisas al Bloc, no setState
            context.read<TaskBloc>().add(ToggleFavoriteTask(todo.id));
          },
        ),
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TaskDetailPage(task: todo),
            ),
          );

          if (result != null) {
            context.read<TaskBloc>().add(RefreshTask());
          }
        },
      ),
    );
  }
}
