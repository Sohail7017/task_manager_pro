
import '../entities/task_entity.dart';
import '../repositories/task_repository.dart';

class AddTaskUseCase {
  final TaskRepository repository;

  const AddTaskUseCase(this.repository);

  Future<int> call(TaskEntity task) {
    return repository.addTask(task);
  }
}