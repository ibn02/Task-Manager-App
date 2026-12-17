import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';

class GetDeletedIds {
  GetDeletedIds(this._repository);
  final TaskRepository _repository;

  Future<Set<int>> call() => _repository.getDeletedIds();
}
