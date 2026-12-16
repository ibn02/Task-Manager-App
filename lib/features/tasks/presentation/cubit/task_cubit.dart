import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_filter.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/add_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/cache_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_chached_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_tasks.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit(
    this._getTasks,
    this._addTask,
    this._getCachedTasks,
    this._cacheTasks,
  ) : super(const TaskState());

  final GetTasks _getTasks;
  final AddTask _addTask;
  final GetCachedTasks _getCachedTasks;
  final CacheTasks _cacheTasks;

  int _nextId = 1;

  // جلب المهام: الكاش أولاً ثم التحديث من الـ API
  Future<void> loadTasks() async {
    // 1) اعرض الكاش فوراً لو موجود
    final cached = await _getCachedTasks();
    if (cached.isNotEmpty) {
      _syncNextId(cached);
      emit(state.copyWith(status: TaskStatus.success, tasks: cached));
    } else {
      emit(state.copyWith(status: TaskStatus.loading));
    }

    // 2) حدّث من الـ API
    try {
      final fresh = await _getTasks();
      final merged = _mergeWithLocal(fresh, cached);
      // عشان المهام الجديدة ما تاخد id مكرر
      _syncNextId(merged);

      emit(state.copyWith(status: TaskStatus.success, tasks: merged));
      await _cacheTasks(merged); // تحديث الكاش
    } on TaskException catch (e) {
      // لو في كاش معروض نخليه ولا نكسر الشاشة
      if (cached.isEmpty) {
        emit(state.copyWith(
          status: TaskStatus.failure,
          errorMessage: e.message,
        ));
      }
    }
  }

  // ترجع null عند النجاح، أو رسالة الخطأ
  Future<String?> addTask(String title) async {
    try {
      final created = await _addTask(title.trim());
      // الـ API تجريبي وممكن يكرر الـ id، فبنستخدم id محلي
      final task = TaskModel(id: _nextId++, title: created.title);
      _update([task, ...state.tasks]); // emit + حفظ في الكاش
      return null;
    } on TaskException catch (e) {
      return e.message;
    }
  }

  void deleteTask(int id) {
    _update(state.tasks.where((task) => task.id != id).toList());
  }

  void toggleTask(int id) {
    _update(
      state.tasks.map((task) {
        return task.id == id
            ? task.copyWith(isCompleted: !task.isCompleted)
            : task;
      }).toList(),
    );
  }

  void completeAll() {
    _update(state.tasks.map((t) => t.copyWith(isCompleted: true)).toList());
  }

  void unCompleteAll() {
    _update(state.tasks.map((t) => t.copyWith(isCompleted: false)).toList());
  }

  // emit + حفظ في الكاش في مكان واحد
  void _update(List<TaskModel> tasks) {
    emit(state.copyWith(tasks: tasks));
    _cacheTasks(tasks);
  }

  void _syncNextId(List<TaskModel> tasks) {
    for (final task in tasks) {
      if (task.id >= _nextId) _nextId = task.id + 1;
    }
  }

  // الكاش يغلب على الـ API لنفس الـ id (عشان تعديلات المستخدم ما تضيع)
  List<TaskModel> _mergeWithLocal(
    List<TaskModel> fresh,
    List<TaskModel> cached,
  ) {
    final cachedById = {for (final t in cached) t.id: t};
    final freshIds = fresh.map((t) => t.id).toSet();
    final localOnly = cached.where((t) => !freshIds.contains(t.id));
    final freshUpdated = fresh.map((t) => cachedById[t.id] ?? t);
    return [...localOnly, ...freshUpdated];
  }

  void changeFilter(TaskFilter filter) => emit(state.copyWith(filter: filter));

  void search(String query) => emit(state.copyWith(query: query));

  // يمسح البحث ويرجع الفلتر إلى All
  void clearSearch() => emit(state.copyWith(query: '', filter: TaskFilter.all));
}