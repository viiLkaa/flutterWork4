import 'package:flutter/material.dart';

class TasksColumnScreen extends StatefulWidget {
  @override
  _TasksColumnScreenState createState() => _TasksColumnScreenState();
}

class _TasksColumnScreenState extends State<TasksColumnScreen> {
  List<String> items = ['помыть руки', 'пообедать', 'прикрепиться к поликлинике'];
  final controller = TextEditingController();

  void addItem() {
    final text = controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        items.add(text);
        controller.clear();
      });
    }
  }

  void removeItem(int index) {
    setState(() => items.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8),
      child: Column(children: [
        Row(
          children: [
            Expanded(child: TextField(controller: controller)),
            TextButton(onPressed: addItem, child: Text('Добавить')),
          ],
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: items
                  .asMap()
                  .entries
                  .map((e) => ListTile(
                title: Text(e.value),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => removeItem(e.key),
                ),
              ))
                  .toList(),
            ),
          ),
        ),
      ]),
    );
  }
}
