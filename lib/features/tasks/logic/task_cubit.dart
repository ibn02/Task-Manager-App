import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/features/tasks/models/task_model.dart';

class TaskCubit extends Cubit<List<TaskModel>> {
  TaskCubit() : super([]);
  int _nextId = 1;

  void addTask(String title) {
    final task = TaskModel(id: _nextId, title: title);
    _nextId++;

    emit([...state, task]);
  }

  void deleteTask(int id) {
    final updatedTasks = state.where((task) => task.id != id).toList();
    emit(updatedTasks);
  }

  void toggleTask(int id) {
    final updatedTasks = state.map((task) {
      if (task.id == id) {
        return task.copyWith(isCompleted: !task.isCompleted);
      }

      return task;
    }).toList();

    emit(updatedTasks);
  }
}
