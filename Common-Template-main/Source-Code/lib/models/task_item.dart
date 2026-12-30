import 'dart:convert';

enum TaskPriority {
  low,
  medium,
  high,
}

enum TaskStatus {
  pending,
  inProgress,
  completed,
}

class TaskItem {
  final String id;
  final String name;
  final String description;
  final DateTime dueDate;
  final TaskPriority priority;
  final TaskStatus status;

  const TaskItem({
    required this.id,
    required this.name,
    required this.description,
    required this.dueDate,
    this.priority = TaskPriority.medium,
    this.status = TaskStatus.pending,
  });

  TaskItem copyWith({
    String? id,
    String? name,
    String? description,
    DateTime? dueDate,
    TaskPriority? priority,
    TaskStatus? status,
  }) {
    return TaskItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'dueDate': dueDate.toIso8601String(),
      'priority': priority.name,
      'status': status.name,
    };
  }

  factory TaskItem.fromMap(Map<String, dynamic> map) {
    return TaskItem(
      id: map['id'] as String,
      name: map['name'] as String,
      description: (map['description'] as String?) ?? '',
      dueDate: DateTime.parse(map['dueDate'] as String),
      priority: TaskPriority.values.firstWhere(
        (p) => p.name == map['priority'],
        orElse: () => TaskPriority.medium,
      ),
      status: TaskStatus.values.firstWhere(
        (s) => s.name == map['status'],
        orElse: () => TaskStatus.pending,
      ),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory TaskItem.fromJson(String source) =>
      TaskItem.fromMap(jsonDecode(source) as Map<String, dynamic>);
}
