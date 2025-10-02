import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_challenge/src/data/repositories/task_repository.dart';
import 'package:task_challenge/src/features/task_list/view/task_page.dart';
import 'package:task_challenge/src/logic/task_bloc/task_bloc.dart';
import 'package:task_challenge/src/logic/task_bloc/task_event.dart';

class MyApp extends StatelessWidget {
  final TaskRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tasks Demo',
      home: BlocProvider(
        create: (_) => TaskBloc(repository)..add(LoadTask()),
        child: const TaskPage(),
      ),
    );
  }
}
