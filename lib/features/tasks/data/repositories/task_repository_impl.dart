import 'package:dio/dio.dart';
import 'package:task_manager_app/features/tasks/data/datasources/task_remote_data_source.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';
import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl(this._remote);
  final TaskRemoteDataSource _remote;
  @override
  Future<List<TaskModel>> getTasks() => _handle(_remote.getTasks);

  @override
  Future<TaskModel> addTask(String title) =>
      _handle(() => _remote.addTask(title));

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
}
