import 'package:task_manager/features/task/domain/entities/filter_entity.dart';

import '../entities/progress_entity.dart';
import '../entities/task_entity.dart';

abstract interface class TaskRepository {
  Future<List<TaskEntity>> getTasks();

  Future<TaskEntity?> getTaskById(int id);

  Future<int> addTask(TaskEntity task);

  Future<int> updateTask(TaskEntity task);

  Future<int> deleteTask(int id);

  Future<int> toggleTask({
    required int id,
    required bool isCompleted,
  });
  Future<void> reorderTasks(List<TaskEntity> tasks);

  Future<List<TaskEntity>> searchTasks(String query);

  Future<List<TaskEntity>> getTasksByCategory(
      TaskCategory category,
      );

  Future<List<TaskEntity>> getCompletedTasks();

  Future<List<TaskEntity>> getPendingTasks();


  Future<ProgressEntity> getProgress();

  Future<void> saveFilter(FilterEntity filter);

  Future<FilterEntity> getSavedFilter();
}