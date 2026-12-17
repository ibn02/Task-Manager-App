import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager_app/core/network/api_client.dart';
import 'package:task_manager_app/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:task_manager_app/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager_app/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/add_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/cache_deleted_ids.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/cache_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_chached_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_deleted_ids.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_tasks.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_cubit.dart';
import 'package:task_manager_app/features/tasks/presentation/view/task_screen.dart';

void main() {
  testWidgets('Adds, completes, and deletes a task', (tester) async {
    final repository = TaskRepositoryImpl(
      TaskRemoteDataSource(ApiClient()),
      TaskLocalDataSource(
        tester.binding.defaultBinaryMessenger.handlePlatformMessage(
          'plugins.flutter.io/shared_preferences',
          const StandardMethodCodec().encodeMethodCall(
            const MethodCall('getAll'),
          ),
          (ByteData? data) {},
        ) as SharedPreferences,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => TaskCubit(
            GetTasks(repository),
            AddTask(repository),
            GetCachedTasks(repository),
            CacheTasks(repository),
            GetDeletedIds(repository),
            CacheDeletedIds(repository),
          )..loadTasks(),
          child: const TaskScreen(),
        ),
      ),
    );

    expect(find.text('No tasks yet'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Finish assignment');

    await tester.tap(find.widgetWithText(ElevatedButton, 'Add'));
    await tester.pumpAndSettle();

    expect(find.text('Finish assignment'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    final checkbox = tester.widget<Checkbox>(find.byType(Checkbox));

    expect(checkbox.value, isTrue);

    await tester.tap(find.byIcon(Icons.delete));
    await tester.pumpAndSettle();

    expect(find.text('Finish assignment'), findsNothing);
    expect(find.text('No tasks yet'), findsOneWidget);
  });
}
