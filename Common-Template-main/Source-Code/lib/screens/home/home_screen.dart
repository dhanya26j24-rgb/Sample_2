import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_constants.dart';
import '../../providers/schedule_provider.dart';
import '../../routing/app_router.dart';
import '../../widgets/progress_summary_card.dart';
import '../../widgets/schedule_card.dart';

class HomeScreen extends StatelessWidget {
  final ScheduleProvider provider;

  const HomeScreen({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final today = DateFormat('EEEE, MMMM d').format(DateTime.now());

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Notifications',
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.notifications);
            },
          ),
          IconButton(
            icon: const Icon(Icons.task_alt_outlined),
            tooltip: 'My Tasks',
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.myTasks);
            },
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined),
            tooltip: 'Calendar',
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.calendar);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: provider,
          builder: (context, _) {
            final items = provider.items;

            return ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  today,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppConstants.appTagline,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                ProgressSummaryCard(
                  completedCount: provider.completedCount,
                  totalCount: items.length,
                ),
                const SizedBox(height: 24),
                Text(
                  'Upcoming Schedule',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                ...items.map(
                  (item) => ScheduleCard(
                    item: item,
                    onToggle: () => provider.toggleItem(item.id),
                  ),
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Add schedule item coming in the next phase!'),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Task'),
      ),
    );
  }
}
