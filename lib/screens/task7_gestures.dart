
import 'package:flutter/material.dart';

class Task7Gestures extends StatefulWidget {
  const Task7Gestures({super.key});

  @override
  State<Task7Gestures> createState() => _Task7GesturesState();
}

class _Task7GesturesState extends State<Task7Gestures> {
  Color bg = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(title: const Text("Task 7 - Gestures")),
      body: GestureDetector(
        onTap: () => setState(() => bg = Colors.green),
        onDoubleTap: () => setState(() => bg = Colors.blue),
        onLongPress: () => setState(() => bg = Colors.red),
        child: const Center(
          child: Text(
            "Tap / Double Tap / Long Press",
            style: TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}
