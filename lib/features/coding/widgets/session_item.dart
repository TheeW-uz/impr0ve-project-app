import 'package:flutter/material.dart';
import 'package:impr0ve_project_app/features/coding/models/coding_models.dart';
import 'package:intl/intl.dart';

class SessionItem extends StatelessWidget {
  final CodingSessionModel session;

  const SessionItem({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(session.title),
        subtitle: Text('${session.projectName} • ${session.language}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${session.durationMinutes}m',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              DateFormat('MMM d').format(session.sessionDate),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
