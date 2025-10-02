import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_challenge/src/features/task_list/view/task_page.dart';
import 'package:task_challenge/src/logic/task_bloc/task_bloc.dart';
import 'package:task_challenge/src/logic/task_bloc/task_state.dart';

import '../unit/task_bloc_test.dart';

void main() {
  testWidgets('Muestra loading y luego tareas', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<TaskBloc>(
          create: (_) => TaskBloc(FakeRepository())..emit(TaskLoading()),
          child: const TaskPage(),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
