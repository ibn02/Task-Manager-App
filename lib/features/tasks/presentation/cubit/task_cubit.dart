import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_filter.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/add_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_tasks.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit(this._getTasks, this._addTask) : super(const TaskState());

  final AddTask _addTask;

  final GetTasks _getTasks;
  int _nextId = 1;

  // جلب المهام من الـ API
  Future<void> loadTasks() async {
    emit(state.copyWith(status: TaskStatus.loading));

    try {
      final tasks = await _getTasks();

      // عشان المهام الجديدة ما تاخد id مكرر
      for (final task in tasks) {
        if (task.id >= _nextId) _nextId = task.id + 1;
      }

      emit(state.copyWith(status: TaskStatus.success, tasks: tasks));
    } on TaskException catch (e) {
      emit(state.copyWith(status: TaskStatus.failure, errorMessage: e.message));
    }
  }

  // ترجع null عند النجاح، أو رسالة الخطأ
  Future<String?> addTask(String title) async {
    try {
      final created = await _addTask(title.trim());
      // الـ API تجريبي وممكن يكرر الـ id، فبنستخدم id محلي
      final task = TaskModel(id: _nextId++, title: created.title);
      emit(state.copyWith(tasks: [task, ...state.tasks]));
      return null;
    } on TaskException catch (e) {
      return e.message;
    }
  }

  void deleteTask(int id) {
    final tasks = state.tasks.where((task) => task.id != id).toList();
    emit(state.copyWith(tasks: tasks));
  }

  void toggleTask(int id) {
    final tasks = state.tasks.map((task) {
      return task.id == id
          ? task.copyWith(isCompleted: !task.isCompleted)
          : task;
    }).toList();
    emit(state.copyWith(tasks: tasks));
  }

  void completeAll() {
    final updated = state.tasks.map((task) {
      return task.copyWith(isCompleted: true);
    }).toList();
    emit(state.copyWith(tasks: updated));
  }

  void unCompleteAll() {
    final updated = state.tasks.map((task) {
      return task.copyWith(isCompleted: false);
    }).toList();
    emit(state.copyWith(tasks: updated));
  }

  void changeFilter(TaskFilter filter) => emit(state.copyWith(filter: filter));

  void search(String query) => emit(state.copyWith(query: query));

  // يمسح البحث ويرجع الفلتر إلى All
  void clearSearch() => emit(state.copyWith(query: '', filter: TaskFilter.all));
}
