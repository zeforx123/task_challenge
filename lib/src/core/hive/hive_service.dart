import 'package:hive_flutter/hive_flutter.dart';
import 'package:task_challenge/src/data/models/task_model.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TaskModelAdapter());
    await Hive.openBox<TaskModel>('tasks');
  }
}
