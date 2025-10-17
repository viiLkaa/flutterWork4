import 'package:flutter/material.dart';

class TasksListViewScreen extends StatefulWidget {
  @override
  _TasksListViewScreenState createState() => _TasksListViewScreenState();
}

class _TasksListViewScreenState extends State<TasksListViewScreen> {
  List<String> items = ['написать в мос.ру', 'еще раз написать в мос.ру', 'позвонить в мос.ру'];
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
            TextButton(onPressed: addItem, child: Text('Добавить задачку')),
          ],
        ),
        Expanded(
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(items[i]),
              trailing: IconButton(
                icon: Icon(Icons.delete),
                onPressed: () => removeItem(i),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
