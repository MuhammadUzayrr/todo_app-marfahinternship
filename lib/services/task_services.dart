import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo_app/model/task_model.dart';

class TaskService {
  final _tasks = FirebaseFirestore.instance.collection('tasks');

  Future<void> addTask({
    required String title,
    required String description,
    required DateTime dueDate,
    required String priority,
  }) async {
    final docRef = _tasks.doc(); // Firestore generates unique ID
    final newTask = Task(
      id: docRef.id, // pass generated ID to required field
      title: title,
      description: description,
      dueDate: dueDate,
      priority: priority,
    );
    await docRef.set(newTask.toMap());
  }

  Future<void> deleteTask(String id) async {
    await _tasks.doc(id).delete();
  }

  Future<void> updateTask(Task task) async {
    await _tasks.doc(task.id).update(task.toMap());
  }

  Stream<List<Task>> getTasks() {
    return _tasks.snapshots().map(
          (snapshot) =>
          snapshot.docs.map((doc) => Task.fromMap(doc.data())).toList(),
    );
  }
}
