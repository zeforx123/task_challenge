import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_challenge/src/data/models/task_model.dart';
import 'package:task_challenge/src/features/task_detail/view/task_detail_page.dart';

void main() {
  testWidgets('TaskDetailPage muestra campos principales',
      (WidgetTester tester) async {
    final task = TaskModel(
      id: 1,
      todo: "Tarea de prueba",
      description: "Descripción de prueba",
      completed: false,
      isFavorite: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: TaskDetailPage(task: task),
      ),
    );

    expect(find.text("Detalle de Tarea"), findsOneWidget);
    expect(find.text("Tarea de prueba"), findsOneWidget);
    expect(find.text("Descripción de prueba"), findsOneWidget);

    expect(find.byType(Checkbox), findsOneWidget);

    expect(find.text("Adjuntar Imagen"), findsOneWidget);
  });

  testWidgets('Permite marcar tarea como completada',
      (WidgetTester tester) async {
    final task = TaskModel(
      id: 2,
      todo: "Otra tarea",
      completed: false,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: TaskDetailPage(task: task),
      ),
    );

    final checkboxFinder = find.byType(Checkbox);
    Checkbox checkbox = tester.widget(checkboxFinder);
    expect(checkbox.value, false);

    await tester.tap(checkboxFinder);
    await tester.pumpAndSettle();

    checkbox = tester.widget(checkboxFinder);
    expect(checkbox.value, true);
  });
}
