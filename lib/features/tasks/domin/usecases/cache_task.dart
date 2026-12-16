import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class CacheTasks {
  CacheTasks(this._repository);
  final TaskRepository _repository;

  Future<void> call(List<TaskModel> tasks) => _repository.cacheTasks(tasks);
}