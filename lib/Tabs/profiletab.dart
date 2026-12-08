import 'package:flutter/material.dart';
import 'package:assignment1/screens/Login_Screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class profiletab extends StatefulWidget {
  const profiletab({super.key});

  @override
  State<profiletab>
  createState() => ProfileTabState();
}

class ProfileTabState extends State<profiletab> {
  TextEditingController
  nameController = TextEditingController();
  TextEditingController
  emailController = TextEditingController();
  TextEditingController
  phoneController = TextEditingController();
  TextEditingController
  passwordController = TextEditingController();

  bool edit = false;

  @override
  void initState() {
    super.initState();
    loadDetails();
  }

  void loadDetails() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    nameController.text = prefs.getString('name') ?? '';
    emailController.text = prefs.getString('email') ?? '';
    phoneController.text = prefs.getString('phone') ?? '';
    passwordController.text = prefs.getString('password') ?? '';

    setState(() {});
  }

  void saveDetails() async {
    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String phone = phoneController.text.trim();
    String password = passwordController.text;

    if (name.isEmpty || email.isEmpty ||
        phone.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all details")),
      );
      return;
    }

    if (name.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Name must have 3 characters")),
      );
      return;
    }

    if (!email.contains("@") || !email.contains(".")) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Enter valid email")),
      );
      return;
    }

    if (phone.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Enter 10 digit number")),
      );
      return;
    }

    if (password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Password must have 6 characters")),
      );
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('name', name);
    await prefs.setString('email', email);
    await prefs.setString('phone', phone);
    await prefs.setString('password', password);

    if (!mounted) return;

    setState(() {
      edit = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Profile Updated Successfully")),
    );
  }

  void logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
          (route) => false,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(height: 20),

            CircleAvatar(
              radius: 45,
              child: Icon(Icons.person,
                  size: 50),
            ),

            SizedBox(height: 20),

            Text(
              "My Profile",
              style: TextStyle(fontSize: 24),
            ),

            SizedBox(height: 30),

            TextField(
              controller: nameController,
              enabled: edit,
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            TextField(
              controller: emailController,
              enabled: edit,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            TextField(
              controller: phoneController,
              enabled: edit,
              keyboardType: TextInputType.phone,
              maxLength: 10,
              decoration: InputDecoration(
                labelText: "Phone Number",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: passwordController,
              enabled: edit,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                if (edit) {
                  saveDetails();
                } else {
                  setState(() {
                    edit = true;
                  });
                }
              },
              child: Text(
                  edit ?
                  "Save Details" : "Edit Profile"),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: logout,
              child: Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}