import 'package:flutter/material.dart';
import 'screens/tasksColumnScreen.dart';
import 'screens/tasksListviewScreen.dart';
import 'screens/tasksListviewSeparatedScreen.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) => MaterialApp(
    home: DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Список дел'),
          bottom: TabBar(tabs: [
            Tab(text: 'Column'),
            Tab(text: 'ListView'),
            Tab(text: 'Separated'),
          ]),
        ),
        body: TabBarView(
          children: [
            TasksColumnScreen(),
            TasksListViewScreen(),
            TasksSeparatedScreen(),
          ],
        ),
      ),
    ),
  );
}
