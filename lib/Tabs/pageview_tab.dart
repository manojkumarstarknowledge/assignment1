import 'package:flutter/material.dart';
import 'package:assignment1/screens/Login_Screen.dart';
import 'package:assignment1/Tabs/profiletab.dart';

class pageview_tab extends StatelessWidget {
  const pageview_tab ({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView(
      children: [
        Container(
          color: Colors.blueAccent,
          child: const Center(
            child: Text(
              "Page 1",
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
              ),
            ),
          ),
        ),

        Container(
          color: Colors.deepPurple,
          child: const Center(
            child: Text(
              "Page 2",
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
              ),
            ),
          ),
        ),

        Container(
          color: Colors.orange,
          child: const Center(
            child: Text(
              "Page 3",
              style: TextStyle(
                fontSize: 24,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}