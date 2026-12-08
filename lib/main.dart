import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:assignment1/screens/Login_Screen.dart';
import 'package:assignment1/screens/dashboardscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  var prefs = await SharedPreferences.getInstance();
  var login = prefs.getBool('isLoggedIn') ?? false;

  runApp(
      MaterialApp(
    debugShowCheckedModeBanner: false,
    home:
    login ? DashboardPage() : LoginScreen(),
  )
  );
}
