
import 'package:flutter/material.dart';

class Task8Theme extends StatefulWidget {
  const Task8Theme({super.key});

  @override
  State<Task8Theme> createState() => _Task8ThemeState();
}

class _Task8ThemeState extends State<Task8Theme> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(title: const Text("Task 8 - Theme Switcher")),
        body: Center(
          child: Switch(
            value: isDark,
            onChanged: (v) => setState(() => isDark = v),
          ),
        ),
      ),
    );
  }
}
