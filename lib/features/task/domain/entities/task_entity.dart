enum TaskPriority {
  low,
  medium,
  high,
}

enum TaskCategory {
  work,
  personal,
  study,
  health,
  other,
}

class TaskEntity {
  final int? id;

  final String title;
  final String description;

  final TaskCategory category;
  final TaskPriority priority;
  final int sortOrder;
  final DateTime? dueDate;

  /// Reminder
  final bool hasReminder;
  final DateTime? reminderTime;

  /// Status
  final bool isCompleted;

  /// Audit
  final DateTime createdAt;
  final DateTime updatedAt;

  const TaskEntity({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    this.sortOrder = 0,
    this.dueDate,
    this.hasReminder = false,
    this.reminderTime,
    this.isCompleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  TaskEntity copyWith({
    int? id,
    String? title,
    String? description,
    TaskCategory? category,
    TaskPriority? priority,
    int? sortOrder,
    DateTime? dueDate,
    bool? hasReminder,
    DateTime? reminderTime,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TaskEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      sortOrder: sortOrder ?? this.sortOrder,
      dueDate: dueDate ?? this.dueDate,
      hasReminder: hasReminder ?? this.hasReminder,
      reminderTime: reminderTime ?? this.reminderTime,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}