import 'package:task_manager/features/task/domain/entities/filter_entity.dart';

import '../../../../core/service/data_base_service/db_constants.dart';
import '../../domain/entities/task_entity.dart';



class FilterModel extends FilterEntity {
  const FilterModel({
    super.category,
    super.status,
    super.dueDate,
    super.customDate,
  });

  factory FilterModel.fromEntity(FilterEntity filter) {
    return FilterModel(
      category: filter.category,
      status: filter.status,
      dueDate: filter.dueDate,
      customDate: filter.customDate,
    );
  }

  factory FilterModel.fromMap(Map<String, dynamic> map) {
    return FilterModel(
      category: map[DbConstants.category] != null
          ? TaskCategory.values[map[DbConstants.category] as int]
          : null,
      status: TaskStatusFilter.values.firstWhere(
            (e) => e.name == map[DbConstants.status],
        orElse: () => TaskStatusFilter.all,
      ),
      dueDate: DueDateFilter.values.firstWhere(
            (e) => e.name == map[DbConstants.dueDate],
        orElse: () => DueDateFilter.all,
      ),
      customDate: map[DbConstants.customDate] != null
          ? DateTime.parse(map[DbConstants.customDate] as String)
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      DbConstants.category: category?.index,
      DbConstants.status: status.name,
      DbConstants.dueDate: dueDate.name,
      DbConstants.customDate: customDate?.toIso8601String(),
    };
  }
  FilterEntity toEntity() {
    return FilterEntity(
      category: category,
      status: status,
      dueDate: dueDate,
      customDate: customDate,
    );
  }
}