import '../models/todo_model.dart';
import 'remote_datasource.dart';

class MockRemoteTodoDataSource implements RemoteTodoDataSource {
  @override
  Future<List<TodoModel>> getTodos() async {
    await Future.delayed(const Duration(seconds: 1));
    return [];
  }

  @override
  Future<TodoModel> addTodo(TodoModel todo) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return todo.copyWith(isSynced: true);
  }

  @override
  Future<TodoModel> updateTodo(TodoModel todo) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return todo.copyWith(isSynced: true);
  }

  @override
  Future<void> deleteTodo(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
