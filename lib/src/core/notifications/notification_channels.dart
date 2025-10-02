import 'package:flutter_local_notifications/flutter_local_notifications.dart';

const AndroidNotificationChannel taskChannel = AndroidNotificationChannel(
  'task_channel',
  'Tareas',
  description: 'Recordatorios de tareas',
  importance: Importance.max,
  playSound: true,
);
