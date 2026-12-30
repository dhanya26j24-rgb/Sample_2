import '../models/schedule_item.dart';

class ScheduleService {
  List<ScheduleItem> getDefaultItems() {
    return const [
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
}
