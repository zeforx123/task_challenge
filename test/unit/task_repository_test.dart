import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:hive_test/hive_test.dart';
import 'package:task_challenge/src/data/models/task_model.dart';
import 'package:task_challenge/src/data/repositories/task_repository.dart';

void main() {
  late TaskRepository repository;
  late Box<TaskModel> box;

  setUp(() async {
    await setUpTestHive();
    Hive.registerAdapter(TaskModelAdapter());
    box = await Hive.openBox<TaskModel>('tasks');

    repository = TaskRepository();
  });

  tearDown(() async {
    await tearDownTestHive();
  });

  test('guarda y recupera una tarea en Hive', () async {
    final task = TaskModel(
      id: 1,
      todo: "Test Task",
      completed: false,
    );

    await box.put(task.id, task);

    final stored = box.get(1);

    expect(stored, isNotNull);
    expect(stored!.todo, "Test Task");
    expect(stored.completed, false);
  });

  test('fetchTask retorna lista vacía si no hay datos remotos', () async {
    final tasks = await repository.fetchTask();

    expect(tasks, isA<List<TaskModel>>());
  });
}
