import 'package:flutter/material.dart';
import 'package:impr0ve_project_app/features/dashboard/models/dashboard_summary_model.dart';

class StatGrid extends StatelessWidget {
  final DashboardSummaryModel summary;

  const StatGrid({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    final totalGoalsEver = summary.todo.total + summary.goals.monthly.total + summary.goals.yearly.total + summary.goals.lifetime.total;
    final totalDoneEver = summary.todo.completed + summary.goals.monthly.completed + summary.goals.yearly.completed + summary.goals.lifetime.completed;

    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = constraints.maxWidth > 600 ? 4 : 2;
        return GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
          children: [
            _StatCard(
              label: "Today's Goals",
              value: summary.todo.today.total == 0 ? '—' : '${summary.todo.today.completed}/${summary.todo.today.total}',
              sub: summary.todo.today.total > 0 
                ? '${(summary.todo.today.completed / summary.todo.today.total * 100).round()}% done' 
                : 'No goals yet',
              icon: Icons.wb_sunny_outlined,
              color: Colors.amber,
            ),
            _StatCard(
              label: 'Coding Streak',
              value: summary.coding.currentStreak == 0 ? '0 days' : '${summary.coding.currentStreak} days',
              sub: summary.coding.longestStreak > 0 ? 'Best: ${summary.coding.longestStreak} days' : 'Log sessions',
              icon: Icons.local_fire_department,
              color: Colors.orange,
            ),
            _StatCard(
              label: 'Productivity',
              value: '${summary.productivityScore}%',
              sub: 'Based on activity',
              icon: Icons.trending_up,
              color: Colors.blue,
            ),
            _StatCard(
              label: 'Total Completed',
              value: '$totalDoneEver',
              sub: '$totalGoalsEver items tracked',
              icon: Icons.check_circle_outline,
              color: Colors.green,
            ),
          ],
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.sub,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const Spacer(),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
              color: Colors.grey.withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          Text(
            sub,
            style: const TextStyle(fontSize: 11, color: Colors.grey),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
