import 'package:flutter/material.dart';
import 'package:assignment1/screens/Login_Screen.dart';
import 'package:assignment1/Tabs/profiletab.dart';

class pageview_tab extends StatelessWidget {
  const pageview_tab ({super.key});

  @override
  Widget build(BuildContext context) {
    return
      PageView(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(20),
            color: Colors.blueAccent,
          ),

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
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(20),
          ),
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
          decoration: BoxDecoration(
          border: Border.all(color: Colors.orange),
          borderRadius: BorderRadius.circular(20),
          color: Colors.orange,),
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