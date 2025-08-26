import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/tasks.dart';

class TodoRepository {
  final CollectionReference _todoRef =
  FirebaseFirestore.instance.collection('todos');

  /// Add new todo with generated id
  Future<void> addTodo(TodoTask todo) async {
    try {
      // generate a new doc ref
      final docRef = _todoRef.doc();
      final newTodo = todo.copyWith(id: docRef.id);

      await docRef.set(newTodo.toMap()); // save with generated id
    } catch (e) {
      throw Exception("Failed to add task: $e");
    }
  }

  /// Fetch all todos
  Future<List<TodoTask>> fetchTodos() async {
    try {
      final snapshot = await _todoRef.get();
      return snapshot.docs
          .map((doc) => TodoTask.fromMap(
        doc.data() as Map<String, dynamic>,
        doc.id,
      ))
          .toList();
    } catch (e) {
      throw Exception("Failed to fetch tasks: $e");
    }
  }
}
