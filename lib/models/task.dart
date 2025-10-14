class Task {
  final String title;
  final String priority;
  final String time;
  final bool isCompleted;
  final String category;

  Task({
    required this.title,
    required this.priority,
    required this.time,
    this.isCompleted = false,
    this.category = 'Personal',
  });
}
