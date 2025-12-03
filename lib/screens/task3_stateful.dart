
import 'package:flutter/material.dart';

class Task3Stateful extends StatefulWidget {
  const Task3Stateful({super.key});

  @override
  State<Task3Stateful> createState() => _Task3StatefulState();
}

class _Task3StatefulState extends State<Task3Stateful> {
  int value = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 3 - Counter")),
      body: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.remove, size: 30),
              onPressed: () => setState(() => value--),
            ),
            Text("$value", style: const TextStyle(fontSize: 28)),
            IconButton(
              icon: const Icon(Icons.add, size: 30),
              onPressed: () => setState(() => value++),
            ),
          ],
        ),
      ),
    );
  }
}
