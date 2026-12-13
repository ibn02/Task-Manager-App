import 'package:flutter/material.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';
import 'package:task_manager_app/core/widgets/task_tile.dart';

class TaskList extends StatefulWidget {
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
  State<TaskList> createState() => _TaskListState();
}

class _TaskListState extends State<TaskList> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  late List<TaskModel> _items;

  @override
  void initState() {
    super.initState();
    _items = List.of(widget.tasks);
  }

  @override
  void didUpdateWidget(covariant TaskList oldWidget) {
    super.didUpdateWidget(oldWidget);
    for (int i = _items.length - 1; i >= 0; i--) {
      final stillExists = widget.tasks.any((task) => task.id == _items[i].id);

      if (!stillExists) {
        final removedTask = _items.removeAt(i);

        _listKey.currentState?.removeItem(i, (context, animation) {
          return FadeTransition(
            opacity: animation,
            child: TaskTile(
              task: removedTask,
              onToggle: () => widget.onToggle(removedTask.id),
              onDelete: () => widget.onDelete(removedTask),
            ),
          );
        }, duration: const Duration(milliseconds: 500));
      }
    }
    for (int i = 0; i < widget.tasks.length; i++) {
      final alreadyExists = _items.any((task) => task.id == widget.tasks[i].id);

      if (!alreadyExists) {
        _items.insert(i, widget.tasks[i]);
        _listKey.currentState?.insertItem(
          i,
          duration: const Duration(milliseconds: 500),
        );
      }
    }
    for (int i = 0; i < widget.tasks.length; i++) {
      final index = _items.indexWhere((task) => task.id == widget.tasks[i].id);

      if (index != -1) {
        _items[index] = widget.tasks[i];
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedList(
      key: _listKey,
      initialItemCount: _items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index, animation) {
        final task = _items[index];

        return FadeTransition(
          opacity: animation,
          child: TaskTile(
            key: ValueKey(task.id),
            task: task,
            onToggle: () => widget.onToggle(task.id),
            onDelete: () => widget.onDelete(task),
          ),
        );
      },
    );
  }
}
