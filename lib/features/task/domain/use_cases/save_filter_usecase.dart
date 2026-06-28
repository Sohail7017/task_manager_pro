import 'package:task_manager/features/task/domain/entities/filter_entity.dart';


import '../repositories/task_repository.dart';

class SaveFilterUseCase {
  const SaveFilterUseCase(this._repository);

  final TaskRepository _repository;

  Future<void> call(FilterEntity filter) {
    return _repository.saveFilter(filter);
  }
}