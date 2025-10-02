# Task Challenge

Aplicación Flutter para la gestión de tareas con Hive como base de datos local, flutter_bloc para la arquitectura de estado y flutter_local_notifications para recordatorios.  
Este proyecto es una prueba técnica con foco en arquitectura limpia, persistencia local, notificaciones programadas y testing.

---

## Funcionalidades

- Crear, editar y eliminar tareas.
- Marcar y desmarcar tareas como favoritas.
- Programar recordatorios con notificaciones locales.
- Persistencia de datos en Hive.
- Sincronización con un repositorio simulado (listo para conectarse a un backend real).
- Separación en capas:
  - `data`: modelos y repositorios
  - `logic`: blocs y estados
  - `features`: vistas y widgets
  - `core`: servicios comunes (Hive, notificaciones)

---

## Requisitos

- Flutter 3.19.6
- Dart 3.3.4
- DevTools 2.31.1

---

## Estructura del proyecto

lib/
│
├── src/
│ ├── app.dart # MyApp con configuración inicial
│ ├── core/
│ │ ├── hive/ # HiveService
│ │ └── notifications/ # NotificationService y canales
│ ├── data/
│ │ ├── models/ # TaskModel
│ │ └── repositories/ # TaskRepository
│ ├── features/
│ │ ├── task_list/ # Lista de tareas (TaskPage + widgets)
│ │ └── task_detail/ # Detalle de tarea (TaskDetailPage + widgets)
│ └── logic/
│ └── task_bloc/ # Bloc, eventos y estados
│
└── main.dart # entrypoint con inicialización

## Instalación y ejecución

Clonar el repositorio y ejecutar la aplicación en el entorno local:

```bash
# 1. Clonar el proyecto
git clone https://github.com/tu-usuario/task_challenge.git
cd task_challenge

# 2. Instalar dependencias
flutter pub get

# 3. Generar adaptadores de Hive (si no están generados)
flutter pub run build_runner build

# 4. Ejecutar la aplicación en un dispositivo/emulador
flutter run
```
