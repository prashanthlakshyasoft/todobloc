import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/addtask/todo_bloc.dart';
import '../models/tasks.dart';

class TodoList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todos")),

      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state is TodoLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TodoLoaded) {
            final todos = state.todotaskslist; // ✅ coming from Firestore via Bloc
            if (todos.isEmpty) {
              return const Center(child: Text("No todos yet"));
            }
            return ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                print('dasdsdasdas  $todo');
                return ListTile(
                  title: Text(todo.taskName ?? "Untitled"),
                  subtitle: Text(todo.taskDescription ?? ""),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      context.read<TodoBloc>().add(DeleteTodoTask(todo.id!));
                    },
                  ),
                );
              },
            );
          } else if (state is TodoError) {
            return Center(child: Text("Error: ${state.error}"));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
