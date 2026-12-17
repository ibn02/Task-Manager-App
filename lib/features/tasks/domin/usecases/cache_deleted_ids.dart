import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';

class CacheDeletedIds {
  CacheDeletedIds(this._repository);
  final TaskRepository _repository;

  Future<void> call(Set<int> ids) => _repository.cacheDeletedIds(ids);
}
