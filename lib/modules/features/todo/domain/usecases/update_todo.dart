import 'package:dartz/dartz.dart';
import '../entities/todo_entity.dart';
import '../repositories/todo_repository.dart';

class UpdateTodoUseCase {
  final TodoRepository repository;

  UpdateTodoUseCase(this.repository);

  Future<Either<Exception, TodoEntity>> call(TodoEntity todo) {
    return repository.updateTodo(todo);
  }
}
