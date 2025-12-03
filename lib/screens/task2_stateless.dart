
import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  final String text;
  final Color color;

  const CustomTitle({
    super.key,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: color,
      ),
    );
  }
}

class Task2Stateless extends StatelessWidget {
  const Task2Stateless({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 2 - Stateless Widget")),
      body: const Center(
        child: CustomTitle(
          text: "Hello from Custom Widget",
          color: Colors.blue,
        ),
      ),
    );
  }
}
