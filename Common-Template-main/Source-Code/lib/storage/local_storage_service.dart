import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String scheduleItemsKey = 'scheduva_schedule_items';

  Future<List<String>> readStringList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key) ?? const [];
  }

  Future<bool> writeStringList(String key, List<String> values) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setStringList(key, values);
  }
}
