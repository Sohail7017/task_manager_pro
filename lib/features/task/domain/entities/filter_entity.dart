import 'package:equatable/equatable.dart';

import 'task_entity.dart';

enum TaskStatusFilter {
  all,
  pending,
  completed,
}

enum DueDateFilter {
  all,
  today,
  tomorrow,
  thisWeek,
  custom,
}

class FilterEntity extends Equatable {
  const FilterEntity({
    this.category,
    this.status = TaskStatusFilter.all,
    this.dueDate = DueDateFilter.all,
    this.customDate,
  });

  final TaskCategory? category;

  final TaskStatusFilter status;

  final DueDateFilter dueDate;

  final DateTime? customDate;

  FilterEntity copyWith({
    TaskCategory? category,
    bool clearCategory = false,
    TaskStatusFilter? status,
    DueDateFilter? dueDate,
    DateTime? customDate,
  }) {
    return FilterEntity(
      category: clearCategory ? null : category ?? this.category,
      status: status ?? this.status,
      dueDate: dueDate ?? this.dueDate,
      customDate: customDate ?? this.customDate,
    );
  }

  bool get hasActiveFilters {
    return category != null ||
        status != TaskStatusFilter.all ||
        dueDate != DueDateFilter.all;
  }

  static const empty = FilterEntity();

  @override
  List<Object?> get props => [
    category,
    status,
    dueDate,
    customDate,
  ];
}