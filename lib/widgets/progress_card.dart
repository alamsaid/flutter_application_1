import 'package:flutter/material.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 5,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Today\'s Progress',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.lightGreen.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  '5 Tasks',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          const Text(
            'Let\'s achieve your goals today!',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: 0.4, // 40%
            minHeight: 8,
            backgroundColor: Colors.pink.shade50,
            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE91E63)),
            borderRadius: BorderRadius.circular(5),
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ProgressStat(
                value: '2',
                label: 'Completed',
                icon: Icons.alarm_on_outlined,
              ),
              ProgressStat(
                value: '3',
                label: 'Remaining',
                icon: Icons.calendar_today_outlined,
              ),
              ProgressStat(
                value: '40%',
                label: 'Progress',
                icon: Icons.trending_up,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProgressStat extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const ProgressStat({
    required this.value,
    required this.label,
    required this.icon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            Icon(icon, size: 20, color: Colors.grey.shade700),
            const SizedBox(width: 5),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
