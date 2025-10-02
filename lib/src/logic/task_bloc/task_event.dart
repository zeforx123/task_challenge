import 'package:equatable/equatable.dart';

abstract class TaskEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTask extends TaskEvent {}

class RefreshTask extends TaskEvent {}

class ToggleFavoriteTask extends TaskEvent {
  final int taskId;
  ToggleFavoriteTask(this.taskId);

  @override
  List<Object?> get props => [taskId];
}
