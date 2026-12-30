class ScheduleItem {
  final String id;
  final String title;
  final String time;
  final String category;
  final bool isCompleted;

  const ScheduleItem({
    required this.id,
    required this.title,
    required this.time,
    this.category = 'General',
    this.isCompleted = false,
  });

  ScheduleItem copyWith({
    String? id,
    String? title,
    String? time,
    String? category,
    bool? isCompleted,
  }) {
    return ScheduleItem(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      category: category ?? this.category,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
