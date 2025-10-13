import 'package:flutter/material.dart';

class AddScreen extends StatelessWidget {
  final VoidCallback? onBackPressed;

  const AddScreen({super.key, this.onBackPressed});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: onBackPressed,
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Add Task'),
        centerTitle: true,
        backgroundColor: Colors.lightGreen.shade50,
      ),
      backgroundColor: Colors.lightGreen.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('This is the Add Screen'),
                // Add your form or input fields here
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Task Title',
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
