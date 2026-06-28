import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/filter_entity.dart';
import '../../../domain/entities/progress_entity.dart';
import '../../../domain/entities/task_entity.dart';
import '../../../domain/use_cases/add_task_use_case.dart';
import '../../../domain/use_cases/delete_task_use_case.dart';
import '../../../domain/use_cases/get_filtered_tasks_usecase.dart';
import '../../../domain/use_cases/get_progress_use_case.dart';
import '../../../domain/use_cases/get_saved_filter_usecase.dart';
import '../../../domain/use_cases/get_tasks_use_case.dart';
import '../../../domain/use_cases/reorder_task_use_case.dart';
import '../../../domain/use_cases/save_filter_usecase.dart';
import '../../../domain/use_cases/toggle_task_use_case.dart';
import '../../../domain/use_cases/update_task_use_case.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  Timer? _deleteTimer;

  final GetTasksUseCase getTasksUseCase;
  final AddTaskUseCase addTaskUseCase;
  final UpdateTaskUseCase updateTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;
  final ToggleTaskUseCase toggleTaskUseCase;
  final ReorderTaskUseCase reorderTaskUseCase;
  final GetProgressUseCase getProgressUseCase;
  final SaveFilterUseCase saveFilterUseCase;
  final GetSavedFilterUseCase getSavedFilterUseCase;
  final GetFilteredTasksUseCase getFilteredTasksUseCase;
  TaskBloc({
    required this.getTasksUseCase,
    required this.addTaskUseCase,
    required this.updateTaskUseCase,
    required this.deleteTaskUseCase,
    required this.reorderTaskUseCase,
    required this.toggleTaskUseCase,
    required this.getProgressUseCase,
    required this.saveFilterUseCase,
    required this.getSavedFilterUseCase,
    required this.getFilteredTasksUseCase,
}) : super(const TaskState()) {
    on<LoadTasks>(_onLoadTasks);

    on<AddTaskEvent>(_onAddTask);

    on<UpdateTaskEvent>(_onUpdateTask);

    on<DeleteTaskEvent>(_onDeleteTask);

    on<UndoDeleteTaskEvent>(_onUndoDeleteTask);

    on<ConfirmDeleteTaskEvent>(_onConfirmDeleteTask);

    on<ReorderTaskEvent>(_onReorderTask);

    on<LoadProgressEvent>(_onLoadProgress);

    on<ToggleTaskEvent>(_onToggleTask);

    on<ApplyFilterEvent>(_onApplyFilter);

    on<ClearFilterEvent>(_onClearFilter);



  }


  Future<void> _onLoadTasks(
      LoadTasks event,
      Emitter<TaskState> emit,
      ) async {
    emit(
      state.copyWith(
        status: TaskStatus.loading,
      ),
    );

    try {
      /// Load all tasks from database
      final allTasks = await getTasksUseCase();

      /// Load saved filter
      final filter = await getSavedFilterUseCase();

      /// Apply filter
      final filteredTasks = getFilteredTasksUseCase(
        allTasks,
        filter,
      );

      emit(
        state.copyWith(
          status: TaskStatus.success,
          allTasks: allTasks,
          tasks: filteredTasks,
          filter: filter,
        ),
      );

      add(LoadProgressEvent());
    } catch (e) {
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onLoadProgress(
      LoadProgressEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
    /*  emit(
        state.copyWith(
          status: TaskStatus.loading,
        ),
      );*/
      final progress = await getProgressUseCase();

      emit(
        state.copyWith(
          progress: progress,
        ),
      );
    } catch (_) {}
  }

  Future<void> _onAddTask(
      AddTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
      emit(
        state.copyWith(
          status: TaskStatus.loading,
        ),
      );
      await Future.delayed(const Duration(milliseconds: 700));
      await addTaskUseCase(event.task);

      add(LoadTasks());
    } catch (e) {
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onUpdateTask(
      UpdateTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
      emit(
        state.copyWith(
          status: TaskStatus.loading,
        ),
      );
      await Future.delayed(const Duration(milliseconds: 700));
      await updateTaskUseCase(event.task);

      add(LoadTasks());
    } catch (e) {
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

/// Delete Task Evet

  Future<void> _onUndoDeleteTask(
      UndoDeleteTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    _deleteTimer?.cancel();

    if (state.pendingDeleteTask == null) return;

    final tasks = List<TaskEntity>.from(state.tasks);
    final allTasks = List<TaskEntity>.from(state.allTasks);

    tasks.insert(
      state.pendingDeleteIndex!,
      state.pendingDeleteTask!,
    );

    allTasks.insert(
      state.pendingDeleteIndex!,
      state.pendingDeleteTask!,
    );

    emit(
      state.copyWith(
        tasks: tasks,
        allTasks: allTasks,
        pendingDeleteTask: null,
        pendingDeleteIndex: null,
      ),
    );
  }


  /// Confirm Delete Task Event
  Future<void> _onConfirmDeleteTask(
      ConfirmDeleteTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    if (state.pendingDeleteTask == null) return;

    await deleteTaskUseCase(
      state.pendingDeleteTask!.id!,
    );

    emit(
      state.copyWith(
        pendingDeleteTask: null,
        pendingDeleteIndex: null,
      ),
    );
    add(LoadTasks());
  }


  /// Delete task event
  Future<void> _onDeleteTask(
      DeleteTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    final tasks = List<TaskEntity>.from(state.tasks);
    final allTasks = List<TaskEntity>.from(state.allTasks);

    tasks.removeWhere((e) => e.id == event.task.id);
    allTasks.removeWhere((e) => e.id == event.task.id);

    emit(
      state.copyWith(
        tasks: tasks,
        allTasks: allTasks,
        pendingDeleteTask: event.task,
        pendingDeleteIndex: event.index,
      ),
    );

    _deleteTimer?.cancel();

    _deleteTimer = Timer(
      const Duration(seconds: 5),
          () {
        add(ConfirmDeleteTaskEvent());
      },
    );
  }


  /// Reorder Task Event
  Future<void> _onReorderTask(
      ReorderTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    final tasks = List<TaskEntity>.from(state.tasks);

    int newIndex = event.newIndex;

    if (event.oldIndex < newIndex) {
      newIndex -= 1;
    }

    final item = tasks.removeAt(event.oldIndex);

    tasks.insert(newIndex, item);

    final updatedTasks = <TaskEntity>[];

    for (int i = 0; i < tasks.length; i++) {
      updatedTasks.add(
        tasks[i].copyWith(
          sortOrder: i,
        ),
      );
    }

    emit(
      state.copyWith(
        tasks: updatedTasks,
      ),
    );

    await reorderTaskUseCase(updatedTasks);
  }

  Future<void> _onToggleTask(
      ToggleTaskEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
      emit(
        state.copyWith(
          status: TaskStatus.loading,
        ),
      );
      await toggleTaskUseCase(
        id: event.id,
        isCompleted: event.isCompleted,
      );

      add(LoadTasks());
    } catch (e) {
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }




  Future<void> _onApplyFilter(
      ApplyFilterEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
      /// Save filter locally
      await saveFilterUseCase(event.filter);

      /// Apply filter on original task list
      final filteredTasks = getFilteredTasksUseCase(
        state.allTasks,
        event.filter,
      );

      emit(
        state.copyWith(
          filter: event.filter,
          tasks: filteredTasks,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }


  Future<void> _onClearFilter(
      ClearFilterEvent event,
      Emitter<TaskState> emit,
      ) async {
    try {
      const filter = FilterEntity();

      await saveFilterUseCase(filter);

      emit(
        state.copyWith(
          filter: filter,
          tasks: state.allTasks,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: TaskStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }


  @override
  Future<void> close() {
    _deleteTimer?.cancel();
    return super.close();
  }
}
