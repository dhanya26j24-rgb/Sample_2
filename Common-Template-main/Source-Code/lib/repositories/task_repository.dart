import '../models/task_item.dart';
import '../storage/local_storage_service.dart';

class TaskRepository {
  static const String _storageKey = 'scheduva_tasks';
  final LocalStorageService _storage;

  TaskRepository({LocalStorageService? storage})
      : _storage = storage ?? LocalStorageService();

  Future<List<TaskItem>> loadTasks() async {
    final raw = await _storage.readStringList(_storageKey);
    return raw.map(TaskItem.fromJson).toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
  }

  Future<void> saveTasks(List<TaskItem> tasks) async {
    final encoded = tasks.map((t) => t.toJson()).toList();
    await _storage.writeStringList(_storageKey, encoded);
  }
}
