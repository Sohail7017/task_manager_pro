import 'package:task_manager/features/task/domain/entities/task_entity.dart';

import '../repositories/task_repository.dart';

class GetTaskByIdUseCase {
  final TaskRepository repository;

  const GetTaskByIdUseCase(this.repository);

  Future<TaskEntity?> call(int id) {
    return repository.getTaskById(id);
  }
}