import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/banned_activities/models/banned_activity_model.dart';
import 'package:impr0ve_project_app/features/banned_activities/providers/banned_activity_provider.dart';

class BannedActivityItem extends ConsumerWidget {
  final BannedActivityModel activity;

  const BannedActivityItem({super.key, required this.activity});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(activity.title),
        subtitle: Text('Times Broken: ${activity.timesBroken} • ${activity.severity.toString().split('.').last}'),
        trailing: ElevatedButton(
          onPressed: () {
            ref.read(bannedActivityActionProvider.notifier).markBroken(activity.id);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.withOpacity(0.1),
            foregroundColor: Colors.red,
            minimumSize: const Size(80, 36),
          ),
          child: const Text('Broken'),
        ),
      ),
    );
  }
}
