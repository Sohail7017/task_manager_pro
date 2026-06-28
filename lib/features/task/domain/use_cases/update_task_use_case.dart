import 'package:task_manager/features/task/domain/entities/task_entity.dart';

import '../repositories/task_repository.dart';

class UpdateTaskUseCase {
  final TaskRepository repository;

  const UpdateTaskUseCase(this.repository);

  Future<int> call(TaskEntity task) {
    return repository.updateTask(task);
  }
}