
import 'package:flutter/material.dart';

class Task6Explicit extends StatefulWidget {
  const Task6Explicit({super.key});

  @override
  State<Task6Explicit> createState() => _Task6ExplicitState();
}

class _Task6ExplicitState extends State<Task6Explicit>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> slide;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    slide = Tween<double>(begin: 0, end: 260).animate(controller);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void start() => controller.forward(from: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 6 - Explicit Animation")),
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          return Padding(
            padding: EdgeInsets.only(left: slide.value),
            child: child,
          );
        },
        child: const FlutterLogo(size: 80),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: start,
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
