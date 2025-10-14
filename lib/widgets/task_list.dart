import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/task.dart';

class TaskList extends StatelessWidget {
  final List<Task> tasks;
  final Function(int)? onTaskToggle;
  final String selectedFilter;

  const TaskList({
    super.key,
    this.tasks = const [],
    this.onTaskToggle,
    this.selectedFilter = 'All Tasks',
  });

  List<Task> get filteredTasks {
    if (selectedFilter == 'Pending') {
      return tasks.where((task) => !task.isCompleted).toList();
    } else if (selectedFilter == 'Completed') {
      return tasks.where((task) => task.isCompleted).toList();
    }
    return tasks; // All Tasks
  }

  @override
  Widget build(BuildContext context) {
    final displayTasks = filteredTasks;

    if (displayTasks.isEmpty) {
      return Center(
        child: Text(
          selectedFilter == 'Pending'
              ? 'No pending tasks'
              : selectedFilter == 'Completed'
              ? 'No completed tasks'
              : 'No tasks available',
          style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
        ),
      );
    }

    return Column(
      children: displayTasks.asMap().entries.map((entry) {
        final originalIndex = tasks.indexOf(entry.value);
        final task = entry.value;

        return Column(
          children: [
            TaskItem(
              title: task.title,
              time: task.time,
              priority: task.priority,
              category: task.category,
              isCompleted: task.isCompleted,
              onToggle: () => onTaskToggle?.call(originalIndex),
            ),
            SizedBox(height: 15),
          ],
        );
      }).toList(),
    );
  }
}

class TaskItem extends StatelessWidget {
  final String title;
  final String time;
  final String priority;
  final String category;
  final bool isCompleted;
  final VoidCallback? onToggle;

  const TaskItem({
    required this.title,
    required this.time,
    required this.priority,
    required this.category,
    this.isCompleted = false,
    this.onToggle,
    super.key,
  });

  Color getPriorityColor() {
    if (priority == 'High') return Colors.red;
    if (priority == 'Medium') return Colors.orange;
    return Colors.blue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Checkbox
          Checkbox(
            value: isCompleted,
            onChanged: (val) => onToggle?.call(),
            activeColor: Colors.green,
          ),
          const SizedBox(width: 10),
          // Detail Tugas
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    decoration: isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                    const SizedBox(width: 5),
                    Text(time, style: const TextStyle(color: Colors.grey)),
                    const SizedBox(width: 15),
                    // Priority Tag
                    TaskTag(label: priority, color: getPriorityColor()),
                    const SizedBox(width: 5),
                    // Category Tag
                    TaskTag(
                      label: category,
                      color: Colors.grey.shade400,
                      isPriority: false,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TaskTag extends StatelessWidget {
  final String label;
  final Color color;
  final bool isPriority;

  const TaskTag({
    required this.label,
    required this.color,
    this.isPriority = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isPriority ? color.withAlpha(25) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isPriority ? color : Colors.grey.shade700,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
