import 'package:flutter/material.dart';
import 'package:task_manager_app/features/tasks/models/task_model.dart';

class TaskList extends StatelessWidget {
  final List<TaskModel> tasks;
  final ValueChanged<int> onDelete;
  final ValueChanged<int> onToggle;
  const TaskList({
    super.key,
    required this.tasks,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];

        return ListTile(
          leading: Checkbox(
            value: task.isCompleted,
            onChanged: (_) => onToggle(task.id),
          ),
          title: Text(
            task.title,
            style: TextStyle(
              decoration: task.isCompleted
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
          ),
          trailing: IconButton(
            onPressed: () => onDelete(task.id),
            icon: const Icon(Icons.delete),
          ),
        );
      },
    );
  }
}
