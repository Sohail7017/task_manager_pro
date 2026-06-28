import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class GetCompletedTasksUseCase {
  final TaskRepository repository;

  const GetCompletedTasksUseCase(this.repository);

  Future<List<TaskEntity>> call() {
    return repository.getCompletedTasks();
  }
}