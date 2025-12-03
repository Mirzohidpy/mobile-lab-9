
import 'package:flutter/material.dart';
import 'task2_stateless.dart';
import 'task3_stateful.dart';

class Task4Home extends StatelessWidget {
  const Task4Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 4 - Combined Widgets")),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            CustomTitle(text: "Welcome!", color: Colors.purple),
            SizedBox(height: 20),
            Task3Stateful(),
          ],
        ),
      ),
    );
  }
}
