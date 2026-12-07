
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/main.dart';
import 'package:task_manager_app/features/tasks/logic/task_cubit.dart';

void main() {
  testWidgets('App starts successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (context) => TaskCubit(),
        child: const TaskManagerApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Task Manager'), findsOneWidget);
  });
}
