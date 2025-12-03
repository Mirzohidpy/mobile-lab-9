
import 'package:flutter/material.dart';

class Task1Widgets extends StatelessWidget {
  const Task1Widgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 1 - Widgets")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(
            6,
            (i) => Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: Colors.primaries[i % Colors.primaries.length],
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
