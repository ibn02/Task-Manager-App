import 'package:flutter/material.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';
import 'package:task_manager_app/features/tasks/presentation/widgets/task_tile.dart';

class TaskList extends StatelessWidget {
  const TaskList({
    super.key,
    required this.tasks,
    required this.onDelete,
    required this.onToggle,
  });

  final List<TaskModel> tasks;
  final ValueChanged<TaskModel> onDelete;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: tasks.length,
      separatorBuilder: (_,_) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final task = tasks[index];

        return TaskTile(
          key: ValueKey(task.id),
          task: task,
          onToggle: () => onToggle(task.id),
          onDelete: () => onDelete(task),
        );
      },
    );
  }
}
