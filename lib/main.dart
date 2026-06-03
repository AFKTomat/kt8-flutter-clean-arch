import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/tasks/presentation/bloc/task_bloc.dart';
import 'features/tasks/presentation/pages/home_page.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.initDependencies();
  runApp(const Kt8App());
}

class Kt8App extends StatelessWidget {
  const Kt8App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KT8 — Задачи',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => di.sl<TaskBloc>()..add(const LoadTasksEvent()),
        child: const HomePage(),
      ),
    );
  }
}
