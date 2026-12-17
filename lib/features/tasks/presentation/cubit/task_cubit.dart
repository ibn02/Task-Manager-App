import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager_app/features/tasks/domin/contracts/task_repository.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_filter.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/add_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/cache_deleted_ids.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/cache_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_chached_task.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_deleted_ids.dart';
import 'package:task_manager_app/features/tasks/domin/usecases/get_tasks.dart';
import 'package:task_manager_app/features/tasks/presentation/cubit/task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit(
    this._getTasks,
    this._addTask,
    this._getCachedTasks,
    this._cacheTasks,
    this._getDeletedIds,
    this._cacheDeletedIds,
  ) : super(const TaskState());

  final GetTasks _getTasks;
  final AddTask _addTask;
  final GetCachedTasks _getCachedTasks;
  final CacheTasks _cacheTasks;
  final GetDeletedIds _getDeletedIds;
  final CacheDeletedIds _cacheDeletedIds;
  Set<int> _deletedIds = {};

  int _nextId = 1000; // أعلى من ids الـ API عشان ما يتعارضوا
  bool _isLoading = false;

  // جلب المهام: الكاش أولاً ثم الجديد فقط من الـ API
  Future<void> loadTasks() async {
    if (_isLoading) return; // منع الاستدعاء المتزامن
    _isLoading = true;

    try {
      _deletedIds = await _getDeletedIds();

      // 1) اعرض الكاش فوراً
      final cached = await _getCachedTasks();
      if (cached.isNotEmpty) {
        _syncNextId(cached);
        emit(state.copyWith(status: TaskStatus.success, tasks: cached));
      } else {
        emit(state.copyWith(status: TaskStatus.loading));
      }

      // 2) جيب من الـ API وخد الجديد بس
      try {
        final fresh = await _getTasks();
        final newTasks = _onlyNew(fresh, cached);

        if (newTasks.isNotEmpty || cached.isEmpty) {
          final updated = [...cached, ...newTasks];
          _syncNextId(updated);
          emit(state.copyWith(status: TaskStatus.success, tasks: updated));
          await _cacheTasks(updated); // نحفظ بس لو في جديد
        }
      } on TaskException catch (e) {
        if (cached.isEmpty) {
          emit(
            state.copyWith(status: TaskStatus.failure, errorMessage: e.message),
          );
        }
      }
    } finally {
      _isLoading = false;
    }
  }

  // يرجّع بس المهام اللي ما موجودة في الكاش (حسب الـ id)
  List<TaskModel> _onlyNew(List<TaskModel> fresh, List<TaskModel> cached) {
    final cachedIds = cached.map((t) => t.id).toSet();
    return fresh
        .where((t) => !cachedIds.contains(t.id) && !_deletedIds.contains(t.id))
        .toList();
  }

  // الإضافة محلية فورية، والإرسال للـ API محاولة في الخلفية
  Future<String?> addTask(String title) async {
    final cleanTitle = title.trim();

    final task = TaskModel(id: _nextId++, title: cleanTitle);
    _update([task, ...state.tasks]); // emit + حفظ في الكاش

    // إرسال للـ API بدون انتظار، والفشل (لا إنترنت) ما يهم
    _addTask(cleanTitle).catchError((_) => task);

    return null;
  }

  void deleteTask(int id) {
    _deletedIds.add(id);
    _cacheDeletedIds(_deletedIds); // نتذكر إنها اتحذفت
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

  void changeFilter(TaskFilter filter) => emit(state.copyWith(filter: filter));

  void search(String query) => emit(state.copyWith(query: query));

  // يمسح البحث ويرجع الفلتر إلى All
  void clearSearch() => emit(state.copyWith(query: '', filter: TaskFilter.all));
}
