import 'package:task_manager/features/task/data/model/task_model.dart';

import '../../domain/entities/filter_entity.dart';
import '../../domain/entities/progress_entity.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../data_sources/task_local_data_source.dart';
import '../model/filter_model.dart';


class TaskRepositoryImpl implements TaskRepository {
  final TaskLocalDataSource localDataSource;

  const TaskRepositoryImpl({
    required this.localDataSource,
  });

  @override
  Future<int> addTask(TaskEntity task) {
    return localDataSource.addTask(
      TaskModel.fromEntity(task),
    );
  }

  @override
  Future<int> deleteTask(int id) {
    return localDataSource.deleteTask(id);
  }



  @override
  Future<List<TaskEntity>> getCompletedTasks() async {
    final tasks = await localDataSource.getCompletedTasks();

    return tasks.map((e) => e.toEntity()).toList();
  }



  @override
  Future<List<TaskEntity>> getPendingTasks() async {
    final tasks = await localDataSource.getPendingTasks();

    return tasks.map((e) => e.toEntity()).toList();
  }

  @override
  Future<TaskEntity?> getTaskById(int id) async {
    final task = await localDataSource.getTaskById(id);

    return task?.toEntity();
  }



  @override
  Future<List<TaskEntity>> getTasks() async {
    final tasks = await localDataSource.getTasks();

    return tasks.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> reorderTasks(List<TaskEntity> tasks) {
    return localDataSource.reorderTasks(
      tasks.map((e) => TaskModel.fromEntity(e)).toList(),
    );
  }

  @override
  Future<List<TaskEntity>> getTasksByCategory(
      TaskCategory category,
      ) async {
    final tasks = await localDataSource.getTasksByCategory(
      category,
    );

    return tasks.map((e) => e.toEntity()).toList();
  }

  @override
  Future<List<TaskEntity>> searchTasks(String query) async {
    final tasks = await localDataSource.searchTasks(query);

    return tasks.map((e) => e.toEntity()).toList();
  }

  @override
  Future<int> toggleTask({
    required int id,
    required bool isCompleted,
  }) {
    return localDataSource.toggleTask(
      id: id,
      isCompleted: isCompleted,
    );
  }

  @override
  Future<int> updateTask(TaskEntity task) {
    return localDataSource.updateTask(
      TaskModel.fromEntity(task),
    );
  }


  @override
  Future<ProgressEntity> getProgress() async {
    final progress = await localDataSource.getProgress();
    return progress.toEntity();
  }

  @override
  Future<void> saveFilter(FilterEntity filter) {
    return localDataSource.saveFilter(
      FilterModel.fromEntity(filter),
    );
  }

  @override
  Future<FilterEntity> getSavedFilter() async {
    final model = await localDataSource.getSavedFilter();

    return model.toEntity();
  }
}