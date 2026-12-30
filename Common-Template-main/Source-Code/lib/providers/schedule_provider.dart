import 'package:flutter/foundation.dart';

import '../models/schedule_item.dart';
import '../repositories/schedule_repository.dart';

class ScheduleProvider extends ChangeNotifier {
  final ScheduleRepository _repository;
  List<ScheduleItem> _items = const [];
  bool _isLoaded = false;

  ScheduleProvider({ScheduleRepository? repository})
      : _repository = repository ?? ScheduleRepository() {
    _items = const [
      ScheduleItem(
        id: '1',
        title: 'Morning Standup',
        time: '09:00 AM',
        category: 'Work',
      ),
      ScheduleItem(
        id: '2',
        title: 'Deep Focus Session',
        time: '10:30 AM',
        category: 'Productivity',
      ),
      ScheduleItem(
        id: '3',
        title: 'Lunch Break',
        time: '01:00 PM',
        category: 'Personal',
      ),
      ScheduleItem(
        id: '4',
        title: 'Evening Review & Plan Tomorrow',
        time: '06:00 PM',
        category: 'Planning',
      ),
    ];
  }

  List<ScheduleItem> get items => List.unmodifiable(_items);
  bool get isLoaded => _isLoaded;
  int get completedCount => _items.where((item) => item.isCompleted).length;

  Future<void> load() async {
    _items = await _repository.loadItems();
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> toggleItem(String id) async {
    final updated = _items.map((item) {
      if (item.id == id) {
        return item.copyWith(isCompleted: !item.isCompleted);
      }
      return item;
    }).toList();
    _items = updated;
    notifyListeners();
    await _repository.saveItems(_items);
  }

  Future<void> addItem(ScheduleItem item) async {
    _items = [..._items, item];
    notifyListeners();
    await _repository.saveItems(_items);
  }

  Future<void> removeItem(String id) async {
    _items = _items.where((item) => item.id != id).toList();
    notifyListeners();
    await _repository.saveItems(_items);
  }
}
