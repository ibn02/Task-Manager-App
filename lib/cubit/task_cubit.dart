import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/models/task_model.dart';

class TaskCubit extends Cubit<List<TaskModel>> {
  TaskCubit() : super([]);
  int _nextId = 1;

  void addTask(String title) {
    final task = TaskModel(id: _nextId, title: title);
    _nextId++;

    emit([...state, task]);
  }

  void deleteTask(int id) {
    final updateTasks = state.where((task) => task.id != id).toList();
    emit(updateTasks);
  }
  void toggleTask(int id){
    final updateTasks = state.map((task){
      if (task.id == id) {
        return task.copyWith(is_completed: !task.is_completed);
      }
      return task;
    }).toList();
    emit(updateTasks);
    
  }
}
