import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:task_challenge/src/data/models/task_model.dart';

class TaskRepository {
  final String baseUrl = "https://dummyjson.com";

  Future<List<TaskModel>> fetchTask() async {
    final res = await http.get(Uri.parse("$baseUrl/todos"));
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List todos = data['todos'];
      return todos.map((t) => TaskModel.fromJson(t)).toList();
    } else {
      throw Exception("Error fetching todos: ${res.statusCode} ${res.body}");
    }
  }

  Future<TaskModel> fetchTodoById(int id) async {
    final res = await http.get(Uri.parse("$baseUrl/todos/$id"));
    if (res.statusCode == 200) {
      return TaskModel.fromJson(json.decode(res.body));
    } else {
      throw Exception("Error fetching todo $id: ${res.statusCode} ${res.body}");
    }
  }
}
