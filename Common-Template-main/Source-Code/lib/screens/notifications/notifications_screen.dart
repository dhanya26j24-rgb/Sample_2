import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../models/app_notification.dart';
import '../../services/notification_service.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<AppNotification> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = NotificationService().getInitialNotifications();
  }

  void _markAsRead(String id) {
    setState(() {
      _notifications = _notifications
          .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
          .toList();
    });
  }

  void _markAllRead() {
    setState(() {
      _notifications = _notifications
          .map((n) => n.copyWith(isRead: true))
          .toList();
    });
  }

  void _delete(String id) {
    setState(() {
      _notifications = _notifications.where((n) => n.id != id).toList();
    });
  }

  IconData _iconFor(NotificationType type) {
    switch (type) {
      case NotificationType.schemeDeadline:
        return Icons.policy_outlined;
      case NotificationType.calendarEvent:
        return Icons.event_outlined;
      case NotificationType.pendingTask:
        return Icons.task_alt_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasUnread = _notifications.any((n) => !n.isRead);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (hasUnread)
            TextButton(
              onPressed: _markAllRead,
              child: const Text(
                'Mark all read',
                style: TextStyle(color: AppColors.white),
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: _notifications.isEmpty
            ? Center(
                child: Text(
                  'No notifications.',
                  style: theme.textTheme.bodyMedium,
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _notifications.length,
                itemBuilder: (context, index) {
                  final item = _notifications[index];
                  return Card(
                    color: item.isRead
                        ? AppColors.white
                        : AppColors.lightBlueSurface,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      onTap: () => _markAsRead(item.id),
                      leading: CircleAvatar(
                        backgroundColor: item.isRead
                            ? AppColors.lightBlueSurface
                            : AppColors.navyBlue,
                        child: Icon(
                          _iconFor(item.type),
                          size: 20,
                          color: item.isRead
                              ? AppColors.navyBlue
                              : AppColors.white,
                        ),
                      ),
                      title: Text(
                        item.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: item.isRead
                              ? FontWeight.w500
                              : FontWeight.w700,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.message),
                            const SizedBox(height: 4),
                            Text(
                              DateFormat('MMM d, h:mm a')
                                  .format(item.timestamp),
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Color(0xFFD93025),
                        ),
                        tooltip: 'Delete',
                        onPressed: () => _delete(item.id),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
