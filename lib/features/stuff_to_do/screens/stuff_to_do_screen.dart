import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/stuff_to_do/providers/stuff_to_do_provider.dart';
import 'package:impr0ve_project_app/features/stuff_to_do/widgets/stuff_item.dart';

class StuffToDoScreen extends ConsumerStatefulWidget {
  const StuffToDoScreen({super.key});

  @override
  ConsumerState<StuffToDoScreen> createState() => _StuffToDoScreenState();
}

class _StuffToDoScreenState extends ConsumerState<StuffToDoScreen> {
  String selectedCategory = 'All';
  final categories = ['All', 'Movies', 'Social', 'Physical', 'Productivity', 'Learning', 'Fun', 'Travel', 'Other'];

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(stuffToDoItemsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Stuff To Do')),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (val) {
                      setState(() => selectedCategory = category);
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: itemsAsync.when(
              data: (items) {
                final filteredItems = selectedCategory == 'All'
                    ? items
                    : items.where((i) => i.category == selectedCategory).toList();

                return filteredItems.isEmpty
                    ? const Center(child: Text('No items found'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filteredItems.length,
                        itemBuilder: (context, index) => StuffItem(item: filteredItems[index]),
                      );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(child: Text('Error: $err')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddItemDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddItemDialog(BuildContext context, WidgetRef ref) {
    final titleController = TextEditingController();
    String category = 'Other';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Add Item'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(hintText: 'Title')),
              const SizedBox(height: 16),
              DropdownButton<String>(
                value: category,
                isExpanded: true,
                items: categories
                    .where((c) => c != 'All')
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => category = val);
                },
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                ref.read(stuffToDoActionProvider.notifier).addItem(titleController.text, category);
                Navigator.pop(context);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }
}
