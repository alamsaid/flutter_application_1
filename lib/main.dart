import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async{
  await initializeDateFormatting('id', null);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  

  @override
  Widget build(BuildContext context) {
    String currentMonth = DateFormat.yMMMM('id').format(DateTime.now());
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.menu),
          title: Text(currentMonth),
          actions: const [
            Icon(Icons.account_circle),
            SizedBox(width: 16),
          ],
        ),
        body: Center(
          child: Text('Hello Hi!'),
        ),
      ),
    );
  }
}
