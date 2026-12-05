import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:assignment1/screens/register_screen.dart';

class BottomNavigationPage extends StatefulWidget {
  const BottomNavigationPage({super.key});

  @override
  State<BottomNavigationPage>
  createState() => BottomNavigationPageState();
}

class BottomNavigationPageState extends State<BottomNavigationPage> {
  int currentIndex = 0;
  List screens = [
    const Tab1(),
    const Tab2(),
    const Tab3(),
    const Tab4(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "Bottom Navigation",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Tab1",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pages),
            label: "Tab2",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: "Tab3",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Tab4",
          ),
        ],
      ),
    );
  }
}




class Tab1 extends StatelessWidget {
  const Tab1({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [

        ExpansionTile(
          title: Text("Item 1"),
          children: [
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Details for Item 1"),
            ),
          ],
        ),

        ExpansionTile(
          title: Text("Item 2"),
          children: [
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Details for Item 2"),
            ),
          ],
        ),

        ExpansionTile(
          title: Text("Item 3"),
          children: [
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Details for Item 3"),
            ),
          ],
        ),
      ],
    );
  }
}


class Tab2 extends StatelessWidget {
  const Tab2({super.key});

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
                  color: Colors.white),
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
                  color: Colors.white),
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
                  color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}




class Tab3 extends StatefulWidget {
  const Tab3({super.key});
  @override
  State<Tab3> createState() => Tab3State();
}
class Tab3State extends State<Tab3> {
  List data = [];
  @override
  void initState() {
    super.initState();
    fetchData();
  }
  void fetchData() async {
    var res = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/users"),
    );
    if (res.statusCode == 200) {
      setState(() {
        data = jsonDecode(res.body);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }
    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (context, index) {
        var user = data[index];
        return ListTile(
          leading: CircleAvatar(
            child: Text(user['id'].toString()),
          ),
          title: Text(user['name']),
          subtitle: Text(user['phone']),
        );
      },
    );
  }
}




class Tab4 extends StatelessWidget {
  const Tab4({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 45,
            child: Icon(
                Icons.person,
                size: 45),
          ),


          const SizedBox(height: 15),
          Text(
            RegisterScreen.Name,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold),
          ),


          const SizedBox(height: 5),
          Text(
            RegisterScreen.Email,
            style: const TextStyle(
                fontSize: 16),
          ),
        ],
      ),
    );
  }
}

