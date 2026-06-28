import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:task_manager/features/task/domain/use_cases/add_task_use_case.dart';
import 'package:task_manager/features/task/domain/use_cases/get_filtered_tasks_usecase.dart';
import 'package:task_manager/features/task/domain/use_cases/get_progress_use_case.dart';
import 'package:task_manager/features/task/domain/use_cases/get_saved_filter_usecase.dart';
import 'package:task_manager/features/task/domain/use_cases/get_tasks_use_case.dart';

import '../../features/task/data/data_sources/task_local_data_source.dart';
import '../../features/task/data/repositories/task_repository_impl.dart';
import '../../features/task/domain/repositories/task_repository.dart';

import '../../features/task/domain/use_cases/delete_task_use_case.dart';
import '../../features/task/domain/use_cases/get_completed_tasks_use_case.dart';
import '../../features/task/domain/use_cases/get_task_by_id_use_case.dart';
import '../../features/task/domain/use_cases/get_tasks_by_category_use_case.dart';
import '../../features/task/domain/use_cases/reorder_task_use_case.dart';
import '../../features/task/domain/use_cases/save_filter_usecase.dart';
import '../../features/task/domain/use_cases/search_tasks_use_case.dart';
import '../../features/task/domain/use_cases/toggle_task_use_case.dart';
import '../../features/task/domain/use_cases/update_task_use_case.dart';
import '../../features/task/presentation/bloc/task_bloc/task_bloc.dart';
import '../service/data_base_service/app_database.dart';

import '../theme/bloc/theme_bloc.dart';
import '../theme/data/theme_local_data_source.dart';
import '../theme/repository/theme_repository.dart';
import '../theme/repository/theme_repository_impl.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  /// Database
  sl.registerLazySingleton<AppDatabase>(
        () => AppDatabase.instance,
  );

  /// Local Data Source
  sl.registerLazySingleton<TaskLocalDataSource>(
        () => TaskLocalDataSourceImpl(
      appDatabase: sl(),
    ),
  );

  /// Repository
  sl.registerLazySingleton<TaskRepository>(
        () => TaskRepositoryImpl(
      localDataSource: sl(),
    ),
  );

  await GetStorage.init();

  sl.registerLazySingleton<GetStorage>(
        () => GetStorage(),
  );


  /// Theme Local Data Source
  sl.registerLazySingleton<ThemeLocalDataSource>(() => ThemeLocalDataSourceImpl(sl(),),);





  /// Theme Repository
  sl.registerLazySingleton<ThemeRepository>(() => ThemeRepositoryImpl(localDataSource: sl(),),);

  /// UseCases
  sl.registerLazySingleton(() => AddTaskUseCase(sl()));
  sl.registerLazySingleton(() => UpdateTaskUseCase(sl()));
  sl.registerLazySingleton(() => DeleteTaskUseCase(sl()));
  sl.registerLazySingleton(() => GetTasksUseCase(sl()));
  sl.registerLazySingleton(() => GetTaskByIdUseCase(sl()));
  sl.registerLazySingleton(() => ToggleTaskUseCase(sl()));
  sl.registerLazySingleton(() => SearchTasksUseCase(sl()));
  sl.registerLazySingleton(() => GetTasksByCategoryUseCase(sl()));
  sl.registerLazySingleton(() => GetCompletedTasksUseCase(sl()));
  sl.registerLazySingleton(() => ReorderTaskUseCase(sl(),),);
  sl.registerLazySingleton(() => GetProgressUseCase(sl(),),);
  sl.registerLazySingleton(() => SaveFilterUseCase(sl()));
  sl.registerLazySingleton(() => GetSavedFilterUseCase(sl()));
  sl.registerLazySingleton(() => GetFilteredTasksUseCase());



/// Task Bloc
  sl.registerFactory(() => TaskBloc(
      getTasksUseCase: sl(),
      addTaskUseCase: sl(),
      updateTaskUseCase: sl(),
      deleteTaskUseCase: sl(),
      toggleTaskUseCase: sl(),
    reorderTaskUseCase: sl(),
    getProgressUseCase: sl(),
    saveFilterUseCase: sl(),
    getSavedFilterUseCase: sl(),
    getFilteredTasksUseCase: sl(),
    ),
  );

/// Theme Bloc
  sl.registerFactory(() => ThemeBloc(repository: sl(),),);
}