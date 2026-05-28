import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/core/theme/app_theme.dart';
import 'package:impr0ve_project_app/features/auth/providers/auth_provider.dart';
import 'package:impr0ve_project_app/features/auth/screens/login_screen.dart';
import 'package:impr0ve_project_app/shared/widgets/main_navigation.dart';
import 'package:impr0ve_project_app/core/utils/navigation_service.dart';

class Impr0veApp extends ConsumerWidget {
  const Impr0veApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return MaterialApp(
      title: 'impr0ve',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      navigatorKey: NavigationService.navigatorKey,
      home: authState.when(
        data: (user) => user != null ? const MainNavigation() : const LoginScreen(),
        loading: () => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
        error: (err, stack) => const LoginScreen(),
      ),
    );
  }
}
