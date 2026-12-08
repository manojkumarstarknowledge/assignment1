import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class api_tab extends StatefulWidget {
  const api_tab({super.key});

  @override
  State<api_tab> createState() => Tab3State();
}

class Tab3State extends State<api_tab> {
  List users = [];
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    getUsers();
  }

  void getUsers() async {
    try {
      var response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/users"),
      );
      if (!mounted) return;

      if (response.statusCode == 200) {
        setState(() {
          users = jsonDecode(response.body);
          loading = false;
          error = "";
        });
      } else {
        setState(() {
          error = "Failed to load users";
          loading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        error = "Something went wrong";
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    if (loading) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }

    if (error.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(error),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  loading = true;
                  error = "";
                });
                getUsers();
              },
              child: Text("Retry"),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, index) {

        var user = users[index];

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