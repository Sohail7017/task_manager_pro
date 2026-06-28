import '../repositories/task_repository.dart';

class ToggleTaskUseCase {
  final TaskRepository repository;

  const ToggleTaskUseCase(this.repository);

  Future<int> call({
    required int id,
    required bool isCompleted,
  }) {
    return repository.toggleTask(
      id: id,
      isCompleted: isCompleted,
    );
  }
}