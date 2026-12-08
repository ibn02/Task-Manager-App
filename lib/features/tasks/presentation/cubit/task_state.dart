import 'package:task_manager_app/features/tasks/domin/entity/task_filter.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

// كل البيانات التي تحتاجها شاشة المهام
enum TaskStatus { initial, loading, success, failure }

class TaskState {
  const TaskState({
    this.tasks = const [],
    this.filter = TaskFilter.all,
    this.query = '',
    this.status = TaskStatus.initial,
    this.errorMessage = '',
  });

  final List<TaskModel> tasks;
  final TaskFilter filter;
  final String query;
  final TaskStatus status;
  final String errorMessage;

  int get completedCount => tasks.where((task) => task.isCompleted).length;

  double get progress => tasks.isEmpty ? 0 : completedCount / tasks.length;

  // المهام بعد تطبيق الفلتر والبحث
  List<TaskModel> get visibleTasks {
    final text = query.trim().toLowerCase();

    return tasks.where((task) {
      final matchesFilter = switch (filter) {
        TaskFilter.all => true,
        TaskFilter.pending => !task.isCompleted,
        TaskFilter.completed => task.isCompleted,
      };
      return matchesFilter && task.title.toLowerCase().contains(text);
    }).toList();
  }

  TaskState copyWith({
    List<TaskModel>? tasks,
    TaskFilter? filter,
    String? query,
    TaskStatus? status,
    String? errorMessage,
  }) {
    return TaskState(
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
      query: query ?? this.query,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
