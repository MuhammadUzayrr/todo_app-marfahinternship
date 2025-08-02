import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/model/task_model.dart';
import '../../viewmodel/task_viewmodel.dart';
import 'task_detail_screen.dart';

class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskVM = Provider.of<TaskViewModel>(context);
    final tasks = taskVM.tasks;

    return Scaffold(
      appBar: AppBar(
        title: Text("My Tasks"),centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => TaskDetailScreen()),
              );
            },
          )
        ],
      ),
      body: tasks.isEmpty
          ? Center(child: Text("No tasks yet. Add one!"))
          : ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (_, index) {
          final task = tasks[index];
          return ListTile(
            leading: Checkbox(
              value: task.isCompleted,
              onChanged: (val) {
                final updatedTask = Task(
                  id: task.id,
                  title: task.title,
                  description: task.description,
                  dueDate: task.dueDate,
                  priority: task.priority,
                  isCompleted: val ?? false,
                );
                taskVM.updateTask(updatedTask);
              },
            ),
            title: Text(
              task.title,
              style: TextStyle(
                decoration: task.isCompleted
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
            ),
            subtitle: Text(
              "Due: ${task.dueDate.toLocal().toString().split(' ')[0]}",
            ),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => taskVM.deleteTask(task.id),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TaskDetailScreen(existingTask: task),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
