import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class GetPendingTasksUseCase {
  final TaskRepository repository;

  const GetPendingTasksUseCase(this.repository);

  Future<List<TaskEntity>> call() {
    return repository.getPendingTasks();
  }
}