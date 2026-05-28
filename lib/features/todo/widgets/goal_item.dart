import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/todo/models/daily_goal_model.dart';
import 'package:impr0ve_project_app/features/todo/providers/todo_provider.dart';
import 'package:intl/intl.dart';

class GoalItem extends ConsumerWidget {
  final DailyGoalModel goal;

  const GoalItem({super.key, required this.goal});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    final todayStr = DateFormat('yyyy-MM-dd').format(now);
    final isPast = goal.dateKey != todayStr && DateTime.parse(goal.dateKey).isBefore(now);
    final isLocked = isPast && !goal.completed;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: goal.completed 
          ? Colors.green.withOpacity(0.05) 
          : isLocked ? Colors.red.withOpacity(0.02) : Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: goal.completed 
            ? Colors.green.withOpacity(0.2) 
            : isLocked ? Colors.red.withOpacity(0.1) : Colors.white.withOpacity(0.05),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Checkbox(
          value: goal.completed,
          onChanged: isLocked ? null : (_) {
            ref.read(todoActionProvider.notifier).toggleGoal(goal);
          },
          activeColor: Colors.green,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        title: Text(
          goal.title,
          style: TextStyle(
            decoration: goal.completed ? TextDecoration.lineThrough : null,
            color: goal.completed ? Colors.grey : isLocked ? Colors.grey.withOpacity(0.6) : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Row(
          children: [
            _PriorityBadge(priority: goal.priority),
            const SizedBox(width: 8),
            if (isLocked)
              const Text('FAILED / LOCKED', style: TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.w900)),
          ],
        ),
        trailing: isLocked 
          ? const Icon(Icons.lock_outline, size: 16, color: Colors.grey) 
          : IconButton(
              icon: const Icon(Icons.delete_outline, size: 20),
              onPressed: () => ref.read(todoActionProvider.notifier).deleteGoal(goal.id, goal.dateKey),
            ),
      ),
    );
  }
}

class _PriorityBadge extends StatelessWidget {
  final Priority priority;
  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (priority) {
      case Priority.LOW: color = Colors.blue; break;
      case Priority.MEDIUM: color = Colors.amber; break;
      case Priority.HIGH: color = Colors.orange; break;
      case Priority.CRITICAL: color = Colors.red; break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        priority.toString().split('.').last,
        style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold),
      ),
    );
  }
}
