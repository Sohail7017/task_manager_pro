import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class GetTasksByCategoryUseCase {
  final TaskRepository repository;

  const GetTasksByCategoryUseCase(this.repository);

  Future<List<TaskEntity>> call(TaskCategory category) {
    return repository.getTasksByCategory(category);
  }
}