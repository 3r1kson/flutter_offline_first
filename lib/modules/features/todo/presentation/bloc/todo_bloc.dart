import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_offline_first/modules/features/todo/domain/usecases/get_todo.dart';
import 'package:uuid/uuid.dart';
import '../../domain/entities/todo_entity.dart';
import '../../domain/usecases/add_todo.dart';
import '../../domain/repositories/todo_repository.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final GetTodosUseCase getTodosUseCase;
  final AddTodoUseCase addTodoUseCase;
  final TodoRepository todoRepository;

  TodoBloc({
    required this.getTodosUseCase,
    required this.addTodoUseCase,
    required this.todoRepository,
  }) : super(const TodoInitial()) {
    on<GetTodosEvent>(_onGetTodos);
    on<AddTodoEvent>(_onAddTodo);
    on<UpdateTodoEvent>(_onUpdateTodo);
    on<DeleteTodoEvent>(_onDeleteTodo);
  }

  Future<void> _onGetTodos(GetTodosEvent event, Emitter<TodoState> emit) async {
    emit(const TodoLoading());
    final result = await getTodosUseCase();
    result.fold(
      (exception) => emit(TodoError(exception.toString())),
      (todos) => emit(TodoLoaded(todos)),
    );
  }

  Future<void> _onAddTodo(AddTodoEvent event, Emitter<TodoState> emit) async {
    final newTodo = TodoEntity(
      id: const Uuid().v4(),
      title: event.title,
      description: event.description,
      isCompleted: false,
      createdAt: DateTime.now(),
    );

    final result = await addTodoUseCase(newTodo);
    result.fold(
      (exception) => emit(TodoError(exception.toString())),
      (_) {
        emit(const TodoActionSuccess('Todo added successfully'));
        add(const GetTodosEvent());
      },
    );
  }

  Future<void> _onUpdateTodo(UpdateTodoEvent event, Emitter<TodoState> emit) async {
    final result = await todoRepository.updateTodo(event.todo);
    result.fold(
      (exception) => emit(TodoError(exception.toString())),
      (_) {
        emit(const TodoActionSuccess('Todo updated successfully'));
        add(const GetTodosEvent());
      },
    );
  }

  Future<void> _onDeleteTodo(DeleteTodoEvent event, Emitter<TodoState> emit) async {
    final result = await todoRepository.deleteTodo(event.id);
    result.fold(
      (exception) => emit(TodoError(exception.toString())),
      (_) {
        emit(const TodoActionSuccess('Todo deleted successfully'));
        add(const GetTodosEvent());
      },
    );
  }
}
