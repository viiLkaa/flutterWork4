import 'package:flutter/material.dart';

class TasksSeparatedScreen extends StatefulWidget {
  @override
  _TasksSeparatedScreenState createState() => _TasksSeparatedScreenState();
}

class _TasksSeparatedScreenState extends State<TasksSeparatedScreen> {
  List<String> items = ['прийти в поликлинику', 'быть посланным', 'прийти в платную поликлинику'];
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
          child: ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, __) => Divider(),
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
