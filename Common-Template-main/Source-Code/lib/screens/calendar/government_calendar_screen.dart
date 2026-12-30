import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../models/calendar_event.dart';
import '../../routing/app_router.dart';
import '../../services/calendar_service.dart';

class GovernmentCalendarScreen extends StatefulWidget {
  const GovernmentCalendarScreen({super.key});

  @override
  State<GovernmentCalendarScreen> createState() =>
      _GovernmentCalendarScreenState();
}

class _GovernmentCalendarScreenState extends State<GovernmentCalendarScreen> {
  final List<CalendarEvent> _allEvents = CalendarService().getEvents();
  DateTime _focusedMonth = DateTime(2027, 1, 1);
  DateTime? _selectedDay;

  Color _typeColor(CalendarEventType type) {
    switch (type) {
      case CalendarEventType.opening:
        return const Color(0xFF1E8E3E);
      case CalendarEventType.closing:
        return const Color(0xFFD93025);
      case CalendarEventType.renewal:
        return const Color(0xFFF29900);
      case CalendarEventType.milestone:
        return AppColors.lightBlue;
    }
  }

  String _typeLabel(CalendarEventType type) {
    switch (type) {
      case CalendarEventType.opening:
        return 'Opening';
      case CalendarEventType.closing:
        return 'Closing';
      case CalendarEventType.renewal:
        return 'Renewal';
      case CalendarEventType.milestone:
        return 'Milestone';
    }
  }

  void _changeMonth(int delta) {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + delta);
      _selectedDay = null;
    });
  }

  List<CalendarEvent> _eventsForDay(DateTime day) {
    return _allEvents.where((event) {
      return event.date.year == day.year &&
          event.date.month == day.month &&
          event.date.day == day.day;
    }).toList();
  }

  List<CalendarEvent> _eventsForMonth() {
    return _allEvents.where((event) {
      return event.date.year == _focusedMonth.year &&
          event.date.month == _focusedMonth.month;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final monthLabel = DateFormat('MMMM yyyy').format(_focusedMonth);
    final daysInMonth = DateUtils.getDaysInMonth(
      _focusedMonth.year,
      _focusedMonth.month,
    );
    final firstWeekday =
        DateTime(_focusedMonth.year, _focusedMonth.month, 1).weekday % 7;
    final visibleEvents = _selectedDay != null
        ? _eventsForDay(_selectedDay!)
        : _eventsForMonth();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Government Calendar'),
        actions: [
          IconButton(
            icon: const Icon(Icons.event_note_outlined),
            tooltip: 'My Events',
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.personalEvents);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chevron_left),
                          onPressed: () => _changeMonth(-1),
                        ),
                        Text(monthLabel, style: theme.textTheme.titleLarge),
                        IconButton(
                          icon: const Icon(Icons.chevron_right),
                          onPressed: () => _changeMonth(1),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _WeekdayLabel('S'),
                        _WeekdayLabel('M'),
                        _WeekdayLabel('T'),
                        _WeekdayLabel('W'),
                        _WeekdayLabel('T'),
                        _WeekdayLabel('F'),
                        _WeekdayLabel('S'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: firstWeekday + daysInMonth,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 7,
                            mainAxisSpacing: 4,
                            crossAxisSpacing: 4,
                          ),
                      itemBuilder: (context, index) {
                        if (index < firstWeekday) {
                          return const SizedBox.shrink();
                        }
                        final dayNum = index - firstWeekday + 1;
                        final day = DateTime(
                          _focusedMonth.year,
                          _focusedMonth.month,
                          dayNum,
                        );
                        final dayEvents = _eventsForDay(day);
                        final isSelected =
                            _selectedDay != null &&
                            _selectedDay!.year == day.year &&
                            _selectedDay!.month == day.month &&
                            _selectedDay!.day == day.day;

                        return InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => setState(() => _selectedDay = day),
                          child: Container(
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.navyBlue
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '$dayNum',
                                  style: TextStyle(
                                    fontWeight:
                                        isSelected || dayEvents.isNotEmpty
                                        ? FontWeight.w700
                                        : FontWeight.w400,
                                    color: isSelected
                                        ? AppColors.white
                                        : AppColors.textPrimary,
                                  ),
                                ),
                                if (dayEvents.isNotEmpty)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 2),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: dayEvents.take(3).map((e) {
                                        return Container(
                                          width: 5,
                                          height: 5,
                                          margin: const EdgeInsets.symmetric(
                                            horizontal: 1,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? AppColors.white
                                                : _typeColor(e.type),
                                            shape: BoxShape.circle,
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: CalendarEventType.values.map((type) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: _typeColor(type),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(_typeLabel(type), style: theme.textTheme.bodySmall),
                  ],
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text(
              _selectedDay != null
                  ? 'Events on ${DateFormat('MMM d, yyyy').format(_selectedDay!)}'
                  : 'Events in $monthLabel',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (visibleEvents.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'No scheme events scheduled for this selection.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              )
            else
              ...visibleEvents.map((event) {
                final color = _typeColor(event.type);
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Container(
                      width: 10,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    title: Text(
                      event.title,
                      style: theme.textTheme.titleMedium,
                    ),
                    subtitle: Text(
                      '${event.schemeName} • ${DateFormat('MMM d').format(event.date)}\n${event.description}',
                    ),
                    isThreeLine: event.description.isNotEmpty,
                    trailing: Chip(
                      label: Text(_typeLabel(event.type)),
                      backgroundColor: color.withValues(alpha: 0.14),
                      side: BorderSide.none,
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _WeekdayLabel extends StatelessWidget {
  final String text;

  const _WeekdayLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
