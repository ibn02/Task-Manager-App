import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class TaskDto {
  static TaskModel fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int,
      title: json['todo'] as String,
      isCompleted: json['completed'] as bool? ?? false,
    );
  }

  static Map<String, dynamic> toJson(TaskModel task) => {
        'id': task.id,
        'todo': task.title,
        'completed': task.isCompleted,
      };
}