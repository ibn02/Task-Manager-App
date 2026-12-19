class TaskModel {
  final int id;
  final String title;
  final bool isCompleted;
  final String?
  imageUrl; // جديد: رابط الصورة (null للمهام اللي يضيفها المستخدم)

  const TaskModel({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.imageUrl,
  });

  TaskModel copyWith({
    int? id,
    String? title,
    bool? isCompleted,
    String? imageUrl,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
