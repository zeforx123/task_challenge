import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:task_challenge/src/app.dart';
import 'package:task_challenge/src/core/hive/hive_service.dart';
import 'package:task_challenge/src/core/notifications/notification_channels.dart';
import 'package:task_challenge/src/core/notifications/notification_service.dart';
import 'package:task_challenge/src/data/repositories/task_repository.dart';
import 'package:timezone/data/latest_all.dart' as tz;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();

  // Permisos
  final status = await Permission.notification.request();
  if (status.isGranted) {
    print("✅ Permiso de notificaciones concedido");
  }

  // Hive
  await HiveService.init();

  // Notificaciones
  await NotificationService.init();

  await NotificationService.plugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(taskChannel);

  // Repo
  final repository = TaskRepository();

  runApp(MyApp(repository: repository));
}
