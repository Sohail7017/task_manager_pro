import 'package:sqflite/sqflite.dart';

import '../../../../core/service/data_base_service/app_database.dart';

import '../../../../core/service/data_base_service/db_constants.dart';
import '../../domain/entities/task_entity.dart';
import '../model/filter_model.dart';
import '../model/progress_model.dart';
import '../model/task_model.dart';


abstract interface class TaskLocalDataSource {
  /// Get all tasks
  Future<List<TaskModel>> getTasks();

  /// Reorder tasks
  Future<void> reorderTasks(List<TaskModel> tasks);
  /// Get task by id
  Future<TaskModel?> getTaskById(int id);

  /// Add new task
  Future<int> addTask(TaskModel task);

  /// Update task
  Future<int> updateTask(TaskModel task);

  /// Delete task
  Future<int> deleteTask(int id);

  /// Mark task completed/pending
  Future<int> toggleTask({
    required int id,
    required bool isCompleted,
  });

  /// Search tasks
  Future<List<TaskModel>> searchTasks(String query);

  /// Filter by category
  Future<List<TaskModel>> getTasksByCategory(
      TaskCategory category,
      );

  /// Completed Tasks
  Future<List<TaskModel>> getCompletedTasks();

  /// Pending Tasks
  Future<List<TaskModel>> getPendingTasks();

  Future<ProgressModel> getProgress();

  Future<void> saveFilter(FilterModel filter);

  Future<FilterModel> getSavedFilter();
}

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final AppDatabase appDatabase;

  const TaskLocalDataSourceImpl({
    required this.appDatabase,
  });

  @override
  Future<int> addTask(TaskModel task) async {
    final db = await appDatabase.database;

    final count = Sqflite.firstIntValue(
      await db.rawQuery(
        'SELECT COUNT(*) FROM ${DbConstants.taskTable}',
      ),
    ) ??
        0;

    return await db.insert(
      DbConstants.taskTable,
      task.copyWith(
        sortOrder: count,
      ).toMap(),
    );
  }

  @override
  Future<int> deleteTask(int id) async {
    final db = await appDatabase.database;

    final result = await db.delete(
      DbConstants.taskTable,
      where: '${DbConstants.id} = ?',
      whereArgs: [id],
    );

    final tasks = await db.query(
      DbConstants.taskTable,
      orderBy: '${DbConstants.sortOrder} ASC',
    );

    final batch = db.batch();

    for (int i = 0; i < tasks.length; i++) {
      batch.update(
        DbConstants.taskTable,
        {
          DbConstants.sortOrder: i,
        },
        where: '${DbConstants.id} = ?',
        whereArgs: [tasks[i][DbConstants.id]],
      );
    }

    await batch.commit(noResult: true);

    return result;
  }



  @override
  Future<List<TaskModel>> getCompletedTasks() {
    throw UnimplementedError();
  }


  @override
  Future<List<TaskModel>> getPendingTasks() {
    throw UnimplementedError();
  }

  @override
  Future<TaskModel?> getTaskById(int id) async {
    final db = await appDatabase.database;

    final result = await db.query(
      DbConstants.taskTable,
      where: '${DbConstants.id} = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) return null;

    return TaskModel.fromMap(result.first);
  }



  @override
  Future<List<TaskModel>> getTasks() async {
    final db = await appDatabase.database;

    final result = await db.query(
      DbConstants.taskTable,
      orderBy: '${DbConstants.sortOrder} ASC',
    );

    return result.map((e) => TaskModel.fromMap(e)).toList();
  }


  @override
  Future<void> reorderTasks(List<TaskModel> tasks) async {
    final db = await appDatabase.database;

    final batch = db.batch();

    for (int i = 0; i < tasks.length; i++) {
      batch.update(
        DbConstants.taskTable,
        {
          DbConstants.sortOrder: i,
        },
        where: '${DbConstants.id} = ?',
        whereArgs: [tasks[i].id],
      );
    }

    await batch.commit(noResult: true);
  }

  @override
  Future<List<TaskModel>> getTasksByCategory(
      TaskCategory category,
      ) {
    throw UnimplementedError();
  }

  @override
  Future<List<TaskModel>> searchTasks(String query) {
    throw UnimplementedError();
  }


  @override
  Future<int> toggleTask({
    required int id,
    required bool isCompleted,
  }) async {
    final db = await appDatabase.database;

    return await db.update(
      DbConstants.taskTable,
      {
        DbConstants.isCompleted: isCompleted ? 1 : 0,
        DbConstants.updatedAt: DateTime.now().toIso8601String(),
      },
      where: '${DbConstants.id} = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<int> updateTask(TaskModel task) async {
    final db = await appDatabase.database;

    return await db.update(
      DbConstants.taskTable,
      task.toMap(),
      where: '${DbConstants.id} = ?',
      whereArgs: [task.id],
    );
  }


/// Get Progress
  @override
  Future<ProgressModel> getProgress() async {
    final db = await appDatabase.database;

    final total = Sqflite.firstIntValue(
      await db.rawQuery(
        'SELECT COUNT(*) FROM ${DbConstants.taskTable}',
      ),
    ) ??
        0;

    final completed = Sqflite.firstIntValue(
      await db.rawQuery(
        '''
          SELECT COUNT(*)
          FROM ${DbConstants.taskTable}
          WHERE ${DbConstants.isCompleted} = 1
          ''',
      ),
    ) ??
        0;

    return ProgressModel(
      totalTasks: total,
      completedTasks: completed,
      pendingTasks: total - completed,
    );
  }



  @override
  Future<void> saveFilter(FilterModel filter) async {
    final db = await appDatabase.database;

    await db.insert(
      DbConstants.filterTable,
      {
        DbConstants.id: 1,
        ...filter.toMap(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }


  @override
  Future<FilterModel> getSavedFilter() async {
    final db = await appDatabase.database;

    final result = await db.query(
      DbConstants.filterTable,
      where: '${DbConstants.id} = ?',
      whereArgs: [1],
      limit: 1,
    );

    if (result.isEmpty) {
      return const FilterModel();
    }

    return FilterModel.fromMap(result.first);
  }
}