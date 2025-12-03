
import 'package:flutter/material.dart';

class Task9AnimatedList extends StatefulWidget {
  const Task9AnimatedList({super.key});

  @override
  State<Task9AnimatedList> createState() => _Task9AnimatedListState();
}

class _Task9AnimatedListState extends State<Task9AnimatedList> {
  final keyList = GlobalKey<AnimatedListState>();
  final items = <String>[];

  void addItem() {
    final index = items.length;
    items.add("Item $index");
    keyList.currentState!.insertItem(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 9 - AnimatedList")),
      floatingActionButton: FloatingActionButton(
        onPressed: addItem,
        child: const Icon(Icons.add),
      ),
      body: AnimatedList(
        key: keyList,
        initialItemCount: items.length,
        itemBuilder: (context, index, anim) {
          return SizeTransition(
            sizeFactor: anim,
            child: ListTile(
              title: Text(items[index]),
            ),
          );
        },
      ),
    );
  }
}
