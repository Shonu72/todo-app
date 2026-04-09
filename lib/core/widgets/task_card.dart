import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/task_model.dart';

import '../services/haptic_service.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? category;
  final String? time;
  final bool isCompleted;
  final TaskPriority priority;
  final VoidCallback? onTap;
  final ValueChanged<bool?>? onToggle;
  final VoidCallback? onDelete;

  const TaskCard({
    super.key,
    required this.title,
    this.subtitle,
    this.category,
    this.time,
    this.isCompleted = false,
    this.priority = TaskPriority.medium,
    this.onTap,
    this.onToggle,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(title + (time ?? '')),
      direction: DismissDirection.horizontal,
      onDismissed: (direction) {
        if (direction == DismissDirection.endToStart) {
          onDelete?.call();
          HapticService.medium();
        } else {
          onToggle?.call(!isCompleted);
          HapticService.success();
        }
      },
      background: _buildSwipeBackground(
        Alignment.centerLeft,
        isCompleted ? LucideIcons.rotateCcw : LucideIcons.check,
        isCompleted ? Colors.orange : Colors.green,
      ),
      secondaryBackground: _buildSwipeBackground(
        Alignment.centerRight,
        LucideIcons.trash2,
        Theme.of(context).colorScheme.error,
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.04),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Priority Indicator Pill
              Container(
                width: 4.0,
                margin: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: _getPriorityColor(context),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    HapticService.light();
                    onTap?.call();
                  },
                  borderRadius: const BorderRadius.horizontal(
                    right: Radius.circular(16.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(4, 16, 16, 16),
                    child: Row(
                      children: [
                        _CustomCheckbox(
                          value: isCompleted,
                          onChanged: (val) {
                            if (val == true) {
                              HapticService.success();
                            } else {
                              HapticService.light();
                            }
                            onToggle?.call(val);
                          },
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      decoration: isCompleted
                                          ? TextDecoration.lineThrough
                                          : null,
                                      color: isCompleted
                                          ? Theme.of(context).colorScheme.onSurfaceVariant
                                          : Theme.of(context).colorScheme.onSurface,
                                    ),
                              ),
                              if (subtitle != null || category != null || time != null) ...[
                                const SizedBox(height: 4),
                                Text(
                                  '${category ?? ''} ${time != null ? '• $time' : ''} ${subtitle ?? ''}'
                                      .trim(),
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                              ],
                            ],
                          ),
                        ),
                        Icon(
                          LucideIcons.chevronRight,
                          size: 20,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwipeBackground(Alignment alignment, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      alignment: alignment,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Color _getPriorityColor(BuildContext context) {
    switch (priority) {
      case TaskPriority.high:
        return Theme.of(context).colorScheme.error;
      case TaskPriority.medium:
        return Theme.of(context).colorScheme.primary;
      case TaskPriority.low:
        return Theme.of(context).colorScheme.outline;
    }
  }
}

class _CustomCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?>? onChanged;

  const _CustomCheckbox({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged?.call(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: value ? Theme.of(context).colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: value
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outline,
            width: 2,
          ),
        ),
        child: value
            ? const Icon(Icons.check, color: Colors.white, size: 16)
            : null,
      ),
    );
  }
}
