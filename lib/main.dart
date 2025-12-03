
import 'package:flutter/material.dart';
import 'screens/task1_widgets.dart';
import 'screens/task2_stateless.dart';
import 'screens/task3_stateful.dart';
import 'screens/task4_home.dart';
import 'screens/task5_animated.dart';
import 'screens/task6_explicit.dart';
import 'screens/task7_gestures.dart';
import 'screens/task8_theme.dart';
import 'screens/task9_animatedlist.dart';

void main() => runApp(const MPApp());

class MPApp extends StatelessWidget {
  const MPApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("MP Lab")),
        body: ListView(
          children: [
            _item(context, "Task 1 Widgets", const Task1Widgets()),
            _item(context, "Task 2 Stateless", const Task2Stateless()),
            _item(context, "Task 3 Stateful", const Task3Stateful()),
            _item(context, "Task 4 Home", const Task4Home()),
            _item(context, "Task 5 Animated", const Task5Animated()),
            _item(context, "Task 6 Explicit", const Task6Explicit()),
            _item(context, "Task 7 Gestures", const Task7Gestures()),
            _item(context, "Task 8 Theme", const Task8Theme()),
            _item(context, "Task 9 AnimatedList", const Task9AnimatedList()),
          ],
        ),
      ),
    );
  }

  Widget _item(BuildContext context, String title, Widget page){
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward),
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (_)=>page));
      },
    );
  }
}
