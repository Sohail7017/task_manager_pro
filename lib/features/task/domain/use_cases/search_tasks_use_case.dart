import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class SearchTasksUseCase {
  final TaskRepository repository;

  const SearchTasksUseCase(this.repository);

  Future<List<TaskEntity>> call(String query) {
    return repository.searchTasks(query);
  }
}