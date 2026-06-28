part of 'task_bloc.dart';

enum TaskStatus {
  initial,
  loading,
  success,
  failure,
}

class TaskState extends Equatable {
  final TaskStatus status;
  final List<TaskEntity> tasks;
  final List<TaskEntity> allTasks;
  final FilterEntity filter;
  final String searchQuery;

  final TaskCategory? selectedCategory;

  final String? errorMessage;
  final TaskEntity? pendingDeleteTask;
  final int? pendingDeleteIndex;
  final ProgressEntity progress;
  const TaskState({
    this.status = TaskStatus.initial,
    this.tasks = const [],
    this.allTasks = const [],
    this.filter = const FilterEntity(),
    this.searchQuery = '',
    this.selectedCategory,
    this.errorMessage,
    this.pendingDeleteTask,
    this.pendingDeleteIndex,
    this.progress = const ProgressEntity(
      totalTasks: 0,
      completedTasks: 0,
      pendingTasks: 0,
    ),

  });

  TaskState copyWith({
    TaskStatus? status,
    List<TaskEntity>? tasks,
    List<TaskEntity>? allTasks,
    FilterEntity? filter,
    String? searchQuery,
    TaskCategory? selectedCategory,
    String? errorMessage,
    TaskEntity? pendingDeleteTask,
    int? pendingDeleteIndex,
    ProgressEntity? progress,
  }) {
    return TaskState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      errorMessage: errorMessage,
      pendingDeleteTask: pendingDeleteTask,
      pendingDeleteIndex: pendingDeleteIndex,
      progress: progress ?? this.progress,
      allTasks: allTasks ?? this.allTasks,
      filter: filter ?? this.filter,
    );
  }

  @override
  List<Object?> get props => [
    status,
    tasks,
    searchQuery,
    selectedCategory,
    errorMessage,
    pendingDeleteTask,
    pendingDeleteIndex,
    progress,
    allTasks,
    tasks,
    filter,
  ];
}