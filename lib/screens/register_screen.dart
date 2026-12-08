import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:assignment1/screens/Login_Screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => RegisterScreenState();
}
class RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();


  TextEditingController
  nameCtrl = TextEditingController();
  TextEditingController
  emailCtrl = TextEditingController();
  TextEditingController
  phoneCtrl = TextEditingController();
  TextEditingController
  passCtrl = TextEditingController();
  TextEditingController
  confirmPassCtrl = TextEditingController();

  void registerUser() async {
    if (formKey.currentState!.validate()) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      await prefs.setString('name', nameCtrl.text);
      await prefs.setString('email', emailCtrl.text);
      await prefs.setString('phone', phoneCtrl.text);
      await prefs.setString('password', passCtrl.text);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Account Created")),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder:
            (context) => LoginScreen()),
      );
    }
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passCtrl.dispose();
    confirmPassCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(height: 20),
              TextFormField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter your name";
                  }
                  if (value.trim().length < 3) {
                    return "Name must have 3 characters";
                  }
                  return null;
                },
              ),

              SizedBox(height: 15),
              TextFormField(
                controller: emailCtrl,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter your email";
                  }
                  if (!value.contains("@") || !value.contains(".")) {
                    return "Enter valid email";
                  }
                  return null;
                },
              ),

              SizedBox(height: 15),
              TextFormField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter phone number";
                  }
                  if (value.length != 10) {
                    return "Enter 10 digit number";
                  }
                  return null;
                },
              ),

              SizedBox(height: 15),
              TextFormField(
                controller: passCtrl,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter password";
                  }
                  if (value.length < 6) {
                    return "Password must have 6 characters";
                  }
                  return null;
                },
              ),


              SizedBox(height: 15),
              TextFormField(
                controller: confirmPassCtrl,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value != passCtrl.text) {
                    return "Passwords do not match";
                  }
                  return null;
                },
              ),


              SizedBox(height: 25),
              ElevatedButton(
                onPressed: registerUser,
                child: Text("Create Account"),
              ),


              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => LoginScreen(),
                    ),
                  );
                },
                child: Text("Already have an account? Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}