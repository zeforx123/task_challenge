import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_challenge/src/data/models/task_model.dart';
import 'package:task_challenge/src/data/repositories/task_repository.dart';
import 'package:task_challenge/src/logic/task_bloc/task_bloc.dart';
import 'package:task_challenge/src/logic/task_bloc/task_event.dart';
import 'package:task_challenge/src/logic/task_bloc/task_state.dart';

class MockRepository extends TaskRepository {
  @override
  Future<List<TaskModel>> fetchTask() async {
    return [TaskModel(id: 1, todo: "Test Task", completed: false)];
  }
}

class FakeRepository extends TaskRepository {
  @override
  Future<List<TaskModel>> fetchTask() async {
    return [TaskModel(id: 1, todo: "Fake task", completed: false)];
  }
}

void main() {
  group('TaskBloc', () {
    late TaskBloc bloc;

    setUp(() {
      bloc = TaskBloc(MockRepository());
    });

    blocTest<TaskBloc, TaskState>(
      'emite [TaskLoading, TaskLoaded] cuando LoadTask es agregado',
      build: () => bloc,
      act: (bloc) => bloc.add(LoadTask()),
      expect: () => [
        isA<TaskLoading>(),
        isA<TaskLoaded>().having((s) => s.task.length, 'tasks length', 1),
      ],
    );
  });
}
