part of 'todo_bloc.dart';


@immutable
sealed class TodoEvent {}


class AddTodoTask extends TodoEvent{
  final TodoTask todoTask;
  AddTodoTask(this.todoTask);
}
class UpdateTodoTask extends TodoEvent{
  final TodoTask todoTask;
  final String documentId;
  UpdateTodoTask(this.todoTask, this.documentId);
}
class   DeleteTodoTask extends TodoEvent{
  final String documentId;
  DeleteTodoTask(this.documentId);
}

class LoadTodosEvent extends TodoEvent {
  final List<TodoTask> todolistTask;
  LoadTodosEvent(this.todolistTask);
}
/*class LoadTodosEvent extends TodoEvent {
  final List<TodoTask> todolistTask;
  LoadTodosEvent(this.todolistTask)
}*/

