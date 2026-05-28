import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:impr0ve_project_app/features/dashboard/providers/dashboard_provider.dart';
import 'package:impr0ve_project_app/features/dashboard/widgets/dashboard_header.dart';
import 'package:impr0ve_project_app/features/dashboard/widgets/stat_grid.dart';
import 'package:impr0ve_project_app/features/dashboard/widgets/weekly_trend_chart.dart';
import 'package:impr0ve_project_app/features/dashboard/widgets/productivity_score_card.dart';
import 'package:impr0ve_project_app/features/dashboard/widgets/scope_analysis_card.dart';
import 'package:impr0ve_project_app/features/dashboard/widgets/motivational_widget.dart';
import 'package:impr0ve_project_app/shared/widgets/app_drawer.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(dashboardSummaryProvider);

    return Scaffold(
      drawer: const AppDrawer(),
      body: RefreshIndicator(
        onRefresh: () async => ref.invalidate(dashboardSummaryProvider),
        child: summaryAsync.when(
          data: (summary) => CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 80,
                floating: true,
                pinned: true,
                title: const Text('IMPR0VE', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 18)),
                centerTitle: true,
                backgroundColor: Colors.black,
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      DashboardHeader(summary: summary),
                      const SizedBox(height: 24),
                      StatGrid(summary: summary),
                      const SizedBox(height: 24),
                      ProductivityScoreCard(score: summary.productivityScore),
                      const SizedBox(height: 16),
                      const WeeklyTrendChart(),
                      const SizedBox(height: 16),
                      ScopeAnalysisCard(summary: summary),
                      const SizedBox(height: 16),
                      const MotivationalWidget(),
                      const SizedBox(height: 100), // Extra space for scrolling
                    ],
                  ),
                ),
              ),
            ],
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.cloud_off, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text('Connection Error', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(err.toString(), textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => ref.invalidate(dashboardSummaryProvider),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
