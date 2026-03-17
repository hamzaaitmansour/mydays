import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../viewmodels/dashboard_viewmodel.dart';
import '../widgets/feature_card.dart';
import '../widgets/recent_items_section.dart';
import '../widgets/quick_add_bottom_sheet.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardViewModel>().loadDashboardData();
    });
  }

  void _showQuickAdd() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => const QuickAddBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DashboardViewModel>();

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => viewModel.loadDashboardData(),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good Morning,',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.textSecondary),
                      ),
                      Text(
                        'Hamza!',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.dashboard,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Grid of Features
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.85,
                children: [
                  FeatureCard(
                    title: 'Notes',
                    count: '${viewModel.notesCount}',
                    icon: Icons.note,
                    color: AppColors.notes,
                    onTap: () => context.go('/notes'),
                  ),
                  FeatureCard(
                    title: 'Tasks',
                    count: '${viewModel.pendingTasksCount}',
                    icon: Icons.check_circle_outline,
                    color: AppColors.tasks,
                    onTap: () => context.go('/tasks'),
                  ),
                  FeatureCard(
                    title: 'Audio',
                    count: 'Memos',
                    icon: Icons.mic,
                    color: AppColors.audio,
                    onTap: () => context.go('/audio'),
                  ),
                  FeatureCard(
                    title: 'Links',
                    count: 'Saved',
                    icon: Icons.link,
                    color: AppColors.links,
                    onTap: () => context.go('/links'),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              Text('Recent Notes', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              RecentItemsSection(recentNotes: viewModel.recentNotes),

              const SizedBox(height: 80), // Padding for FAB
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showQuickAdd,
        backgroundColor: AppColors.dashboard,
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
    );
  }
}
