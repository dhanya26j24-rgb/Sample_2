import '../models/personal_event.dart';
import '../storage/local_storage_service.dart';

class PersonalEventRepository {
  static const String _storageKey = 'scheduva_personal_events';
  final LocalStorageService _storage;

  PersonalEventRepository({LocalStorageService? storage})
      : _storage = storage ?? LocalStorageService();

  Future<List<PersonalEvent>> loadEvents() async {
    final raw = await _storage.readStringList(_storageKey);
    return raw.map(PersonalEvent.fromJson).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  Future<void> saveEvents(List<PersonalEvent> events) async {
    final encoded = events.map((e) => e.toJson()).toList();
    await _storage.writeStringList(_storageKey, encoded);
  }
}
