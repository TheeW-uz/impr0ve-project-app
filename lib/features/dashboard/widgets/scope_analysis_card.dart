import 'package:flutter/material.dart';
import 'package:impr0ve_project_app/features/dashboard/models/dashboard_summary_model.dart';

class ScopeAnalysisCard extends StatelessWidget {
  final DashboardSummaryModel summary;

  const ScopeAnalysisCard({super.key, required this.summary});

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
        children: [
          const Text(
            'Activity Scope',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _ScopeRow(
            label: 'Daily',
            completed: summary.todo.completed,
            total: summary.todo.total,
            progress: summary.todo.total > 0 ? (summary.todo.completed / summary.todo.total) : 0,
            color: Colors.amber,
          ),
          const SizedBox(height: 12),
          _ScopeRow(
            label: 'Monthly',
            completed: summary.goals.monthly.completed,
            total: summary.goals.monthly.total,
            progress: summary.goals.monthly.progress / 100,
            color: Colors.blue,
          ),
          const SizedBox(height: 12),
          _ScopeRow(
            label: 'Yearly',
            completed: summary.goals.yearly.completed,
            total: summary.goals.yearly.total,
            progress: summary.goals.yearly.progress / 100,
            color: Colors.purple,
          ),
        ],
      ),
    );
  }
}

class _ScopeRow extends StatelessWidget {
  final String label;
  final int completed;
  final int total;
  final double progress;
  final Color color;

  const _ScopeRow({
    required this.label,
    required this.completed,
    required this.total,
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold)),
            Text(
              '$completed/$total',
              style: TextStyle(fontSize: 11, color: color.withOpacity(0.8), fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.white.withOpacity(0.05),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 4,
          ),
        ),
      ],
    );
  }
}
