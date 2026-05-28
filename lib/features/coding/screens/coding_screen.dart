import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/coding/providers/coding_provider.dart';
import 'package:impr0ve_project_app/features/coding/widgets/session_item.dart';
import 'package:impr0ve_project_app/features/coding/widgets/coding_stats_grid.dart';

class CodingScreen extends ConsumerWidget {
  const CodingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(codingStatsProvider);
    final sessionsAsync = ref.watch(codingSessionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Coding Tracker')),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(codingStatsProvider);
          ref.invalidate(codingSessionsProvider);
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              statsAsync.when(
                data: (stats) => CodingStatsGrid(stats: stats),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => Text('Error: $err'),
              ),
              const SizedBox(height: 32),
              Text(
                'Recent Sessions',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              sessionsAsync.when(
                data: (sessions) => sessions.isEmpty
                    ? const Center(child: Text('No coding sessions yet'))
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: sessions.length,
                        itemBuilder: (context, index) => SessionItem(session: sessions[index]),
                      ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => Text('Error: $err'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSessionDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddSessionDialog(BuildContext context, WidgetRef ref) {
    // Basic dialog to add a session
    final titleController = TextEditingController();
    final projectController = TextEditingController();
    final durationController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Coding Session'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(hintText: 'Title')),
            TextField(controller: projectController, decoration: const InputDecoration(hintText: 'Project')),
            TextField(
              controller: durationController,
              decoration: const InputDecoration(hintText: 'Duration (minutes)'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              ref.read(codingActionProvider.notifier).addSession({
                'title': titleController.text,
                'projectName': projectController.text,
                'durationMinutes': int.tryParse(durationController.text) ?? 0,
              });
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
