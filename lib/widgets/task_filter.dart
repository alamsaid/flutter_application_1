import 'package:flutter/material.dart';

class TaskFilters extends StatelessWidget {
  const TaskFilters({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          FilterPill(
            label: 'All Tasks',
            icon: Icons.list_alt,
            isSelected: true,
          ),
          SizedBox(width: 10),
          FilterPill(
            label: 'Pending',
            icon: Icons.access_time_filled,
            isSelected: false,
          ),
          SizedBox(width: 10),
          FilterPill(
            label: 'Completed',
            icon: Icons.check_circle_outline,
            isSelected: false,
          ),
        ],
      ),
    );
  }
}

class FilterPill extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final Color selectedColor = const Color.fromARGB(255, 125, 228, 29);

  const FilterPill({
    required this.label,
    required this.icon,
    this.isSelected = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? selectedColor.withValues(alpha: 0.1) : Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: isSelected ? selectedColor : Colors.grey.shade300,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: isSelected ? selectedColor : Colors.grey.shade700,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? selectedColor : Colors.grey.shade700,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
