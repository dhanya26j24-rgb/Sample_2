import 'dart:convert';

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

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'time': time,
      'category': category,
      'isCompleted': isCompleted,
    };
  }

  factory ScheduleItem.fromMap(Map<String, dynamic> map) {
    return ScheduleItem(
      id: map['id'] as String,
      title: map['title'] as String,
      time: map['time'] as String,
      category: (map['category'] as String?) ?? 'General',
      isCompleted: (map['isCompleted'] as bool?) ?? false,
    );
  }

  String toJson() => jsonEncode(toMap());

  factory ScheduleItem.fromJson(String source) =>
      ScheduleItem.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
