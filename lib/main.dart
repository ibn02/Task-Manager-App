import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager_app/core/network/api_client.dart';
import 'package:task_manager_app/core/network/connectivity_cubit.dart';
import 'package:task_manager_app/core/network/connectivity_service.dart';
import 'package:task_manager_app/core/security/security_gate.dart';
import 'package:task_manager_app/core/security/security_service.dart';
import 'package:task_manager_app/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:task_manager_app/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager_app/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/add_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/cache_deleted_ids.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/cache_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_chached_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_deleted_ids.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_tasks.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/security_cubit.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_cubit.dart';
import 'package:task_manager_app/features/tasks/presentation/view/login_screen.dart';
import 'package:task_manager_app/features/tasks/presentation/view/splash_screen.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/connectivity_wrapper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SecurityCubit(SecurityService())),
        BlocProvider(create: (_) => ConnectivityCubit(ConnectivityService())),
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
              GetDeletedIds(repository),
              CacheDeletedIds(repository),
            );
          },
        ),
      ],
      child: const TaskManagerApp(),
    ),
  );
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task Manager',
      builder: (context, child) => SecurityGate(
        onAllowed: () => context.read<TaskCubit>().loadTasks(),
        onVpnDetected: () =>
            GlobalKey<NavigatorState>().currentState?.pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false, // يمسح كل الشاشات فما في رجوع للخلف
            ),
        child: ConnectivityWrapper(child: child!),
      ),
      home: SplashScreen(),
    );
  }
}
