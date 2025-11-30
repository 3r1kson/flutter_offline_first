import 'package:dio/dio.dart';
import 'package:flutter_offline_first/core/network/errors/exceptions.dart';
import '../models/todo_model.dart';

abstract class RemoteTodoDataSource {
  Future<List<TodoModel>> getTodos();
  Future<TodoModel> addTodo(TodoModel todo);
  Future<TodoModel> updateTodo(TodoModel todo);
  Future<void> deleteTodo(String id);
}

class RemoteTodoDataSourceImpl implements RemoteTodoDataSource {
  final Dio dio;
  static const String baseUrl = 'https://api.example.com';

  RemoteTodoDataSourceImpl(this.dio);

  @override
  Future<List<TodoModel>> getTodos() async {
    try {
      final response = await dio.get('$baseUrl/todos');
      if (response.statusCode == 200) {
        final todos = (response.data as List)
            .map((todo) => TodoModel.fromJson(todo))
            .toList();
        return todos;
      } else {
        throw ServerException('Failed to fetch todos: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException('Network error: ${e.message}');
    } catch (e) {
      throw ServerException('Error: $e');
    }
  }

  @override
  Future<TodoModel> addTodo(TodoModel todo) async {
    try {
      final response = await dio.post(
        '$baseUrl/todos',
        data: todo.toJson(),
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        return TodoModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to add todo: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException('Network error: ${e.message}');
    } catch (e) {
      throw ServerException('Error: $e');
    }
  }

  @override
  Future<TodoModel> updateTodo(TodoModel todo) async {
    try {
      final response = await dio.put(
        '$baseUrl/todos/${todo.id}',
        data: todo.toJson(),
      );
      if (response.statusCode == 200) {
        return TodoModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to update todo: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException('Network error: ${e.message}');
    } catch (e) {
      throw ServerException('Error: $e');
    }
  }

  @override
  Future<void> deleteTodo(String id) async {
    try {
      final response = await dio.delete('$baseUrl/todos/$id');
      if (response.statusCode != 204 && response.statusCode != 200) {
        throw ServerException('Failed to delete todo: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw ServerException('Network error: ${e.message}');
    } catch (e) {
      throw ServerException('Error: $e');
    }
  }
}
