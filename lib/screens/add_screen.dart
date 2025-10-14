import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/task.dart';

class AddScreen extends StatefulWidget {
  final VoidCallback? onBackPressed;
  final Function(Task)? onTaskSaved;

  const AddScreen({super.key, this.onBackPressed, this.onTaskSaved});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final TextEditingController _titleController = TextEditingController();
  String? selectedPriority;
  String? selectedCategory;
  TimeOfDay? selectedTime;

  final List<Map<String, dynamic>> priorities = [
    {'label': 'High', 'color': Colors.red},
    {'label': 'Medium', 'color': Colors.orange},
    {'label': 'Low', 'color': Colors.green},
  ];

  final List<Map<String, dynamic>> categories = [
    {'label': 'Personal', 'icon': Icons.person},
    {'label': 'Work', 'icon': Icons.work},
  ];

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.onBackPressed,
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
                Text(
                  'Add New Task',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: _titleController,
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
                SizedBox(height: 20),

                // Priority Dropdown
                Text(
                  'Priority',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      hint: Text('Select Priority'),
                      value: selectedPriority,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedPriority = newValue;
                        });
                      },
                      items: priorities.map<DropdownMenuItem<String>>((
                        priority,
                      ) {
                        return DropdownMenuItem<String>(
                          value: priority['label'],
                          child: Row(
                            children: [
                              Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: priority['color'],
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(priority['label']),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Time Picker
                Text(
                  'Time',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                GestureDetector(
                  onTap: () async {
                    final TimeOfDay? picked = await showTimePicker(
                      context: context,
                      initialTime: selectedTime ?? TimeOfDay.now(),
                    );
                    if (picked != null && picked != selectedTime) {
                      setState(() {
                        selectedTime = picked;
                      });
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.shade400),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.access_time, color: Colors.grey.shade600),
                        SizedBox(width: 8),
                        Text(
                          selectedTime != null
                              ? '${selectedTime!.hour.toString().padLeft(2, '0')}:${selectedTime!.minute.toString().padLeft(2, '0')}'
                              : 'Select Time',
                          style: TextStyle(
                            color: selectedTime != null
                                ? Colors.black
                                : Colors.grey.shade600,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Category Dropdown
                Text(
                  'Category',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      hint: Text('Select Category'),
                      value: selectedCategory,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedCategory = newValue;
                        });
                      },
                      items: categories.map<DropdownMenuItem<String>>((
                        category,
                      ) {
                        return DropdownMenuItem<String>(
                          value: category['label'],
                          child: Row(
                            children: [
                              Icon(
                                category['icon'],
                                size: 18,
                                color: Colors.grey.shade700,
                              ),
                              SizedBox(width: 8),
                              Text(category['label']),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_titleController.text.isNotEmpty &&
                        selectedPriority != null &&
                        selectedTime != null &&
                        selectedCategory != null) {
                      final task = Task(
                        title: _titleController.text,
                        priority: selectedPriority!,
                        time:
                            '${selectedTime!.hour.toString().padLeft(2, '0')}:${selectedTime!.minute.toString().padLeft(2, '0')}',
                        category: selectedCategory!,
                      );

                      widget.onTaskSaved?.call(task);

                      _titleController.clear();
                      setState(() {
                        selectedPriority = null;
                        selectedTime = null;
                        selectedCategory = null;
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Task saved successfully!')),
                      );

                      widget.onBackPressed?.call();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Please fill all required fields'),
                        ),
                      );
                    }
                  },
                  child: Text('Save Task'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
