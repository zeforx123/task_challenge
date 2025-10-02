import 'package:equatable/equatable.dart';
import 'package:task_challenge/src/data/models/task_model.dart';

abstract class TaskState extends Equatable {
  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final List<TaskModel> task;
  TaskLoaded(this.task);

  @override
  List<Object?> get props => [task];
}

class TaskError extends TaskState {
  final String message;
  TaskError(this.message);

  @override
  List<Object?> get props => [message];
}
