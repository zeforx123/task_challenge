import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_challenge/src/core/notifications/notification_service.dart';
import 'package:task_challenge/src/data/models/task_model.dart';

import 'widgets/category_field.dart';
import 'widgets/completed_checkbox.dart';
import 'widgets/description_field.dart';
import 'widgets/due_date_tile.dart';
import 'widgets/image_picker_button.dart';
import 'widgets/priority_dropdown.dart';
import 'widgets/reminder_tile.dart';
import 'widgets/title_field.dart';

class TaskDetailPage extends StatefulWidget {
  final TaskModel task;
  const TaskDetailPage({super.key, required this.task});

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _categoryController;

  String? _priority;
  DateTime? _dueDate;
  String? _imagePath;
  DateTime? _reminderTime;
  bool _completed = false;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.todo);
    _descController =
        TextEditingController(text: widget.task.description ?? "");
    _categoryController =
        TextEditingController(text: widget.task.category ?? "");
    _priority = widget.task.priority;
    _dueDate = widget.task.dueDate;
    _imagePath = widget.task.imageUrl;
    _reminderTime = widget.task.reminderTime;
    _completed = widget.task.completed;
    _isFavorite = widget.task.isFavorite;
  }

  Future<void> _pickDueDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _dueDate = picked);
  }

  Future<void> _pickReminder() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _reminderTime ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (pickedDate != null) {
      final pickedTime =
          await showTimePicker(context: context, initialTime: TimeOfDay.now());
      if (pickedTime != null) {
        setState(() {
          _reminderTime = DateTime(
            pickedDate.year,
            pickedDate.month,
            pickedDate.day,
            pickedTime.hour,
            pickedTime.minute,
          );
        });
      }
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _imagePath = picked.path);
    }
  }

  Future<void> _saveTask() async {
    final box = Hive.box<TaskModel>('tasks');
    widget.task
      ..todo = _titleController.text
      ..description = _descController.text
      ..category = _categoryController.text
      ..priority = _priority
      ..dueDate = _dueDate
      ..imageUrl = _imagePath
      ..reminderTime = _reminderTime
      ..completed = _completed
      ..isFavorite = _isFavorite
      ..updatedAt = DateTime.now();

    await box.put(widget.task.id, widget.task);

    if (_reminderTime != null) {
      await NotificationService.scheduleNotification(
        widget.task.id,
        'Recordatorio de tarea',
        widget.task.todo,
        _reminderTime!,
      );
    } else {
      print("No se estableció recordatorio");
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Tarea guardada")));
    Navigator.pop(context, widget.task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle de Tarea"),
        actions: [
          IconButton(
            icon: Icon(_isFavorite ? Icons.star : Icons.star_border,
                color: Colors.amber),
            onPressed: () => setState(() => _isFavorite = !_isFavorite),
          ),
          IconButton(icon: const Icon(Icons.save), onPressed: _saveTask),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TitleField(controller: _titleController),
            CompletedCheckbox(
                value: _completed,
                onChanged: (v) => setState(() => _completed = v ?? false)),
            DescriptionField(controller: _descController),
            const SizedBox(height: 12),
            CategoryField(controller: _categoryController),
            const SizedBox(height: 12),
            PriorityDropdown(
                value: _priority,
                onChanged: (val) => setState(() => _priority = val)),
            const SizedBox(height: 12),
            DueDateTile(dueDate: _dueDate, onTap: _pickDueDate),
            ReminderTile(reminderTime: _reminderTime, onTap: _pickReminder),
            ImagePickerButton(imagePath: _imagePath, onPressed: _pickImage),
          ],
        ),
      ),
    );
  }
}
