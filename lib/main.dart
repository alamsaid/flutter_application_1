import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/appbar.dart';
import 'package:flutter_application_1/widgets/progress_card.dart';
import 'package:flutter_application_1/widgets/task_filter.dart';
import 'package:flutter_application_1/widgets/task_list.dart';
import 'package:flutter_application_1/widgets/welcome.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  await initializeDateFormatting('id', null);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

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
                  ProgressCard(),
                  //Bagian Body - Task Filters
                  SizedBox(height: 20),
                  TaskFilters(),
                  //Bagian Body - Task List
                  SizedBox(height: 20),
                  TaskList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
