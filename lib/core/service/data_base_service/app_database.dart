import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'db_constants.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();

    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();

    final path = join(
      databasePath,
      DbConstants.databaseName,
    );

    return openDatabase(
      path,
      version: DbConstants.databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onCreate(
      Database db,
      int version,
      ) async {
    await db.execute('''
      CREATE TABLE ${DbConstants.taskTable}(
        ${DbConstants.id} INTEGER PRIMARY KEY AUTOINCREMENT,

        ${DbConstants.title} TEXT NOT NULL,

        ${DbConstants.description} TEXT,

        ${DbConstants.category} INTEGER NOT NULL,

        ${DbConstants.priority} INTEGER NOT NULL,

        ${DbConstants.dueDate} TEXT,

        ${DbConstants.hasReminder} INTEGER NOT NULL,

        ${DbConstants.reminderTime} TEXT,

        ${DbConstants.isCompleted} INTEGER NOT NULL,

        ${DbConstants.createdAt} TEXT NOT NULL,

        ${DbConstants.updatedAt} TEXT NOT NULL,
        
        ${DbConstants.sortOrder} INTEGER NOT NULL
      )
    ''');


    await db.execute('''
CREATE TABLE ${DbConstants.filterTable}(

  ${DbConstants.id} INTEGER PRIMARY KEY,

  ${DbConstants.category} INTEGER,

  ${DbConstants.status} TEXT NOT NULL,

  ${DbConstants.dueDate} TEXT NOT NULL,

  ${DbConstants.customDate} TEXT

)
''');
  }

  Future<void> _onUpgrade(
      Database db,
      int oldVersion,
      int newVersion,
      ) async {
    // Future database migrations
  }

  Future<void> closeDatabase() async {
    final db = await database;
    db.close();
  }

  Future<void> deleteDatabaseFile() async {
    final databasePath = await getDatabasesPath();

    final path = join(
      databasePath,
      DbConstants.databaseName,
    );

    await deleteDatabase(path);

    _database = null;
  }
}