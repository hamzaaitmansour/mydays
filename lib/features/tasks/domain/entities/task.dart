class Task {
  final int? id;
  final String title;
  final String priority; // 'high' | 'medium' | 'low'
  final String? dueTime;
  final bool isDone;
  final DateTime createdAt;

  Task({
    this.id,
    required this.title,
    required this.priority,
    this.dueTime,
    required this.isDone,
    required this.createdAt,
  });

  Task copyWith({
    int? id,
    String? title,
    String? priority,
    String? dueTime,
    bool? isDone,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      priority: priority ?? this.priority,
      dueTime: dueTime ?? this.dueTime,
      isDone: isDone ?? this.isDone,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
