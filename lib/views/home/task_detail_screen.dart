import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todo_app/model/task_model.dart';

import '../../viewmodel/task_viewmodel.dart';

class TaskDetailScreen extends StatefulWidget {
  final Task? existingTask;

  const TaskDetailScreen({super.key, this.existingTask});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  final _formKey = GlobalKey<FormState>();
  late String title;
  late String description;
  DateTime? dueDate;
  String priority = "Normal";

  @override
  void initState() {
    super.initState();
    if (widget.existingTask != null) {
      title = widget.existingTask!.title;
      description = widget.existingTask!.description;
      dueDate = widget.existingTask!.dueDate;
      priority = widget.existingTask!.priority;
    } else {
      title = '';
      description = '';
      dueDate = DateTime.now();
    }
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: dueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => dueDate = picked);
  }

  Future<void> _submit(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      final taskVM = Provider.of<TaskViewModel>(context, listen: false);

      if (widget.existingTask != null) {
        final updatedTask = Task(
          id: widget.existingTask!.id,
          title: title,
          description: description,
          dueDate: dueDate!,
          priority: priority,
          isCompleted: widget.existingTask!.isCompleted,
        );
        await taskVM.updateTask(updatedTask);
      } else {
        final docRef = FirebaseFirestore.instance.collection('tasks').doc();
        final newTask = Task(
          id: docRef.id,
          title: title,
          description: description,
          dueDate: dueDate!,
          priority: priority,
        );
        await docRef.set(newTask.toMap());
      }

      Navigator.pop(context);
    }
  }

  void _deleteTask() async {
    final taskVM = Provider.of<TaskViewModel>(context, listen: false);
    await taskVM.deleteTask(widget.existingTask!.id);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingTask != null;

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blueAccent,centerTitle: true,
        title: Text(isEditing ? "Edit Task" : "Add Task"),
        actions: [
          if (isEditing)
            IconButton(
              icon: Icon(Icons.delete),
              onPressed: _deleteTask,
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                initialValue: title,
                decoration: InputDecoration(labelText: "Title"),
                validator: (val) =>
                val != null && val.isNotEmpty ? null : "Required",
                onChanged: (val) => title = val,
              ),
              TextFormField(
                initialValue: description,
                decoration: InputDecoration(labelText: "Description"),
                maxLines: 3,
                onChanged: (val) => description = val,
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text("Due Date: ${DateFormat('yyyy-MM-dd').format(dueDate!)}"),
                trailing: Icon(Icons.calendar_today),
                onTap: _pickDate,
              ),
              DropdownButtonFormField(
                value: priority,
                decoration: InputDecoration(labelText: "Priority"),
                items: ['Low', 'Normal', 'High']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => priority = val!),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton.icon(
                  onPressed: () {
                    _submit(context);
                  },
                  style: ElevatedButton.styleFrom(
                    iconColor: Colors.white70,
                    minimumSize: Size(220, 36),
                    backgroundColor:
                    Colors.blueAccent,
                    foregroundColor: Colors.black,
                    padding: EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 5, // Shadow effect
                  ),
                  label: Text(isEditing ? "Update Task" : "Add Task"),

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
