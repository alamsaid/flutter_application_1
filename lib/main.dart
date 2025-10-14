import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/screens/add_screen.dart';
import 'package:flutter_application_1/screens/setting_screen.dart';
import 'package:flutter_application_1/models/task.dart';

void main() async {
  await initializeDateFormatting('id', null);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;
  List<Task> tasks = [];
  String selectedFilter = 'All Tasks';

  void _addTask(Task task) {
    setState(() {
      tasks.add(task);
    });
  }

  void _clearAllTasks() {
    setState(() {
      tasks.clear();
    });
  }

  void _toggleTaskCompletion(int index) {
    setState(() {
      tasks[index] = Task(
        title: tasks[index].title,
        priority: tasks[index].priority,
        time: tasks[index].time,
        category: tasks[index].category,
        isCompleted: !tasks[index].isCompleted,
      );
    });
  }

  void _updateFilter(String filter) {
    setState(() {
      selectedFilter = filter;
    });
  }

  List<Widget> get _screens => [
    HomeScreen(
      tasks: tasks,
      onTaskToggle: _toggleTaskCompletion,
      selectedFilter: selectedFilter,
      onFilterChanged: _updateFilter,
    ),
    AddScreen(onBackPressed: () => _onTapItem(0), onTaskSaved: _addTask),
    SettingScreen(onClearAllData: _clearAllTasks),
  ];

  void _onTapItem(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: _screens[_selectedIndex],

        //Bagian Bottom Navigation Bar
        bottomNavigationBar: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Add'),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.green,
          onTap: _onTapItem,
        ),
      ),
    );
  }
}
