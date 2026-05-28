import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/auth/providers/auth_provider.dart';
import 'package:impr0ve_project_app/features/dashboard/models/dashboard_summary_model.dart';
import 'package:intl/intl.dart';

class DashboardHeader extends ConsumerWidget {
  final DashboardSummaryModel summary;

  const DashboardHeader({super.key, required this.summary});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.whenData((u) => u).value;
    final now = DateTime.now();
    
    final totalGoalsEver = summary.todo.total + summary.goals.monthly.total + summary.goals.yearly.total + summary.goals.lifetime.total;
    final totalDoneEver = summary.todo.completed + summary.goals.monthly.completed + summary.goals.yearly.completed + summary.goals.lifetime.completed;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.blue.withOpacity(0.1),
              child: Text(
                user?.username.substring(0, 2).toUpperCase() ?? '??',
                style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Welcome back, ${user?.username}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(left: 52),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('EEEE, MMMM d, y').format(now),
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 4),
              Text(
                totalGoalsEver == 0 
                  ? 'Your journey starts now. Everything begins at zero.'
                  : '$totalDoneEver goals completed · ${summary.todo.failed} failed',
                style: TextStyle(color: Colors.grey.withOpacity(0.8), fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
