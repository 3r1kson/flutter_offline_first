import 'package:flutter_offline_first/core/database/hive_service.dart';
import 'package:flutter_offline_first/core/network/errors/exceptions.dart';
import 'package:hive/hive.dart';
import '../models/todo_model.dart';

abstract class LocalTodoDataSource {
  Future<List<TodoModel>> getTodos();
  Future<TodoModel> addTodo(TodoModel todo);
  Future<TodoModel> updateTodo(TodoModel todo);
  Future<void> deleteTodo(String id);
  Future<List<TodoModel>> getUnsyncedTodos();
}

class LocalTodoDataSourceImpl implements LocalTodoDataSource {
  @override
  Future<List<TodoModel>> getTodos() async {
    try {
      final box = HiveService.getTodoBox();
      final todos = box.values.cast<Map<String, dynamic>>().toList();
      return todos.map((todo) => TodoModel.fromJson(todo)).toList();
    } catch (e) {
      throw CacheException('Failed to get todos: $e');
    }
  }

  @override
  Future<TodoModel> addTodo(TodoModel todo) async {
    try {
      final box = HiveService.getTodoBox();
      await box.put(todo.id, todo.toJson());
      return todo;
    } catch (e) {
      throw CacheException('Failed to add todo: $e');
    }
  }

  @override
  Future<TodoModel> updateTodo(TodoModel todo) async {
    try {
      final box = HiveService.getTodoBox();
      await box.put(todo.id, todo.toJson());
      return todo;
    } catch (e) {
      throw CacheException('Failed to update todo: $e');
    }
  }

  @override
  Future<void> deleteTodo(String id) async {
    try {
      final box = HiveService.getTodoBox();
      await box.delete(id);
    } catch (e) {
      throw CacheException('Failed to delete todo: $e');
    }
  }

  @override
  Future<List<TodoModel>> getUnsyncedTodos() async {
    try {
      final box = HiveService.getTodoBox();
      final todos = box.values.cast<Map<String, dynamic>>().toList();
      return todos
          .map((todo) => TodoModel.fromJson(todo))
          .where((todo) => !todo.isSynced)
          .toList();
    } catch (e) {
      throw CacheException('Failed to get unsynced todos: $e');
    }
  }
}
