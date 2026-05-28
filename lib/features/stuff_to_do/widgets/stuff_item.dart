import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/stuff_to_do/models/stuff_to_do_model.dart';
import 'package:impr0ve_project_app/features/stuff_to_do/providers/stuff_to_do_provider.dart';

class StuffItem extends ConsumerWidget {
  final StuffToDoModel item;

  const StuffItem({super.key, required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Checkbox(
          value: item.completed,
          onChanged: (_) {
            ref.read(stuffToDoActionProvider.notifier).toggleComplete(item);
          },
        ),
        title: Text(
          item.title,
          style: TextStyle(
            decoration: item.completed ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(item.category),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.grey),
          onPressed: () {
            ref.read(stuffToDoActionProvider.notifier).deleteItem(item.id);
          },
        ),
      ),
    );
  }
}
