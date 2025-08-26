import 'package:cloud_firestore/cloud_firestore.dart';

class TodoTask {
  final String? id;
  final String? taskName;
  final String? taskDescription;
  final String? taskCategory;
  final String? taskRepeat;
  final String? taskDate;
 //// final DateTime? taskTime;
  final bool? isCompleted;

   TodoTask({
    this.id,
    this.taskName,
    this.taskDescription,
    this.taskCategory,
    this.taskRepeat,
    this.taskDate,
 //   this.taskTime,
     this.isCompleted
  });

  // Convert Task to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id, // 👈 store Firestore doc id also
      'taskName': taskName,
      'taskDescription': taskDescription,
      'taskCategory': taskCategory,
      'taskRepeat': taskRepeat,
      'taskDate': taskDate,
    //  'taskTime': taskTime!= null ? Timestamp.fromDate(taskTime!) : null,
      'isCompleted': isCompleted,
    };
  }

  // Create Task from Firestore document
  factory TodoTask.fromMap(Map<String, dynamic> map, String documentId) {
    return TodoTask(
      id: documentId,
      taskName: map['taskName'] as String?,
      taskDescription: map['taskDescription'] as String?,
      taskCategory: map['taskCategory'] as String?,
      taskRepeat: map['taskRepeat'] as String?,
      taskDate: map['taskDate'] as String?,
/*        taskTime: map['taskTime'] != null
            ? (map['taskTime'] as Timestamp).toDate()
            : null,*/
     // taskTime: map['taskTime'] as Timestamp?.toDate(): null,
      isCompleted: map['isCompleted'] as bool?,
    );
  }
  TodoTask copyWith({
    String? id,
    String? taskName,
    String? taskDescription,
    String? taskCategory,
    String? taskRepeat,
    String? taskDate,

    bool? isCompleted,
  }) {
    return TodoTask(
      id: id ?? this.id,
      taskName: taskName ?? this.taskName,
      taskDescription: taskDescription ?? this.taskDescription,
      taskCategory: taskCategory ?? this.taskCategory,
      taskRepeat: taskRepeat ?? this.taskRepeat,
      taskDate: taskDate ?? this.taskDate,
   //   taskTime: taskTime ?? this.taskTime,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  String toString() {
    return 'TodoTask{id: $id, taskName: $taskName, taskDescription: $taskDescription, taskCategory: $taskCategory, taskRepeat: $taskRepeat, taskDate: $taskDate,  isCompleted: $isCompleted}';
  }
}
