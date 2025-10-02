import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 1)
class TaskModel extends HiveObject {
  @HiveField(0)
  int id;

  @HiveField(1)
  String todo;

  @HiveField(2)
  bool completed;

  @HiveField(3)
  int? userId;

  @HiveField(4)
  bool isFavorite;

  @HiveField(5)
  String? description;

  @HiveField(6)
  DateTime? dueDate;

  @HiveField(7)
  String? priority;

  @HiveField(8)
  String? category;

  @HiveField(9)
  String? imageUrl;

  @HiveField(10)
  DateTime? reminderTime;

  @HiveField(11)
  DateTime? createdAt;

  @HiveField(12)
  DateTime? updatedAt;

  @HiveField(13)
  bool isSynced;

  TaskModel({
    required this.id,
    required this.todo,
    required this.completed,
    this.userId,
    this.isFavorite = false,
    this.description,
    this.dueDate,
    this.priority,
    this.category,
    this.imageUrl,
    this.reminderTime,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isSynced = true,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      todo: json['todo'],
      completed: json['completed'] ?? false,
      userId: json['userId'] ?? 0,
      isFavorite: json['isFavorite'] ?? false,
      description: json['description'],
      dueDate:
          json['dueDate'] != null ? DateTime.tryParse(json['dueDate']) : null,
      priority: json['priority'],
      category: json['category'],
      imageUrl: json['imageUrl'],
      reminderTime: json['reminderTime'] != null
          ? DateTime.tryParse(json['reminderTime'])
          : null,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      isSynced: json['isSynced'] ?? true,
    );
  }

  @override
  String toString() {
    return 'TaskModel(id: $id, todo: $todo, completed: $completed, '
        'isFavorite: $isFavorite, description: $description, '
        'dueDate: $dueDate, priority: $priority, category: $category, '
        'imageUrl: $imageUrl, reminderTime: $reminderTime, '
        'isSynced: $isSynced)';
  }
}
