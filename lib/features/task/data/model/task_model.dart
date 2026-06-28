

import '../../domain/entities/task_entity.dart';

class TaskModel extends TaskEntity {
  const TaskModel({
    super.id,
    required super.title,
    required super.description,
    required super.category,
    required super.priority,
    super.sortOrder,
    super.dueDate,
    super.hasReminder,
    super.reminderTime,
    super.isCompleted,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Entity -> Model
  factory TaskModel.fromEntity(TaskEntity task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      category: task.category,
      priority: task.priority,
      sortOrder: task.sortOrder,
      dueDate: task.dueDate,
      hasReminder: task.hasReminder,
      reminderTime: task.reminderTime,
      isCompleted: task.isCompleted,
      createdAt: task.createdAt,
      updatedAt: task.updatedAt,
    );
  }

  /// SQLite Map -> Model
  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String,
      category: TaskCategory.values[map['category'] as int],
      priority: TaskPriority.values[map['priority'] as int],
      sortOrder: map['sort_order'] as int? ?? 0,
      dueDate: map['due_date'] != null
          ? DateTime.parse(map['due_date'] as String)
          : null,
      hasReminder: (map['has_reminder'] as int) == 1,
      reminderTime: map['reminder_time'] != null
          ? DateTime.parse(map['reminder_time'] as String)
          : null,
      isCompleted: (map['is_completed'] as int) == 1,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  /// Model -> SQLite Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category.index,
      'priority': priority.index,
      'sort_order': sortOrder,
      'due_date': dueDate?.toIso8601String(),
      'has_reminder': hasReminder ? 1 : 0,
      'reminder_time': reminderTime?.toIso8601String(),
      'is_completed': isCompleted ? 1 : 0,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  /// Model -> Entity
  TaskEntity toEntity() {
    return TaskEntity(
      id: id,
      title: title,
      description: description,
      category: category,
      priority: priority,
      sortOrder: sortOrder,
      dueDate: dueDate,
      hasReminder: hasReminder,
      reminderTime: reminderTime,
      isCompleted: isCompleted,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  TaskModel copyWith({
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
    return TaskModel(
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