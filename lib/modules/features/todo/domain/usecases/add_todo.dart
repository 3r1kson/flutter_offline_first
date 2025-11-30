import 'package:dartz/dartz.dart';
import '../entities/todo_entity.dart';
import '../repositories/todo_repository.dart';

class AddTodoUseCase {
  final TodoRepository repository;

  AddTodoUseCase(this.repository);

  Future<Either<Exception, TodoEntity>> call(TodoEntity todo) {
    return repository.addTodo(todo);
  }
}
