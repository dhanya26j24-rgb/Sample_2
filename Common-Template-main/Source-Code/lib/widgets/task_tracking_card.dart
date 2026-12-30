import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../core/theme/app_theme.dart';
import '../models/task_item.dart';

class TaskTrackingCard extends StatelessWidget {
  final List<TaskItem> tasks;

  const TaskTrackingCard({
    super.key,
    required this.tasks,
  });

  bool _isOverdue(TaskItem task, DateTime today) {
    if (task.status == TaskStatus.completed) return false;
    final dueDay = DateTime(task.dueDate.year, task.dueDate.month, task.dueDate.day);
    return dueDay.isBefore(today);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final completedCount =
        tasks.where((t) => t.status == TaskStatus.completed).length;
    final overdueCount = tasks.where((t) => _isOverdue(t, today)).length;
    final pendingCount = tasks.length - completedCount - overdueCount;
    final ratio = tasks.isEmpty ? 0.0 : completedCount / tasks.length;
    final percentage = (ratio * 100).round();

    final upcoming = tasks
        .where((t) => t.status != TaskStatus.completed && !_isOverdue(t, today))
        .take(2)
        .toList();

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Task Completion', style: theme.textTheme.titleMedium),
                Text(
                  '$percentage%',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: AppColors.navyBlue,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 8,
                backgroundColor: AppColors.lightBlueSurface,
                color: percentage == 100
                    ? const Color(0xFF1E8E3E)
                    : AppColors.navyBlue,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatusCount(
                  label: 'Pending',
                  count: pendingCount,
                  color: const Color(0xFFF29900),
                ),
                _StatusCount(
                  label: 'Completed',
                  count: completedCount,
                  color: const Color(0xFF1E8E3E),
                ),
                _StatusCount(
                  label: 'Overdue',
                  count: overdueCount,
                  color: const Color(0xFFD93025),
                ),
              ],
            ),
            if (upcoming.isNotEmpty) ...[
              const Divider(height: 20),
              Text(
                'Upcoming Deadlines',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: AppColors.navyBlue,
                ),
              ),
              const SizedBox(height: 6),
              ...upcoming.map(
                (t) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          t.name,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                      Text(
                        DateFormat('MMM d').format(t.dueDate),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppColors.navyBlue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusCount extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _StatusCount({
    required this.label,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$count',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
