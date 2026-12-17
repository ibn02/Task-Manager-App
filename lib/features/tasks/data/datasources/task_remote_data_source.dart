import 'package:task_manager_app/core/network/api_client.dart';
import 'package:task_manager_app/features/tasks/data/models/task_dto.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class TaskRemoteDataSource {
  TaskRemoteDataSource(this._client);
  final ApiClient _client;

  // كل استدعاء بيرجّع مهمة عشوائية واحدة، فنلفّها في قايمة
  Future<List<TaskModel>> getTasks({int count = 5}) async {
    final responses = await Future.wait(
      List.generate(
        count,
        (_) => _client.dio.get<Map<String, dynamic>>('/todos/random'),
      ),
    );

    final byId = {
      for (final r in responses) ...{
        TaskDto.fromJson(r.data!).id: TaskDto.fromJson(r.data!),
      },
    };
    return byId.values.toList();
  }

  Future<TaskModel> addTask(String title) async {
    final response = await _client.dio.post<Map<String, dynamic>>(
      '/todos/add',
      data: {'todo': title, 'completed': false, 'userId': 5},
    );
    return TaskDto.fromJson(response.data!);
  }
}
