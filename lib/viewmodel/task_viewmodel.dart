import 'package:flutter/material.dart';
import 'package:todo_app/model/task_model.dart';
import 'package:todo_app/services/task_services.dart';


class TaskViewModel extends ChangeNotifier {
  final _service = TaskService();
  List<Task> tasks = [];

  TaskViewModel() {
    fetchTasks();
  }

  void fetchTasks() {
    _service.getTasks().listen((data) {
      tasks = data;
      notifyListeners();
    });
  }

  Future<void> addTask({
    required String title,
    required String description,
    required DateTime dueDate,
    required String priority,
  }) async {
    await _service.addTask(
      title: title,
      description: description,
      dueDate: dueDate,
      priority: priority,
    );
  }


  Future<void> deleteTask(String id) async {
    await _service.deleteTask(id);
  }

  Future<void> updateTask(Task task) async {
    await _service.updateTask(task);
  }




}
