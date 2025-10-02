import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive/hive.dart';
import 'package:task_challenge/src/data/models/task_model.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static FlutterLocalNotificationsPlugin get plugin => _notificationsPlugin;

  static Future<void> init() async {
    const AndroidInitializationSettings initSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initSettings =
        InitializationSettings(android: initSettingsAndroid);

    await _notificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        final box = Hive.box<TaskModel>('tasks');
        final task = box.get(response.id);
        if (task == null) return;

        if (response.actionId == 'complete') {
          task.completed = true;
          await box.put(task.id, task);
        } else if (response.actionId == 'snooze') {
          final newTime = DateTime.now().add(const Duration(minutes: 15));
          task.reminderTime = newTime;
          await box.put(task.id, task);

          await scheduleNotification(
            task.id,
            'Recordatorio de tarea',
            task.todo,
            newTime,
          );
        }
      },
    );
  }

  static Future<void> scheduleNotification(
    int id,
    String title,
    String body,
    DateTime time,
  ) async {
    await _notificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(time, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'task_channel',
          'Tareas',
          channelDescription: 'Recordatorios de tareas',
          importance: Importance.high,
          priority: Priority.high,
          actions: <AndroidNotificationAction>[
            AndroidNotificationAction('complete', 'Marcar completada'),
            AndroidNotificationAction('snooze', 'Posponer 15 min'),
          ],
        ),
      ),
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }
}
