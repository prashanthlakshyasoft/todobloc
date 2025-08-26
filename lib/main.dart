import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todobloc/repositories/todo_repository.dart';
import 'package:todobloc/screens/add_task.dart';
import 'package:todobloc/screens/todo_list.dart';
import 'blocs/addtask/todo_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyDmEJRyWTryNfSfM4FIswY6FQJkXHj8ER8',
      appId: '1:798348385949:web:a7f929458cc2ea27df7e74',
      messagingSenderId: '798348385949',
      projectId: 'todobloc-5818a',
      authDomain: 'todobloc-5818a.firebaseapp.com',
      storageBucket: 'todobloc-5818a.firebasestorage.app',
      measurementId: 'G-4RES561J9C',
    ),
  );

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => TodoBloc(TodoRepository()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo Bloc Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  TodoList(), // ✅ inside the MultiBlocProvider now
    );
  }
}
