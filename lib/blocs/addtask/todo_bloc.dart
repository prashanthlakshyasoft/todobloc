import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';

import '../../models/tasks.dart';
import '../../repositories/todo_repository.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository;
  final CollectionReference _todoRef =
  FirebaseFirestore.instance.collection('todos');
  StreamSubscription? _todosSubscription;

  TodoBloc(this.repository) : super(TodoInitial()) {
    on<TodoEvent>((event, emit) {
      // TODO: implement event handler
      on<AddTodoTask>(_onAddTodo);
//      on<LoadTodosEvent>(_onLoadTodos);

    });
  }

  Future<void> _onAddTodo(AddTodoTask event, Emitter<TodoState> emit) async {
    try {
      await repository.addTodo(event.todoTask);
      emit(TodoSuccess("Todo added successfully"));
    } catch (e) {
      emit(TodoError("Failed to add todo: $e"));
    }
  }

  //
  //
  //
  // void _onLoadTodos(LoadTodosEvent event, Emitter<TodoState> emit) async{
  //   _todosSubscription?.cancel(); // avoid  multiple listeners
  //   await repository.fetchTodos();
  //
  //   _todosSubscription = _todoRef.snapshots().listen((snapshot) {
  //     final todos = snapshot.docs
  //         .map((doc) => TodoTask.fromMap(doc.data() as Map<String, dynamic>, doc.id))
  //         .toList();
  //
  //     emit(TodoLoaded(todos)); // emit whenever Firestore updates
  //   });
  // }


  @override
  Future<void> close() {
    _todosSubscription?.cancel(); // clean up
    return super.close();
  }
}
