import 'package:flutter/material.dart';
import 'package:impr0ve_project_app/features/coding/models/coding_models.dart';

class CodingStatsGrid extends StatelessWidget {
  final CodingStatsModel stats;

  const CodingStatsGrid({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      children: [
        _StatCard(
          label: 'Total Sessions',
          value: '${stats.totalSessions}',
          icon: Icons.history,
          color: Colors.blue,
        ),
        _StatCard(
          label: 'Total Hours',
          value: '${(stats.totalMinutes / 60).toStringAsFixed(1)}',
          icon: Icons.timer_outlined,
          color: Colors.green,
        ),
        _StatCard(
          label: 'Current Streak',
          value: '${stats.currentStreak}d',
          icon: Icons.local_fire_department,
          color: Colors.orange,
        ),
        _StatCard(
          label: 'Solved',
          value: '${stats.totalProblems}',
          icon: Icons.check_circle_outline,
          color: Colors.purple,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
