import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class GetCachedTasks {
  GetCachedTasks(this._repository);
  final TaskRepository _repository;

  Future<List<TaskModel>> call() => _repository.getCachedTasks();
}