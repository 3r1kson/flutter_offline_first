import 'package:dartz/dartz.dart';
import 'package:flutter_offline_first/core/network/network_info.dart';
import '../../domain/entities/todo_entity.dart';
import '../../domain/repositories/todo_repository.dart';
import '../datasources/local_datasource.dart';
import '../datasources/remote_datasource.dart';
import '../models/todo_model.dart';

class TodoRepositoryImpl implements TodoRepository {
  final LocalTodoDataSource localDataSource;
  final RemoteTodoDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  TodoRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Exception, List<TodoEntity>>> getTodos() async {
    try {
      final isConnected = await networkInfo.isConnected;

      if (isConnected) {
        final remoteTodos = await remoteDataSource.getTodos();
        for (var todo in remoteTodos) {
          await localDataSource.updateTodo(todo.copyWith(isSynced: true));
        }
        return Right(remoteTodos);
      } else {
        final localTodos = await localDataSource.getTodos();
        return Right(localTodos);
      }
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, TodoEntity>> addTodo(TodoEntity todo) async {
    try {
      final todoModel = TodoModel(
        id: todo.id,
        title: todo.title,
        description: todo.description,
        isCompleted: todo.isCompleted,
        createdAt: todo.createdAt,
        updatedAt: todo.updatedAt,
        isSynced: false,
      );

      await localDataSource.addTodo(todoModel);

      final isConnected = await networkInfo.isConnected;
      if (isConnected) {
        final remoteTodo = await remoteDataSource.addTodo(todoModel);
        await localDataSource.updateTodo(remoteTodo.copyWith(isSynced: true));
        return Right(remoteTodo);
      } else {
        return Right(todoModel);
      }
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, TodoEntity>> updateTodo(TodoEntity todo) async {
    try {
      final todoModel = TodoModel(
        id: todo.id,
        title: todo.title,
        description: todo.description,
        isCompleted: todo.isCompleted,
        createdAt: todo.createdAt,
        updatedAt: DateTime.now(),
        isSynced: false,
      );

      await localDataSource.updateTodo(todoModel);

      final isConnected = await networkInfo.isConnected;
      if (isConnected) {
        final remoteTodo = await remoteDataSource.updateTodo(todoModel);
        await localDataSource.updateTodo(remoteTodo.copyWith(isSynced: true));
        return Right(remoteTodo);
      } else {
        return Right(todoModel);
      }
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, void>> deleteTodo(String id) async {
    try {
      await localDataSource.deleteTodo(id);

      final isConnected = await networkInfo.isConnected;
      if (isConnected) {
        await remoteDataSource.deleteTodo(id);
      }
      return const Right(null);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }
}
