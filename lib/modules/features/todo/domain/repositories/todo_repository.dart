import 'package:dartz/dartz.dart';
import '../entities/todo_entity.dart';

abstract class TodoRepository {
  Future<Either<Exception, List<TodoEntity>>> getTodos();
  Future<Either<Exception, TodoEntity>> addTodo(TodoEntity todo);
  Future<Either<Exception, TodoEntity>> updateTodo(TodoEntity todo);
  Future<Either<Exception, void>> deleteTodo(String id);
}
