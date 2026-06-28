import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class ReorderTaskUseCase {
  final TaskRepository repository;

  const ReorderTaskUseCase(this.repository);

  Future<void> call(List<TaskEntity> tasks) {
    return repository.reorderTasks(tasks);
  }
}