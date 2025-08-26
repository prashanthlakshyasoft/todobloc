part of 'todo_bloc.dart';

@immutable
sealed class TodoState {}

final class TodoInitial extends TodoState {}
final class TodoLoading extends TodoState {}
final class TodoLoaded extends TodoState {
  final List<TodoTask> todotaskslist;
   TodoLoaded(this.todotaskslist);
}
final class TodoError extends TodoState {
  final String error;
  TodoError(this.error);
}
final class TodoSuccess extends TodoState {
  final String sucess;
  TodoSuccess(this.sucess);
}