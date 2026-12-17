import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

abstract class TaskRepository {
  Future<List<TaskModel>> getCachedTasks();
  Future<List<TaskModel>> getTasks();
  Future<TaskModel> addTask(String title);
  Future<void> cacheTasks(List<TaskModel> tasks);
  Future<Set<int>> getDeletedIds();
  Future<void> cacheDeletedIds(Set<int> ids);
}

// خطأ برسالة مفهومة للمستخدم
class TaskException implements Exception {
  const TaskException(this.message);
  final String message;
}
