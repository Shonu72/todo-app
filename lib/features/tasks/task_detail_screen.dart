import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/sanctuary_colors.dart';
import '../../core/constants/sanctuary_spacing.dart';
import '../../core/widgets/sanctuary_button.dart';
import '../../core/services/haptic_service.dart';

class TaskDetailScreen extends StatefulWidget {
  final String taskId;
  final String title;
  final String? category;

  const TaskDetailScreen({
    super.key,
    required this.taskId,
    required this.title,
    this.category,
  });

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  final List<Map<String, dynamic>> _subtasks = [
    {'title': 'Review guidelines', 'isDone': false},
    {'title': 'Draft initial layout', 'isDone': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SanctuaryColors.surface,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(SanctuarySpacing.l),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: SanctuarySpacing.xl),
                  _buildSectionHeader('NOTES ON INTENT'),
                  const SizedBox(height: SanctuarySpacing.m),
                  _buildIntentNote(),
                  const SizedBox(height: SanctuarySpacing.xl),
                  _buildSectionHeader('SUBTASKS'),
                  const SizedBox(height: SanctuarySpacing.m),
                  ..._subtasks.map((task) => _buildSubtaskItem(task)),
                  _buildAddSubtaskButton(),
                  const SizedBox(height: SanctuarySpacing.xl * 2),
                  SanctuaryButton(
                    text: 'Complete Task',
                    onPressed: () {
                      HapticService.success();
                      context.pop();
                    },
                  ),
                  const SizedBox(height: SanctuarySpacing.m),
                  Center(
                    child: TextButton(
                      onPressed: () => context.pop(),
                      child: Text(
                        'DELETE TASK',
                        style: TextStyle(
                          color: SanctuaryColors.error.withValues(alpha: 0.7),
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: SanctuaryColors.surface,
      elevation: 0,
      pinned: true,
      leading: IconButton(
        icon: const Icon(LucideIcons.arrowLeft, color: SanctuaryColors.onSurface),
        onPressed: () => context.pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(LucideIcons.moreHorizontal, color: SanctuaryColors.onSurface),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.category != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: SanctuaryColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              widget.category!.toUpperCase(),
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: SanctuaryColors.primary,
                letterSpacing: 1,
              ),
            ),
          ),
        const SizedBox(height: SanctuarySpacing.m),
        Text(
          widget.title,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: SanctuaryColors.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: SanctuaryColors.onSurfaceVariant,
        letterSpacing: 2,
      ),
    );
  }

  Widget _buildIntentNote() {
    return Container(
      padding: const EdgeInsets.all(SanctuarySpacing.m),
      decoration: BoxDecoration(
        color: SanctuaryColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const TextField(
        maxLines: 3,
        decoration: InputDecoration(
          hintText: 'What is the underlying goal for this task?',
          hintStyle: TextStyle(fontSize: 14, color: SanctuaryColors.outlineVariant),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildSubtaskItem(Map<String, dynamic> task) {
    return Padding(
      padding: const EdgeInsets.only(bottom: SanctuarySpacing.s),
      child: Row(
        children: [
          Checkbox(
            value: task['isDone'],
            activeColor: SanctuaryColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            onChanged: (val) {
              setState(() => task['isDone'] = val);
              HapticService.selection();
            },
          ),
          Text(
            task['title'],
            style: TextStyle(
              color: task['isDone'] ? SanctuaryColors.onSurfaceVariant : SanctuaryColors.onSurface,
              decoration: task['isDone'] ? TextDecoration.lineThrough : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddSubtaskButton() {
    return TextButton.icon(
      onPressed: () {
        HapticService.light();
      },
      icon: const Icon(LucideIcons.plus, size: 16, color: SanctuaryColors.primary),
      label: const Text(
        'ADD SUBTASK',
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: SanctuaryColors.primary),
      ),
    );
  }
}
