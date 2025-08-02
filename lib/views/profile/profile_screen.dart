import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/viewmodel/auth_viewmodel.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthViewModel>(context, listen: false).currentUser;

    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.person),
              title: Text(user?.email ?? 'No email'),
              subtitle: Text("Logged in user"),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                await Provider.of<AuthViewModel>(context, listen: false).logout();
                Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
              },
              icon: Icon(Icons.logout),
              label: Text("Logout"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
