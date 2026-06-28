class DbConstants {
  DbConstants._();

  // Database
  static const String databaseName = 'task_manager.db';
  static const int databaseVersion = 1;

  // Table
  static const String taskTable = 'tasks';

  // Filter Table
  static const String filterTable = 'filter_table';



  // Columns
  static const String id = 'id';
  static const String title = 'title';
  static const String description = 'description';
  static const String category = 'category';
  static const String priority = 'priority';
  static const String dueDate = 'due_date';
  static const String hasReminder = 'has_reminder';
  static const String reminderTime = 'reminder_time';
  static const String isCompleted = 'is_completed';
  static const String createdAt = 'created_at';
  static const String updatedAt = 'updated_at';
  static const String sortOrder = 'sort_order';


  // Filter Columns
  static const String status = 'status';
  static const String customDate = 'custom_date';
}