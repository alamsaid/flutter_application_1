import 'package:flutter/material.dart';

class TaskList extends StatelessWidget {
  const TaskList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        TaskItem(
          title: 'Morning workout',
          time: '07:00',
          priority: 'High',
          category: 'Health',
          isCompleted: false,
        ),
        SizedBox(height: 15),
        TaskItem(
          title: 'Team standup meeting',
          time: '09:00',
          priority: 'Medium',
          category: 'Work',
          isCompleted: false,
        ),
        // Tambahkan item tugas lainnya di sini...
      ],
    );
  }
}

class TaskItem extends StatelessWidget {
  final String title;
  final String time;
  final String priority;
  final String category;
  final bool isCompleted;

  const TaskItem({
    required this.title,
    required this.time,
    required this.priority,
    required this.category,
    this.isCompleted = false,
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
            onChanged: (val) {},
            activeColor: Colors.pink,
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
        color: isPriority ? color.withOpacity(0.1) : Colors.grey.shade100,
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
