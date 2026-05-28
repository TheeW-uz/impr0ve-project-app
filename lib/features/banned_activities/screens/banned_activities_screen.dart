import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/banned_activities/providers/banned_activity_provider.dart';
import 'package:impr0ve_project_app/features/banned_activities/widgets/banned_activity_item.dart';

class BannedActivitiesScreen extends ConsumerWidget {
  const BannedActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activitiesAsync = ref.watch(bannedActivitiesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Banned Activities')),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(bannedActivitiesProvider),
        child: activitiesAsync.when(
          data: (activities) => activities.isEmpty
              ? const Center(child: Text('No banned activities defined'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: activities.length,
                  itemBuilder: (context, index) => BannedActivityItem(activity: activities[index]),
                ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ),
    );
  }
}
