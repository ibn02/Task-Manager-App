import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_cubit.dart';
import 'package:task_manager_app/features/tasks/presentation/view/task_screen.dart';

void main() {
  testWidgets('Adds, completes, and deletes a task', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => TaskCubit(),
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
