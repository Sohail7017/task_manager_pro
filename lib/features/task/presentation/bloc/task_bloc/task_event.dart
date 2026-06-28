part of 'task_bloc.dart';

@immutable
sealed class TaskEvent {}

class LoadTasks extends TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final TaskEntity task;

  AddTaskEvent(this.task);
}

class UpdateTaskEvent extends TaskEvent {
  final TaskEntity task;

  UpdateTaskEvent(this.task);
}

class DeleteTaskEvent extends TaskEvent {
  final TaskEntity task;
  final int index;

  DeleteTaskEvent({
    required this.task,
    required this.index,
  });
}


class UndoDeleteTaskEvent extends TaskEvent {}

class ConfirmDeleteTaskEvent extends TaskEvent {}

class ReorderTaskEvent extends TaskEvent {
  final int oldIndex;
  final int newIndex;

  ReorderTaskEvent({
    required this.oldIndex,
    required this.newIndex,
  });
}

class LoadProgressEvent extends TaskEvent {}

class ToggleTaskEvent extends TaskEvent {
  final int id;
  final bool isCompleted;

  ToggleTaskEvent({
    required this.id,
    required this.isCompleted,
  });
}

class ApplyFilterEvent extends TaskEvent {
  final FilterEntity filter;

   ApplyFilterEvent(this.filter);
}

class ClearFilterEvent extends TaskEvent {}

class LoadSavedFilterEvent extends TaskEvent {}

