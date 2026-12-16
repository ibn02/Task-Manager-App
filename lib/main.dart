import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager_app/core/network/api_client.dart';
import 'package:task_manager_app/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:task_manager_app/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager_app/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/add_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/cache_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_chached_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_tasks.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_cubit.dart';
import 'package:task_manager_app/features/tasks/presentation/view/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(
    BlocProvider(
      create: (_) {
        final repository = TaskRepositoryImpl(
          TaskRemoteDataSource(ApiClient()),
          TaskLocalDataSource(prefs),
        );
        return TaskCubit(
          GetTasks(repository),
          AddTask(repository),
          GetCachedTasks(repository),
          CacheTasks(repository),
        )..loadTasks();
      },
      child: const TaskManagerApp(),
    ),
  );
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task Manager',
      home: SplashScreen(),
    );
  }
}
