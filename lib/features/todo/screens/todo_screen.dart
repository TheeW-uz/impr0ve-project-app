import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/todo/providers/todo_provider.dart';
import 'package:impr0ve_project_app/features/todo/widgets/goal_item.dart';
import 'package:impr0ve_project_app/features/todo/models/daily_goal_model.dart';
import 'package:intl/intl.dart';

class TodoScreen extends ConsumerStatefulWidget {
  const TodoScreen({super.key});

  @override
  ConsumerState<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends ConsumerState<TodoScreen> {
  late DateTime _selectedDate;
  late DateTime _focusedMonth;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _focusedMonth = DateTime.now();
  }

  String get _selectedDateKey => DateFormat('yyyy-MM-dd').format(_selectedDate);
  String get _monthKey => DateFormat('yyyy-MM').format(_focusedMonth);

  @override
  Widget build(BuildContext context) {
    final goalsAsync = ref.watch(dailyGoalsProvider(_monthKey));

    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            onPressed: () => setState(() {
              _selectedDate = DateTime.now();
              _focusedMonth = DateTime.now();
            }),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildCalendarHeader(),
          _buildCalendarGrid(goalsAsync),
          const Divider(height: 1),
          Expanded(
            child: _buildSelectedDayDetails(goalsAsync),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddGoalDialog(context),
        backgroundColor: Colors.amber,
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

  Widget _buildCalendarHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            DateFormat('MMMM yyyy').format(_focusedMonth),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () => setState(() => _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1)),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () => setState(() => _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid(AsyncValue<List<DailyGoalModel>> goalsAsync) {
    final firstDayOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final daysInMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0).day;
    final startingWeekday = firstDayOfMonth.weekday % 7;

    return goalsAsync.when(
      data: (goals) {
        final goalsByDate = <String, List<DailyGoalModel>>{};
        for (var g in goals) {
          goalsByDate.putIfAbsent(g.dateKey, () => []).add(g);
        }

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemCount: daysInMonth + startingWeekday,
            itemBuilder: (context, index) {
              if (index < startingWeekday) return const SizedBox.shrink();
              
              final day = index - startingWeekday + 1;
              final date = DateTime(_focusedMonth.year, _focusedMonth.month, day);
              final dateKey = DateFormat('yyyy-MM-dd').format(date);
              final isSelected = _selectedDateKey == dateKey;
              final isToday = DateFormat('yyyy-MM-dd').format(DateTime.now()) == dateKey;
              
              final dayGoals = goalsByDate[dateKey] ?? [];
              final completedCount = dayGoals.where((g) => g.completed).length;
              final totalCount = dayGoals.length;
              final progress = totalCount > 0 ? completedCount / totalCount : 0.0;

              return InkWell(
                onTap: () => setState(() => _selectedDate = date),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  decoration: BoxDecoration(
                    color: isSelected 
                      ? Colors.amber.withOpacity(0.1) 
                      : isToday ? Colors.white.withOpacity(0.05) : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? Colors.amber : isToday ? Colors.amber.withOpacity(0.3) : Colors.transparent,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        '$day',
                        style: TextStyle(
                          fontWeight: isSelected || isToday ? FontWeight.w900 : FontWeight.normal,
                          color: isSelected ? Colors.amber : isToday ? Colors.amber[200] : Colors.white,
                        ),
                      ),
                      if (totalCount > 0)
                        Positioned(
                          bottom: 4,
                          left: 4,
                          right: 4,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 2,
                              backgroundColor: Colors.white10,
                              valueColor: AlwaysStoppedAnimation<Color>(progress == 1.0 ? Colors.green : Colors.amber),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
      loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
      error: (err, stack) => const SizedBox(height: 200, child: Center(child: Text('Error loading calendar'))),
    );
  }

  Widget _buildSelectedDayDetails(AsyncValue<List<DailyGoalModel>> goalsAsync) {
    final isPast = _selectedDate.isBefore(DateTime.now().subtract(const Duration(days: 1)));
    final isToday = DateFormat('yyyy-MM-dd').format(DateTime.now()) == _selectedDateKey;

    return goalsAsync.when(
      data: (goals) {
        final activeGoals = goals.where((g) => g.dateKey == _selectedDateKey).toList();
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isToday ? "Today's Goals" : DateFormat('EEEE, MMM d').format(_selectedDate),
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                      ),
                      Text(
                        '${activeGoals.length} scheduled',
                        style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  if (isPast && !isToday)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.withOpacity(0.2)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.lock_outline, size: 12, color: Colors.red),
                          SizedBox(width: 4),
                          Text('LOCKED', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.red)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: activeGoals.isEmpty
                ? const Center(child: Text('No goals for this day', style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: activeGoals.length,
                    itemBuilder: (context, index) => GoalItem(goal: activeGoals[index]),
                  ),
            ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) => Center(child: Text('Error: $err')),
    );
  }

  void _showAddGoalDialog(BuildContext context) {
    // Basic dialog to add a goal
    final titleController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Daily Goal'),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(hintText: 'What needs to be done?'),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              ref.read(todoActionProvider.notifier).addGoal(titleController.text, _selectedDateKey, Priority.MEDIUM);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber, foregroundColor: Colors.black),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
