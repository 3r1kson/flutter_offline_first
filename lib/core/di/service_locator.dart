import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_offline_first/modules/features/sync/data/datasources/repositories/sync_repository_impl.dart';
import 'package:flutter_offline_first/modules/features/sync/data/datasources/sync_datasource.dart';
import 'package:flutter_offline_first/modules/features/sync/domain/usecases/repositories/sync_repository.dart';
import 'package:flutter_offline_first/modules/features/sync/domain/usecases/sync_data.dart';
import 'package:flutter_offline_first/modules/features/sync/presentation/bloc/sync_bloc.dart';
import 'package:flutter_offline_first/modules/features/todo/data/datasources/local_datasource.dart';
import 'package:flutter_offline_first/modules/features/todo/data/datasources/mock_remote_datasource.dart';
import 'package:flutter_offline_first/modules/features/todo/data/datasources/remote_datasource.dart';
import 'package:flutter_offline_first/modules/features/todo/data/repositories/todo_repository_impl.dart';
import 'package:flutter_offline_first/modules/features/todo/domain/repositories/todo_repository.dart';
import 'package:flutter_offline_first/modules/features/todo/domain/usecases/add_todo.dart';
import 'package:flutter_offline_first/modules/features/todo/domain/usecases/delete_todo.dart';
import 'package:flutter_offline_first/modules/features/todo/domain/usecases/get_todo.dart';
import 'package:flutter_offline_first/modules/features/todo/domain/usecases/update_todo.dart';
import 'package:flutter_offline_first/modules/features/todo/presentation/bloc/todo_bloc.dart';
import 'package:get_it/get_it.dart';

import '../database/hive_service.dart';
import '../network/network_info.dart';

final getIt = GetIt.instance;

const bool useMockData = true;

Future<void> setupServiceLocator() async {
  if (getIt.isRegistered<HiveService>()) {
    return;
  }

  await HiveService.init();
  getIt.registerSingleton<HiveService>(HiveService());

  getIt.registerSingleton<Connectivity>(Connectivity());
  getIt.registerSingleton<NetworkInfo>(
    NetworkInfoImpl(getIt<Connectivity>()),
  );

  getIt.registerSingleton<Dio>(
    Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    )),
  );

  getIt.registerSingleton<LocalTodoDataSource>(
    LocalTodoDataSourceImpl(),
  );

  if (useMockData) {
    getIt.registerSingleton<RemoteTodoDataSource>(
      MockRemoteTodoDataSource(),
    );
  } else {
    getIt.registerSingleton<RemoteTodoDataSource>(
      RemoteTodoDataSourceImpl(getIt<Dio>()),
    );
  }

  getIt.registerSingleton<TodoRepository>(
    TodoRepositoryImpl(
      localDataSource: getIt<LocalTodoDataSource>(),
      remoteDataSource: getIt<RemoteTodoDataSource>(),
      networkInfo: getIt<NetworkInfo>(),
    ),
  );

  getIt.registerSingleton<GetTodosUseCase>(
    GetTodosUseCase(getIt<TodoRepository>()),
  );
  getIt.registerSingleton<AddTodoUseCase>(
    AddTodoUseCase(getIt<TodoRepository>()),
  );
  getIt.registerSingleton<UpdateTodoUseCase>(
    UpdateTodoUseCase(getIt<TodoRepository>()),
  );
  getIt.registerSingleton<DeleteTodoUseCase>(
    DeleteTodoUseCase(getIt<TodoRepository>()),
  );

  getIt.registerSingleton<TodoBloc>(
    TodoBloc(
      getTodosUseCase: getIt<GetTodosUseCase>(),
      addTodoUseCase: getIt<AddTodoUseCase>(),
      todoRepository: getIt<TodoRepository>(),
    ),
  );

  getIt.registerSingleton<SyncDataSource>(
    SyncDataSourceImpl(
      remoteDataSource: getIt<RemoteTodoDataSource>(),
      localDataSource: getIt<LocalTodoDataSource>(),
      networkInfo: getIt<NetworkInfo>(),
    ),
  );

  getIt.registerSingleton<SyncRepository>(
    SyncRepositoryImpl(getIt<SyncDataSource>()),
  );

  getIt.registerSingleton<SyncDataUseCase>(
    SyncDataUseCase(getIt<SyncRepository>()),
  );

  getIt.registerSingleton<SyncBloc>(
    SyncBloc(syncDataUseCase: getIt<SyncDataUseCase>()),
  );
}
