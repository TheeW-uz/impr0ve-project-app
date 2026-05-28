import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/goals/providers/goals_provider.dart';
import 'package:impr0ve_project_app/features/goals/widgets/monthly_goal_card.dart';
import 'package:intl/intl.dart';

class MonthlyGoalsScreen extends ConsumerStatefulWidget {
  const MonthlyGoalsScreen({super.key});

  @override
  ConsumerState<MonthlyGoalsScreen> createState() => _MonthlyGoalsScreenState();
}

class _MonthlyGoalsScreenState extends ConsumerState<MonthlyGoalsScreen> {
  late DateTime _currentDate;

  @override
  void initState() {
    super.initState();
    _currentDate = DateTime.now();
  }

  String get _monthKey => DateFormat('yyyy-MM').format(_currentDate);

  @override
  Widget build(BuildContext context) {
    final goalsAsync = ref.watch(monthlyGoalsProvider(_monthKey));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Monthly Goals'),
        actions: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () => setState(() => _currentDate = DateTime(_currentDate.year, _currentDate.month - 1)),
          ),
          Center(
            child: Text(
              DateFormat('MMM yyyy').format(_currentDate),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () => setState(() => _currentDate = DateTime(_currentDate.year, _currentDate.month + 1)),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(monthlyGoalsProvider(_monthKey)),
        child: goalsAsync.when(
          data: (goals) => goals.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: goals.length,
                  itemBuilder: (context, index) => MonthlyGoalCard(goal: goals[index]),
                ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddGoalDialog(context),
        label: const Text('Add Goal'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.blue,
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.track_changes, size: 64, color: Colors.blue.withOpacity(0.2)),
          const SizedBox(height: 16),
          const Text('No goals set for this month', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('Start planning your objectives', style: TextStyle(color: Colors.grey.withOpacity(0.8))),
        ],
      ),
    );
  }

  void _showAddGoalDialog(BuildContext context) {
    final titleController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Monthly Goal'),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(hintText: 'What is your main objective?'),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              ref.read(goalsActionProvider.notifier).addMonthly({
                'title': titleController.text,
                'monthKey': _monthKey,
              });
              Navigator.pop(context);
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }
}
