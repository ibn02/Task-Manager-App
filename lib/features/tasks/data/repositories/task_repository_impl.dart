import 'package:dio/dio.dart';
import 'package:task_manager_app/features/tasks/data/datasources/task_local_data_source.dart';
import 'package:task_manager_app/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';
import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl(this._remote, this._local);

  final TaskRemoteDataSource _remote;
  final TaskLocalDataSource _local;

  /// يجيب المهام من الـ API
  @override
  Future<List<TaskModel>> getTasks() => _handle(_remote.getTasks);

  @override
  Future<TaskModel> addTask(String title) =>
      _handle(() => _remote.addTask(title));

  /// يرجّع المهام المخزّنة محلياً (سريع، بدون إنترنت)
  @override
  Future<List<TaskModel>> getCachedTasks() async => _local.getTasks();

  /// يحفظ القايمة في الكاش
  @override
  Future<Set<int>> getDeletedIds() async => _local.getDeletedIds();

  @override
  Future<void> cacheDeletedIds(Set<int> ids) => _local.saveDeletedIds(ids);
  // معالجة الأخطاء في مكان واحد
  Future<T> _handle<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (e) {
      throw TaskException(
        e.response == null
            ? 'Check your internet connection.'
            : 'Server error (${e.response!.statusCode}).',
      );
    } catch (_) {
      throw const TaskException('Something went wrong.');
    }
  }

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) => _local.saveTasks(tasks);
}
