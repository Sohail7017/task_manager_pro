import 'package:task_manager/features/task/domain/entities/filter_entity.dart';


import '../repositories/task_repository.dart';

class GetSavedFilterUseCase {
  const GetSavedFilterUseCase(this._repository);

  final TaskRepository _repository;

  Future<FilterEntity> call() {
    return _repository.getSavedFilter();
  }
}