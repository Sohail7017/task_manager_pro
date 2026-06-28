import '../entities/filter_entity.dart';
import '../entities/task_entity.dart';

class GetFilteredTasksUseCase {
  List<TaskEntity> call(
      List<TaskEntity> tasks,
      FilterEntity filter,
      ) {
    return tasks.where((task) {
      /// Category
      if (filter.category != null &&
          task.category != filter.category) {
        return false;
      }

      /// Status
      switch (filter.status) {
        case TaskStatusFilter.pending:
          if (task.isCompleted) return false;
          break;

        case TaskStatusFilter.completed:
          if (!task.isCompleted) return false;
          break;

        case TaskStatusFilter.all:
          break;
      }

      /// Due Date
      if (!_matchesDueDate(task.dueDate, filter)) {
        return false;
      }

      return true;
    }).toList();
  }

  bool _matchesDueDate(
      DateTime? dueDate,
      FilterEntity filter,
      ) {
    if (filter.dueDate == DueDateFilter.all) {
      return true;
    }

    if (dueDate == null) {
      return false;
    }

    final now = DateTime.now();

    switch (filter.dueDate) {
      case DueDateFilter.today:
        return _isSameDate(
          dueDate,
          now,
        );

      case DueDateFilter.tomorrow:
        return _isSameDate(
          dueDate,
          now.add(const Duration(days: 1)),
        );

      case DueDateFilter.thisWeek:
        final start =
        now.subtract(Duration(days: now.weekday - 1));

        final end = start.add(const Duration(days: 6));

        return !dueDate.isBefore(start) &&
            !dueDate.isAfter(end);

      case DueDateFilter.custom:
        if (filter.customDate == null) {
          return true;
        }

        return _isSameDate(
          dueDate,
          filter.customDate!,
        );

      case DueDateFilter.all:
        return true;
    }
  }

  bool _isSameDate(
      DateTime a,
      DateTime b,
      ) {
    return a.year == b.year &&
        a.month == b.month &&
        a.day == b.day;
  }
}