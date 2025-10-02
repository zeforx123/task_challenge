import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:task_challenge/src/data/models/task_model.dart';
import 'package:task_challenge/src/data/repositories/task_repository.dart';

import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;

  TaskBloc(this.repository) : super(TaskInitial()) {
    on<LoadTask>(_onLoadTask);
    on<RefreshTask>(_onRefreshTask);
    on<ToggleFavoriteTask>(_onToggleFavoriteTask);
  }

  Future<List<TaskModel>> _fetchAndMerge() async {
    final box = Hive.box<TaskModel>('tasks');

    try {
      final tasks = await repository.fetchTask();

      for (var i = 0; i < tasks.length; i++) {
        final local = box.get(tasks[i].id);

        if (local != null) {
          tasks[i]
            ..todo = local.todo
            ..description = local.description
            ..category = local.category
            ..priority = local.priority
            ..dueDate = local.dueDate
            ..imageUrl = local.imageUrl
            ..reminderTime = local.reminderTime
            ..completed = local.completed
            ..isFavorite = local.isFavorite
            ..updatedAt = local.updatedAt
            ..createdAt = local.createdAt
            ..isSynced = local.isSynced;
        }
      }
      return tasks;
    } catch (e) {
      return box.values.toList();
    }
  }

  Future<void> _onLoadTask(LoadTask event, Emitter<TaskState> emit) async {
    emit(TaskLoading());
    try {
      final tasks = await _fetchAndMerge();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onRefreshTask(
      RefreshTask event, Emitter<TaskState> emit) async {
    try {
      final tasks = await _fetchAndMerge();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onToggleFavoriteTask(
      ToggleFavoriteTask event, Emitter<TaskState> emit) async {
    try {
      final box = Hive.box<TaskModel>('tasks');
      final task = box.get(event.taskId);

      if (task != null) {
        task.isFavorite = !task.isFavorite;
        await box.put(task.id, task);
      }

      final tasks = await _fetchAndMerge();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }
}
