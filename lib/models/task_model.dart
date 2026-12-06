class TaskModel {
  final int id;
  final String title;
  final bool is_completed;

  const TaskModel({
    required this.id,
    required this.title,
    this.is_completed = false,
  });
  TaskModel copyWith({int? id, String? title, bool? is_completed}) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      is_completed: is_completed ?? this.is_completed,
    );
  }
}
