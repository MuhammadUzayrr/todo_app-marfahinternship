import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/viewmodel/auth_viewmodel.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';
  bool isLoading = false;

  void loginUser(BuildContext context) async {
    if (_formKey.currentState!.validate()) {
      setState(() => isLoading = true);
      bool success = await Provider.of<AuthViewModel>(context, listen: false)
          .login(email, password);
      setState(() => isLoading = false);

      if (success) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        final error = Provider.of<AuthViewModel>(context, listen: false).error;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error ?? "Login failed")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(centerTitle: true,
        title: Text("Login"),
      backgroundColor: Colors.blueAccent,
      elevation: 10,),

      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Welcome', style: TextStyle(color: Colors.blueAccent,fontWeight: FontWeight.bold, fontSize: 38),),
                  SizedBox(height: 20,),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Email',
                      prefixIcon: Icon(Icons.email),),
                    keyboardType: TextInputType.emailAddress,
              
                    validator: (val) => val != null && val.contains('@')
                        ? null
                        : 'Enter a valid email',
                    onChanged: (val) => email = val,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.password),
                      labelText: 'Password',
                    ),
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
                        loginUser(context);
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
                      label: Text('Login'),

                    ),
                  ),


                  TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/forgot-password'),
                    child: Text("Forgot Password?",style: TextStyle(color: Colors.blueAccent),),
                  ),
                  TextButton(
                    onPressed: () =>
                        Navigator.pushReplacementNamed(context, '/signup'),
                    child: Text("Don't have an account? Sign up",style: TextStyle(color: Colors.blueAccent)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
