import 'package:task_manager_app/core/network/api_client.dart';
import 'package:task_manager_app/features/tasks/data/models/task_dto.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class TaskRemoteDataSource {
  TaskRemoteDataSource(this._client);
  final ApiClient _client;

  Future<List<TaskModel>> getTasks() async {
    final response = await _client.dio.get<Map<String, dynamic>>('/todos');
    final list = response.data!['todos'] as List;

    return list
        .map((item) => TaskDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<TaskModel> addTask(String title) async {
    final response = await _client.dio.post<Map<String, dynamic>>(
      '/todos/add',
      data: {'todo': title, 'completed': false, 'userId': 5},
    );
    return TaskDto.fromJson(response.data!);
  }
}
