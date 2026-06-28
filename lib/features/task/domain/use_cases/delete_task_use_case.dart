import '../repositories/task_repository.dart';

class DeleteTaskUseCase {
  final TaskRepository repository;

  const DeleteTaskUseCase(this.repository);

  Future<int> call(int id) {
    return repository.deleteTask(id);
  }
}