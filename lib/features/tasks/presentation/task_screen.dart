import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/features/tasks/logic/task_cubit.dart';
import 'package:task_manager_app/features/tasks/models/task_model.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/empty_task.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/task_list.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/add_task_dialog.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task Manager")),
      body: BlocBuilder<TaskCubit, List<TaskModel>>(
        builder: (context, tasks) {
          if (tasks.isEmpty) {
            return const EmptyTask();
          }
          return TaskList(
            tasks: tasks,
            onDelete: (id) => context.read<TaskCubit>().deleteTask(id),
            onToggle: (id) => context.read<TaskCubit>().toggleTask(id),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (dialogContext) {
              return AddTaskDialog(
                onAdd: (title) => context.read<TaskCubit>().addTask(title),
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
