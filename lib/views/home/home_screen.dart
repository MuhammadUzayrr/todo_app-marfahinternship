import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/viewmodel/task_viewmodel.dart';
import 'package:todo_app/views/home/task_list_screen.dart';
import 'package:todo_app/views/profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const TaskListScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final taskVM = Provider.of<TaskViewModel>(context);
    final today = DateTime.now();
    final todayTasks = taskVM.tasks.where((task) =>
    task.dueDate.year == today.year &&
        task.dueDate.month == today.month &&
        task.dueDate.day == today.day).toList();
    final now = DateTime.now();
    final date = "${now.day}/${now.month}/${now.year}";


    return Scaffold(
      appBar: AppBar(
        elevation: 5,
        centerTitle: true,backgroundColor: Colors.blueAccent,
        title: Text("Task Manager", ),

      ),

      body: _currentIndex == 0
          ? Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome!", style: TextStyle(fontSize: 22)),
            SizedBox(height: 4),
            Text("Today's Date: $date"),
            SizedBox(height: 20),
            Card(
              color: Colors.lightBlueAccent,
              child: ListTile(
                title: Text("${todayTasks.length} Tasks Today"),
                subtitle: Text("Tap below to manage your tasks"),
                trailing: Icon(Icons.arrow_forward),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TaskListScreen(),
                  ),
              ),)
            ),

          ],
        ),
      )
          : _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
