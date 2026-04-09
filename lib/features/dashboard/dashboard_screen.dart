import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../auth/data/auth_repository.dart';
import '../../core/widgets/sanctuary_app_bar.dart';
import '../../core/widgets/task_card.dart';
import '../../core/constants/sanctuary_spacing.dart';
import '../tasks/presentation/bloc/task_bloc.dart';
import '../../core/models/task_model.dart';
import 'widgets/sanctuary_progress_circle.dart';
import 'widgets/focus_area_card.dart';
import 'widgets/daily_wisdom_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _selectedFocus = 'Work';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: const SanctuaryAppBar(
        title: 'Morning Brief',
        showProfile: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: SanctuarySpacing.m),
              _buildGreeting(context),
              const SizedBox(height: SanctuarySpacing.xl),
              
              // Harmony Score Centerpiece
              Center(
                child: BlocBuilder<TaskBloc, TaskState>(
                  builder: (context, state) {
                    double progress = 0.0;
                    if (state is TaskLoaded) {
                      progress = state.completionPercentage;
                    }
                    return SanctuaryProgressCircle(progress: progress);
                  },
                ),
              ),
              const SizedBox(height: SanctuarySpacing.xl),

              // Daily Wisdom
              const DailyWisdomCard(
                quote: "Focus on being productive instead of busy.",
                author: "Tim Ferriss",
              ),
              const SizedBox(height: SanctuarySpacing.xl),

              // Focus Areas
              _buildSectionHeader('FOCUS AREAS'),
              const SizedBox(height: SanctuarySpacing.m),
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    FocusAreaCard(
                      title: 'Work',
                      icon: LucideIcons.briefcase,
                      isSelected: _selectedFocus == 'Work',
                      onTap: () => setState(() => _selectedFocus = 'Work'),
                    ),
                    const SizedBox(width: SanctuarySpacing.s),
                    FocusAreaCard(
                      title: 'Personal',
                      icon: LucideIcons.user,
                      isSelected: _selectedFocus == 'Personal',
                      onTap: () => setState(() => _selectedFocus = 'Personal'),
                    ),
                    const SizedBox(width: SanctuarySpacing.s),
                    FocusAreaCard(
                      title: 'Wellness',
                      icon: LucideIcons.heart,
                      isSelected: _selectedFocus == 'Wellness',
                      onTap: () => setState(() => _selectedFocus = 'Wellness'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: SanctuarySpacing.xl),

              // High Impact Tasks
              _buildSectionHeader('TOP 3 HIGH IMPACT'),
              const SizedBox(height: SanctuarySpacing.m),
              BlocBuilder<TaskBloc, TaskState>(
                builder: (context, state) {
                  if (state is TaskLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is TaskLoaded) {
                    final today = DateTime.now();
                    final highImpact = state.tasks
                        .where((t) => 
                          !t.isCompleted && 
                          t.priority == TaskPriority.high &&
                          t.dueDate.year == today.year &&
                          t.dueDate.month == today.month &&
                          t.dueDate.day == today.day
                        )
                        .take(3)
                        .toList();
                    
                    // Fallback to medium priority if no high impact today
                    if (highImpact.isEmpty) {
                      highImpact.addAll(state.tasks
                        .where((t) => 
                          !t.isCompleted && 
                          t.dueDate.year == today.year &&
                          t.dueDate.month == today.month &&
                          t.dueDate.day == today.day
                        )
                        .take(3)
                        .toList());
                    }
                    
                    if (highImpact.isEmpty) {
                      return Center(
                        child: Text(
                          'No high impact tasks remaining.',
                          style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                        ),
                      );
                    }

                    return Column(
                      children: highImpact.map((task) => Padding(
                        padding: const EdgeInsets.only(bottom: SanctuarySpacing.s),
                        child: TaskCard(
                          title: task.title,
                          category: 'Sanctuary', // Could use task.category if added to Task model
                          time: 'Today',
                          priority: task.priority,
                          isCompleted: task.isCompleted,
                          onToggle: (val) {
                            context.read<TaskBloc>().add(ToggleTaskCompletion(task));
                          },
                        ),
                      )).toList(),
                    );
                  }
                  return const SizedBox();
                },
              ),
              
              const SizedBox(height: 120), // More space for bottom nav
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGreeting(BuildContext context) {
    final userName = context.read<AuthRepository>().userName;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good morning,',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w400,
          ),
        ),
        Text(
          '$userName.',
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: -1,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        letterSpacing: 2,
      ),
    );
  }
}
