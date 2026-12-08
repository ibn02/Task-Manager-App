import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class AddTask {
  AddTask(this._repository);
  final TaskRepository _repository;

  Future<TaskModel> call(String title) => _repository.addTask(title);
}
