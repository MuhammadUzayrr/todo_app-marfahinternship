import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/viewmodel/auth_viewmodel.dart';


class SignupScreen extends StatefulWidget {
  const SignupScreen({Key? key}) : super(key: key);

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  bool isLoading = false;

  void signUpUser(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      setState(() => isLoading = true);
      bool success = await Provider.of<AuthViewModel>(context, listen: false)
          .signUp(email, password);
      setState(() => isLoading = false);

      if (success) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        final error = Provider.of<AuthViewModel>(context, listen: false).error;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error ?? "Signup failed")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign Up"),centerTitle: true, backgroundColor: Colors.blueAccent,),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text('SignUp', style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold, color: Colors.blueAccent),),
              TextFormField(
                decoration: InputDecoration(labelText: 'Email',prefixIcon: Icon(Icons.email),),
                keyboardType: TextInputType.emailAddress,
                validator: (val) => val != null && val.contains('@')
                    ? null
                    : 'Enter a valid email',
                onChanged: (val) => email = val,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Password',prefixIcon: Icon(Icons.password),),
                obscureText: true,
                validator: (val) =>
                val != null && val.length >= 6 ? null : 'Min 6 chars',
                onChanged: (val) => password = val,
              ),
              SizedBox(height: 20),


              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton.icon(
                  onPressed: () {
                    signUpUser(context);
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
                  label: Text('SignUp'),

                ),
              ),
              TextButton(
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, '/login'),
                child: Text("Already have an account? Login", style: TextStyle(color: Colors.blueAccent),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
