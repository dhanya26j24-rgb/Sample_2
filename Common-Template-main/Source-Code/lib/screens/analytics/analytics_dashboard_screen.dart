import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/task_item.dart';
import '../../repositories/task_repository.dart';
import '../../services/calendar_service.dart';
import '../../storage/local_storage_service.dart';

class AnalyticsDashboardScreen extends StatefulWidget {
  const AnalyticsDashboardScreen({super.key});

  @override
  State<AnalyticsDashboardScreen> createState() =>
      _AnalyticsDashboardScreenState();
}

class _AnalyticsDashboardScreenState extends State<AnalyticsDashboardScreen> {
  final _storage = LocalStorageService();
  final _taskRepo = TaskRepository();

  int _savedSchemes = 0;
  int _completedTasks = 0;
  int _pendingTasks = 0;
  int _upcomingDeadlines = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMetrics();
  }

  Future<void> _loadMetrics() async {
    final favs = await _storage.readStringList('scheduva_favourite_schemes');
    final tasks = await _taskRepo.loadTasks();
    final events = CalendarService().getEvents();

    final completed = tasks
        .where((t) => t.status == TaskStatus.completed)
        .length;
    final pending = tasks.length - completed;

    if (!mounted) return;
    setState(() {
      _savedSchemes = favs.length;
      _completedTasks = completed;
      _pendingTasks = pending;
      _upcomingDeadlines = events.length;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalTasks = _completedTasks + _pendingTasks;
    final ratio = totalTasks == 0 ? 0.0 : _completedTasks / totalTasks;
    final percent = (ratio * 100).round();

    final maxBar = [
      _savedSchemes,
      _completedTasks,
      _pendingTasks,
      _upcomingDeadlines,
      1,
    ].reduce((a, b) => a > b ? a : b);

    return Scaffold(
      appBar: AppBar(title: const Text('Analytics Dashboard')),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Text('Your Overview', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: [
                      _MetricCard(
                        label: 'Saved Schemes',
                        value: _savedSchemes,
                        icon: Icons.bookmark_outline,
                        color: AppColors.navyBlue,
                      ),
                      _MetricCard(
                        label: 'Completed Tasks',
                        value: _completedTasks,
                        icon: Icons.check_circle_outline,
                        color: const Color(0xFF1E8E3E),
                      ),
                      _MetricCard(
                        label: 'Pending Tasks',
                        value: _pendingTasks,
                        icon: Icons.pending_actions_outlined,
                        color: const Color(0xFFF29900),
                      ),
                      _MetricCard(
                        label: 'Upcoming Deadlines',
                        value: _upcomingDeadlines,
                        icon: Icons.event_outlined,
                        color: AppColors.lightBlue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Task Completion Progress',
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                '$percent%',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: AppColors.navyBlue,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: ratio,
                              minHeight: 10,
                              backgroundColor: AppColors.lightBlueSurface,
                              color: AppColors.navyBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Activity Summary Chart',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: 150,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                _ChartBar(
                                  label: 'Saved',
                                  value: _savedSchemes,
                                  maxValue: maxBar,
                                  color: AppColors.navyBlue,
                                ),
                                _ChartBar(
                                  label: 'Done',
                                  value: _completedTasks,
                                  maxValue: maxBar,
                                  color: const Color(0xFF1E8E3E),
                                ),
                                _ChartBar(
                                  label: 'Pending',
                                  value: _pendingTasks,
                                  maxValue: maxBar,
                                  color: const Color(0xFFF29900),
                                ),
                                _ChartBar(
                                  label: 'Deadlines',
                                  value: _upcomingDeadlines,
                                  maxValue: maxBar,
                                  color: AppColors.lightBlue,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final int value;
  final IconData icon;
  final Color color;

  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: color, size: 22),
            Text(
              '$value',
              style: TextStyle(
                fontSize: 26,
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
        ),
      ),
    );
  }
}

class _ChartBar extends StatelessWidget {
  final String label;
  final int value;
  final int maxValue;
  final Color color;

  const _ChartBar({
    required this.label,
    required this.value,
    required this.maxValue,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final heightFactor = value == 0 ? 0.05 : (value / maxValue).clamp(0.1, 1.0);
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          '$value',
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Container(
          width: 34,
          height: 96 * heightFactor,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
