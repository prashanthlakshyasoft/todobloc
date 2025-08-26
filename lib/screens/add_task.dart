import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:todobloc/blocs/addtask/todo_bloc.dart';
import 'package:todobloc/models/tasks.dart';

import '../repositories/todo_repository.dart';

class AddTask extends StatelessWidget {
//  const AddTask({super.key});
  final TextEditingController _taskNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _repeatController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  var todoRepository = TodoRepository();
  final  collectionid   = FirebaseFirestore.instance.collection('todos').doc();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Task'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // breakpoint for responsiveness
      //    bool isWide = constraints.maxWidth > 600;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child:Column(
              spacing: 16,
              children: [
                _buildTextField("Task Name",  _taskNameController),
    //            const SizedBox(height: 16),
                _buildTextField("Description", _descriptionController),
                _buildTextField("Category", _categoryController),
                _buildTextField("Repeat", _repeatController),
                //          const SizedBox(height: 16),
                _buildTextField("Task Date (yyyy-mm-dd)", _dateController),
        //        const SizedBox(height: 16),
                _buildTextField("Task Time (hh:mm)", _timeController),

                ElevatedButton(onPressed: (){
                  _addTask(context);
//  context.read<TodoBloc>().add(AddTodoEvent(todoTask));
  //    context.read<TodoBloc>().add(AddTodoEvent(to));
                }, child: Text("Add "))


              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {

          // handle save here
        },
        child: const Icon(Icons.save),
      ),
    );
  }

  // reusable textfield builder
  Widget _buildTextField(String hint, TextEditingController? controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Future<void> _addTask(BuildContext context) async {
    try {
      // parse date
    //  DateTime? parsedDate = parseDate(_dateController.text.trim());

      // parse time
//      DateTime? parsedTime = parseTime(_timeController.text.trim());

      TodoTask todoTask = TodoTask(
        id: collectionid.id,
        taskName: _taskNameController.text.trim(),
        taskDescription: _descriptionController.text.trim(),
        taskCategory: _categoryController.text.trim(),
        taskRepeat: _repeatController.text.trim(),
        taskDate:" parsedDate ?? DateTime.now()", // fallback to today
       // taskTime: parsedTime != null ? Timestamp.fromDate(parsedTime) : null,
        isCompleted: false,
      );

      // ✅ Make sure AddTask screen is inside BlocProvider<TodoBloc>
      context.read<TodoBloc>().add(AddTodoTask(todoTask));

      print('asdsadsad ${todoTask}');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Task Added Successfully")),
      );

      _taskNameController.clear();
      _descriptionController.clear();
      _categoryController.clear();
      _repeatController.clear();
      _dateController.clear();
      _timeController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
      print("❌ Error adding task: $e");
    }
  }

  }
/*

   */
/*   await FirebaseFirestore.instance.collection('tasks').add({
        'taskName': _taskNameController.text.trim(),
        'description': _descriptionController.text.trim(),
        'category': _categoryController.text.trim(),
        'repeat': _repeatController.text.trim(),
        'taskDate': _dateController.text.trim(), // store as string for now
        'taskTime': _timeController.text.trim(),
        'createdAt': FieldValue.serverTimestamp(),
        'isCompleted': false, // set to false by default'

      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Task Added Successfully")),
      );

      _taskNameController.clear();
      _descriptionController.clear();
      _categoryController.clear();
      _repeatController.clear();
      _dateController.clear();
      _timeController.clear();
    }catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

  }

}
*/
//import 'package:intl/intl.dart';

/// Accepts yyyy-MM-dd (with or without zero padding)
/*
DateTime? parseDate(String input) {
  try {
    // Normalize to yyyy-MM-dd by padding
    List<String> parts = input.split("-");
    if (parts.length == 3) {
      String formatted =
          "${parts[0].padLeft(4, '0')}-${parts[1].padLeft(2, '0')}-${parts[2].padLeft(2, '0')}";
      return DateFormat("yyyy-MM-dd").parseStrict(formatted);
    }
    return null;
  } catch (_) {
    return null;
  }
}

/// Accepts HH:mm (with or without zero padding)
DateTime? parseTime(String input) {
  try {
    List<String> parts = input.split(":");
    if (parts.length == 2) {
      int hour = int.parse(parts[0]);
      int minute = int.parse(parts[1]);
      return DateTime(1970, 1, 1, hour, minute); // dummy date
    }
    return null;
  } catch (_) {
    return null;
  }
}
*/
