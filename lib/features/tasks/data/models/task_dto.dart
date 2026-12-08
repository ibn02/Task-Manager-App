import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class TaskDto {
  static TaskModel fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int,
      title: json['todo'] as String,
      isCompleted: json['completed'] as bool,
    );
  }
}