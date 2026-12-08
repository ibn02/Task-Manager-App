import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

abstract class TaskRepository {
  Future<List<TaskModel>> getTasks();
  Future<TaskModel> addTask(String title);
}

// خطأ برسالة مفهومة للمستخدم
class TaskException implements Exception {
  const TaskException(this.message);
  final String message;
}
