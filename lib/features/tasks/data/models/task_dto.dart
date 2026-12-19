import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class TaskDto {
  // من رد الـ API (recipes). لو JSON خاص بك: title بدل name
  static TaskModel fromApi(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int,
      title: json['name'] as String,
      imageUrl: json['image'] as String?,
    );
  }

  // من الكاش المحلي
  static TaskModel fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as int,
      title: json['todo'] as String,
      isCompleted: json['completed'] as bool? ?? false,
      imageUrl: json['image'] as String?,
    );
  }

  // للكاش المحلي
  static Map<String, dynamic> toJson(TaskModel task) => {
    'id': task.id,
    'todo': task.title,
    'completed': task.isCompleted,
    'image': task.imageUrl, // ضروري عشان الصورة تفضل بعد إعادة الفتح
  };
}
