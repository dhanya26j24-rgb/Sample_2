import '../models/app_notification.dart';

class NotificationService {
  List<AppNotification> getInitialNotifications() {
    return [
      AppNotification(
        id: 'n-1',
        title: 'Scheme Deadline Approaching',
        message:
            'Digital Citizen Scholarship closes on March 31, 2027. Verify your documents early.',
        type: NotificationType.schemeDeadline,
        timestamp: DateTime(2027, 1, 15, 9, 0),
      ),
      AppNotification(
        id: 'n-2',
        title: 'Upcoming Calendar Event',
        message:
            'Renewal Window for Senior Citizen Welfare Scheme opens on January 20, 2027.',
        type: NotificationType.calendarEvent,
        timestamp: DateTime(2027, 1, 14, 10, 30),
      ),
      AppNotification(
        id: 'n-3',
        title: 'Pending Task Reminder',
        message: 'You have pending tasks in My Tasks awaiting completion.',
        type: NotificationType.pendingTask,
        timestamp: DateTime(2027, 1, 13, 18, 0),
        isRead: true,
      ),
    ];
  }
}
