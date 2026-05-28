import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/goals/models/goal_models.dart';
import 'package:impr0ve_project_app/features/goals/providers/goals_provider.dart';
import 'package:impr0ve_project_app/features/goals/widgets/monthly_goal_card.dart'; // Reuse the card style


class YearlyGoalsScreen extends ConsumerStatefulWidget {
  const YearlyGoalsScreen({super.key});

  @override
  ConsumerState<YearlyGoalsScreen> createState() => _YearlyGoalsScreenState();
}

class _YearlyGoalsScreenState extends ConsumerState<YearlyGoalsScreen> {
  late int _currentYear;

  @override
  void initState() {
    super.initState();
    _currentYear = DateTime.now().year;
  }

  String get _yearKey => _currentYear.toString();

  @override
  Widget build(BuildContext context) {
    final goalsAsync = ref.watch(yearlyGoalsProvider(_yearKey));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Yearly Goals'),
        actions: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () => setState(() => _currentYear--),
          ),
          Center(
            child: Text(
              _yearKey,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () => setState(() => _currentYear++),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(yearlyGoalsProvider(_yearKey)),
        child: goalsAsync.when(
          data: (goals) => goals.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: goals.length,
                  itemBuilder: (context, index) {
                    final g = goals[index];
                    // Map YearlyGoal to MonthlyGoal for the shared card UI
                    return MonthlyGoalCard(
                      goal: MonthlyGoalModel(
                        id: g.id,
                        monthKey: g.yearKey,
                        title: g.title,
                        notes: g.notes,
                        priority: g.priority,
                        progress: g.progress,
                        completed: g.completed,
                        failed: g.failed,
                      ),
                    );
                  },
                ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {}, // TODO: Implement add yearly
        label: const Text('Add Yearly Goal'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.purple,
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.auto_graph, size: 64, color: Colors.purple.withOpacity(0.2)),
          const SizedBox(height: 16),
          const Text('No yearly goals set', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('Plan your long-term vision', style: TextStyle(color: Colors.grey.withOpacity(0.8))),
        ],
      ),
    );
  }
}
