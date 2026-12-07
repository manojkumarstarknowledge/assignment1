import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class api_tab extends StatefulWidget {
  const api_tab({super.key});

  @override
  State<api_tab> createState() => Tab3State();
}

class Tab3State extends State<api_tab> {

  List data = [];
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  void fetchData() async {
    setState(() {
      loading = true;
      error = "";
    });

    try {
      var api = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/users"),
      );

      if (!mounted) return;

      if (api.statusCode == 200) {
        setState(() {
          data = jsonDecode(api.body);
          loading = false;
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
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (error.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(error),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: fetchData,
              child: const Text("Retry"),
            ),
          ],
        ),
      );
    }

    if (data.isEmpty) {
      return const Center(
        child: Text("No users found"),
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