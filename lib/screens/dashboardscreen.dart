import 'package:flutter/material.dart';
import 'package:assignment1/screens/Login_Screen.dart';
import 'package:assignment1/Tabs/profiletab.dart';
import 'package:assignment1/Tabs/pageview_tab.dart';
import 'package:assignment1/Tabs/expansion_tab.dart';
import 'package:assignment1/Tabs/api_tab.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> 
  createState() => DashboardPageState();
}

class DashboardPageState extends State<DashboardPage> {
  int currentIndex = 0;

  List screens = [
    expansiontab(),
    pageview_tab(),
    api_tab(),
    profiletab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),


      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blueAccent,
              ),


              child: Center(
                child: Text(
                  "Menu",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text("Home"),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  currentIndex = 0;
                });
              },
            ),

            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Logout"),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LoginScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.blueAccent,
        // unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Items",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.pages),
            label: "Pageview",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: "Users",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}