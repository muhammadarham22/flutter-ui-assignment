// Name: Muhammad Arham
// Roll Number: BSSE-2380241

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false, home: ToDoUI());
  }
}

class ToDoUI extends StatelessWidget {
  const ToDoUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ToDo List"), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          const Text(
            "My Tasks",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const Divider(),

          Expanded(
            child: ListView(
              children: const [
                Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Checkbox(value: true, onChanged: null),
                    title: Text("Complete Flutter Assignment"),
                  ),
                ),
                Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Checkbox(value: false, onChanged: null),
                    title: Text("Submit Lab Report"),
                  ),
                ),
                Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Checkbox(value: false, onChanged: null),
                    title: Text("Practice UI Design"),
                  ),
                ),
                Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: Checkbox(value: true, onChanged: null),
                    title: Text("Read Flutter Documentation"),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: const [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Add new task...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(onPressed: null, child: Text("Add")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
