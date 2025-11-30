import 'package:flutter_offline_first/core/network/errors/exceptions.dart';
import 'package:flutter_offline_first/core/network/network_info.dart';

import '../../../todo/data/datasources/local_datasource.dart';
import '../../../todo/data/datasources/remote_datasource.dart';

abstract class SyncDataSource {
  Future<void> syncData();
}

class SyncDataSourceImpl implements SyncDataSource {
  final RemoteTodoDataSource remoteDataSource;
  final LocalTodoDataSource localDataSource;
  final NetworkInfo networkInfo;

  SyncDataSourceImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<void> syncData() async {
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      throw NetworkException('No internet connection');
    }

    try {
      // Get unsynced todos from local storage
      final unsyncedTodos = await localDataSource.getUnsyncedTodos();

      // Sync each unsynced todo
      for (var todo in unsyncedTodos) {
        try {
          final syncedTodo = await remoteDataSource.updateTodo(todo);
          await localDataSource.updateTodo(
            todo.copyWith(isSynced: true),
          );
        } catch (e) {
          // Continue with next todo if one fails
          continue;
        }
      }
    } catch (e) {
      throw ServerException('Sync failed: $e');
    }
  }
}
