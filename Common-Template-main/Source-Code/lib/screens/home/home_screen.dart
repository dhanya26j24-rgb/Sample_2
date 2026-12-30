import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_constants.dart';
import '../../models/schedule_item.dart';
import '../../widgets/schedule_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<ScheduleItem> _items = [
    const ScheduleItem(
      id: '1',
      title: 'Morning Standup',
      time: '09:00 AM',
      category: 'Work',
    ),
    const ScheduleItem(
      id: '2',
      title: 'Deep Focus Session',
      time: '10:30 AM',
      category: 'Productivity',
    ),
    const ScheduleItem(
      id: '3',
      title: 'Lunch Break',
      time: '01:00 PM',
      category: 'Personal',
    ),
    const ScheduleItem(
      id: '4',
      title: 'Evening Review & Plan Tomorrow',
      time: '06:00 PM',
      category: 'Planning',
    ),
  ];

  void _toggleItem(String id) {
    setState(() {
      final index = _items.indexWhere((item) => item.id == id);
      if (index != -1) {
        _items[index] = _items[index].copyWith(
          isCompleted: !_items[index].isCompleted,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final today = DateFormat('EEEE, MMMM d').format(DateTime.now());
    final completedCount = _items.where((item) => item.isCompleted).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined),
            tooltip: 'Calendar',
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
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
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Today's Progress",
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$completedCount of ${_items.length} tasks completed',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colorScheme.onPrimaryContainer
                                .withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  CircularProgressIndicator(
                    value: _items.isEmpty ? 0 : completedCount / _items.length,
                    backgroundColor:
                        colorScheme.onPrimaryContainer.withValues(alpha: 0.15),
                    color: colorScheme.primary,
                    strokeWidth: 6,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Upcoming Schedule',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ..._items.map(
              (item) => ScheduleCard(
                item: item,
                onToggle: () => _toggleItem(item.id),
              ),
            ),
          ],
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
