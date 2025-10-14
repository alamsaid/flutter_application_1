import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/appbar.dart';
import 'package:flutter_application_1/widgets/progress_card.dart';
import 'package:flutter_application_1/widgets/task_filter.dart';
import 'package:flutter_application_1/widgets/task_list.dart';
import 'package:flutter_application_1/widgets/welcome.dart';
import 'package:flutter_application_1/models/task.dart';

void main() async {
  runApp(const HomeScreen());
}

class HomeScreen extends StatelessWidget {
  final List<Task> tasks;
  final Function(int)? onTaskToggle;
  final String selectedFilter;
  final Function(String)? onFilterChanged;

  const HomeScreen({
    super.key,
    this.tasks = const [],
    this.onTaskToggle,
    this.selectedFilter = 'All Tasks',
    this.onFilterChanged,
  });
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: Colors.lightGreen.shade50,

        //Bagian AppBar
        appBar: CustomAppBar(),

        //Bagian Body
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Bagian Body - Welcome
                  Welcome(),
                  SizedBox(height: 20),

                  //Bagian Body - Progress Card
                  ProgressCard(tasks: tasks),
                  SizedBox(height: 20),

                  //Bagian Body - Task Filters
                  SizedBox(height: 20),
                  TaskFilters(
                    selectedFilter: selectedFilter,
                    onFilterChanged: onFilterChanged,
                  ),

                  //Bagian Body - Task List
                  SizedBox(height: 20),
                  TaskList(
                    tasks: tasks,
                    onTaskToggle: onTaskToggle,
                    selectedFilter: selectedFilter,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
