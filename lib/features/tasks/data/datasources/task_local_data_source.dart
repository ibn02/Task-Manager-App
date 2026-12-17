import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager_app/features/tasks/data/models/task_dto.dart';
import 'package:task_manager_app/features/tasks/domin/entity/task_model.dart';

class TaskLocalDataSource {
  TaskLocalDataSource(this._prefs);

  final SharedPreferences _prefs;
  static const _key = 'CACHED_TASKS';

  static const _deletedKey = 'DELETED_TASK_IDS';

  // حفظ المهام
  Future<void> saveTasks(List<TaskModel> tasks) async {
    final encoded = jsonEncode(tasks.map(TaskDto.toJson).toList());
    await _prefs.setString(_key, encoded);
  }

  Future<void> saveDeletedIds(Set<int> ids) =>
      _prefs.setStringList(_deletedKey, ids.map((e) => e.toString()).toList());

  Set<int> getDeletedIds() {
    final list = _prefs.getStringList(_deletedKey) ?? [];
    return list.map(int.tryParse).whereType<int>().toSet();
  }

  List<TaskModel> getTasks() {
    final raw = _prefs.getString(_key);
    if (raw == null) return [];
    try {
      final list = jsonDecode(raw) as List;
      return list
          .map((e) => TaskDto.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      _prefs.remove(_key); // كاش تالف، نمسحه
      return [];
    }
  }
}
