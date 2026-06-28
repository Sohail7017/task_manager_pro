import '../entities/progress_entity.dart';
import '../repositories/task_repository.dart';

class GetProgressUseCase {
  final TaskRepository repository;

  const GetProgressUseCase(this.repository);

  Future<ProgressEntity> call() {
    return repository.getProgress();
  }
}