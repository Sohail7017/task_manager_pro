import '../../domain/entities/progress_entity.dart';

class ProgressModel extends ProgressEntity {
  const ProgressModel({
    required super.totalTasks,
    required super.completedTasks,
    required super.pendingTasks,
  });

  /// Entity -> Model
  factory ProgressModel.fromEntity(ProgressEntity entity) {
    return ProgressModel(
      totalTasks: entity.totalTasks,
      completedTasks: entity.completedTasks,
      pendingTasks: entity.pendingTasks,
    );
  }

  /// Map -> Model (Future API Support)
  factory ProgressModel.fromMap(Map<String, dynamic> map) {
    return ProgressModel(
      totalTasks: map['total_tasks'] ?? 0,
      completedTasks: map['completed_tasks'] ?? 0,
      pendingTasks: map['pending_tasks'] ?? 0,
    );
  }

  /// Model -> Map (Future API Support)
  Map<String, dynamic> toMap() {
    return {
      'total_tasks': totalTasks,
      'completed_tasks': completedTasks,
      'pending_tasks': pendingTasks,
    };
  }

  /// Model -> Entity
  ProgressEntity toEntity() {
    return ProgressEntity(
      totalTasks: totalTasks,
      completedTasks: completedTasks,
      pendingTasks: pendingTasks,
    );
  }

  ProgressModel copyWith({
    int? totalTasks,
    int? completedTasks,
    int? pendingTasks,
  }) {
    return ProgressModel(
      totalTasks: totalTasks ?? this.totalTasks,
      completedTasks: completedTasks ?? this.completedTasks,
      pendingTasks: pendingTasks ?? this.pendingTasks,
    );
  }
}