import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/auth/providers/auth_provider.dart';
import 'package:impr0ve_project_app/features/todo/screens/todo_screen.dart';
import 'package:impr0ve_project_app/features/coding/screens/coding_screen.dart';
import 'package:impr0ve_project_app/features/stuff_to_do/screens/stuff_to_do_screen.dart';
import 'package:impr0ve_project_app/features/banned_activities/screens/banned_activities_screen.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).value;

    return Drawer(
      backgroundColor: const Color(0xFF0F172A),
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFF1E293B),
            ),
            accountName: Text(user?.username ?? 'User'),
            accountEmail: Text(user?.email ?? ''),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Theme.of(context).primaryColor,
              child: Text(
                user?.username.substring(0, 1).toUpperCase() ?? 'U',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
          _DrawerTile(
            title: 'Dashboard',
            icon: Icons.dashboard_outlined,
            onTap: () => Navigator.pop(context),
          ),
          _DrawerTile(
            title: 'To-Do List',
            icon: Icons.today_outlined,
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const TodoScreen()));
            },
          ),
          _DrawerTile(
            title: 'Coding Tracker',
            icon: Icons.code,
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const CodingScreen()));
            },
          ),
          _DrawerTile(
            title: 'Stuff To Do',
            icon: Icons.list_alt,
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const StuffToDoScreen()));
            },
          ),
          _DrawerTile(
            title: 'Banned Activities',
            icon: Icons.block,
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (context) => const BannedActivitiesScreen()));
            },
          ),
          const Spacer(),
          const Divider(),
          _DrawerTile(
            title: 'Settings',
            icon: Icons.settings_outlined,
            onTap: () {},
          ),
          _DrawerTile(
            title: 'Logout',
            icon: Icons.logout,
            onTap: () => ref.read(authProvider.notifier).logout(),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),
      onTap: onTap,
    );
  }
}
