import 'dart:convert';

class PersonalEvent {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String time;
  final String category;

  const PersonalEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.category,
  });

  PersonalEvent copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? date,
    String? time,
    String? category,
  }) {
    return PersonalEvent(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      date: date ?? this.date,
      time: time ?? this.time,
      category: category ?? this.category,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'time': time,
      'category': category,
    };
  }

  factory PersonalEvent.fromMap(Map<String, dynamic> map) {
    return PersonalEvent(
      id: map['id'] as String,
      title: map['title'] as String,
      description: (map['description'] as String?) ?? '',
      date: DateTime.parse(map['date'] as String),
      time: (map['time'] as String?) ?? '',
      category: (map['category'] as String?) ?? 'Personal',
    );
  }

  String toJson() => jsonEncode(toMap());

  factory PersonalEvent.fromJson(String source) =>
      PersonalEvent.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
