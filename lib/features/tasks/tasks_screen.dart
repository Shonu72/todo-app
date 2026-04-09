import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/sanctuary_spacing.dart';
import '../../core/widgets/sanctuary_app_bar.dart';
import '../../core/widgets/task_card.dart';
import 'presentation/bloc/task_bloc.dart';
import 'presentation/widgets/add_task_bottom_sheet.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  void _onNavigateToDetail(
    BuildContext context,
    String id,
    String title,
    String category,
  ) {
    context.push(
      Uri(
        path: '/task-detail/$id',
        queryParameters: {'title': title, 'category': category},
      ).toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: const SanctuaryAppBar(title: 'All Tasks', showProfile: false),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is TaskLoaded) {
            final tasks = state.tasks;
            if (tasks.isEmpty) {
              return const Center(
                child: Text('No tasks found. Add your first intention.'),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(SanctuarySpacing.m),
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return TaskCard(
                  title: task.title,
                  category: 'Intent', // Placeholder
                  time: 'Today', // Placeholder
                  priority: task.priority,
                  isCompleted: task.isCompleted,
                  onTap: () => _onNavigateToDetail(
                    context,
                    task.id,
                    task.title,
                    'Intent',
                  ),
                  onToggle: (val) {
                    context.read<TaskBloc>().add(ToggleTaskCompletion(task));
                  },
                  onDelete: () {
                    context.read<TaskBloc>().add(DeleteTaskRequested(task.id));
                  },
                );
              },
            );
          }
          if (state is TaskError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 100.0),
        child: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (context) => const AddTaskBottomSheet(),
            );
          },
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}
