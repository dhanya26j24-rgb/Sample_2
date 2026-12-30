import '../models/schedule_item.dart';
import '../services/schedule_service.dart';
import '../storage/local_storage_service.dart';

class ScheduleRepository {
  final LocalStorageService _storage;
  final ScheduleService _service;

  ScheduleRepository({
    LocalStorageService? storage,
    ScheduleService? service,
  })  : _storage = storage ?? LocalStorageService(),
        _service = service ?? ScheduleService();

  Future<List<ScheduleItem>> loadItems() async {
    final raw = await _storage.readStringList(
      LocalStorageService.scheduleItemsKey,
    );
    if (raw.isEmpty) {
      return _service.getDefaultItems();
    }
    return raw.map(ScheduleItem.fromJson).toList();
  }

  Future<void> saveItems(List<ScheduleItem> items) async {
    final encoded = items.map((item) => item.toJson()).toList();
    await _storage.writeStringList(
      LocalStorageService.scheduleItemsKey,
      encoded,
    );
  }
}
