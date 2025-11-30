import 'package:dartz/dartz.dart';
import '../repositories/todo_repository.dart';

class DeleteTodoUseCase {
  final TodoRepository repository;

  DeleteTodoUseCase(this.repository);

  Future<Either<Exception, void>> call(String id) {
    return repository.deleteTodo(id);
  }
}
