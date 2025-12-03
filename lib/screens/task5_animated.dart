
import 'package:flutter/material.dart';

class Task5Animated extends StatefulWidget {
  const Task5Animated({super.key});

  @override
  State<Task5Animated> createState() => _Task5AnimatedState();
}

class _Task5AnimatedState extends State<Task5Animated> {
  double size = 100;
  Color color = Colors.red;
  double radius = 8;

  void animate() {
    setState(() {
      size = size == 100 ? 180 : 100;
      radius = radius == 8 ? 50 : 8;
      color = color == Colors.red ? Colors.blue : Colors.red;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 5 - AnimatedContainer")),
      body: Center(
        child: GestureDetector(
          onTap: animate,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
        ),
      ),
    );
  }
}
