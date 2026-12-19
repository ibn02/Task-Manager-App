import 'dart:math';

import 'package:task_manager_app/core/network/api_client.dart';
import 'package:task_manager_app/features/tasks/data/models/task_dto.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class TaskRemoteDataSource {
  TaskRemoteDataSource(this._client);
  final ApiClient _client;

  final _random = Random();

  // نجيب دفعة من 10 وصفات من موضع عشوائي (الاسم + الصورة)
  Future<List<TaskModel>> getTasks() async {
    final response = await _client.dio.get<Map<String, dynamic>>(
      '/recipes',
      queryParameters: {
        'limit': 10,
        'skip': _random.nextInt(90), // الإجمالي 100، فالدفعة تفضل جوه المدى
        'select': 'name,image',
      },
    );
    final list = response.data!['recipes'] as List;

    return list
        .map((item) => TaskDto.fromApi(item as Map<String, dynamic>))
        .toList();
  }

  // رد /todos/add شكله todo، فنقراه بـ fromJson
  Future<TaskModel> addTask(String title) async {
    final response = await _client.dio.post<Map<String, dynamic>>(
      '/todos/add',
      data: {'todo': title, 'completed': false, 'userId': 5},
    );
    return TaskDto.fromJson(response.data!);
  }
}
