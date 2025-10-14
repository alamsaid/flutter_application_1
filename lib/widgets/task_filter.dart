import 'package:flutter/material.dart';

class TaskFilters extends StatelessWidget {
  final String selectedFilter;
  final Function(String)? onFilterChanged;

  const TaskFilters({
    super.key,
    this.selectedFilter = 'All Tasks',
    this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          FilterPill(
            label: 'All Tasks',
            icon: Icons.list_alt,
            isSelected: selectedFilter == 'All Tasks',
            onTap: () => onFilterChanged?.call('All Tasks'),
          ),
          SizedBox(width: 10),
          FilterPill(
            label: 'Pending',
            icon: Icons.access_time_filled,
            isSelected: selectedFilter == 'Pending',
            onTap: () => onFilterChanged?.call('Pending'),
          ),
          SizedBox(width: 10),
          FilterPill(
            label: 'Completed',
            icon: Icons.check_circle_outline,
            isSelected: selectedFilter == 'Completed',
            onTap: () => onFilterChanged?.call('Completed'),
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
  final VoidCallback? onTap;
  final Color selectedColor = const Color.fromARGB(255, 125, 228, 29);

  const FilterPill({
    required this.label,
    required this.icon,
    this.isSelected = false,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? selectedColor.withValues(alpha: 0.1)
              : Colors.white,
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
      ),
    );
  }
}
