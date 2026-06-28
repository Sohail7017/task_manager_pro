class ProgressEntity {
  final int totalTasks;
  final int completedTasks;
  final int pendingTasks;

  const ProgressEntity({
    required this.totalTasks,
    required this.completedTasks,
    required this.pendingTasks,
  });

  double get progress =>
      totalTasks == 0 ? 0 : completedTasks / totalTasks;

  int get percentage =>
      (progress * 100).round();
}