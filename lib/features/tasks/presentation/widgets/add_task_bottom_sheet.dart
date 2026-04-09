import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/sanctuary_spacing.dart';
import '../../../../core/models/task_model.dart';
import '../bloc/task_bloc.dart';

class AddTaskBottomSheet extends StatefulWidget {
  const AddTaskBottomSheet({super.key});

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  TaskPriority _selectedPriority = TaskPriority.medium;
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).colorScheme.primary,
              onPrimary: Theme.of(context).colorScheme.onPrimary,
              onSurface: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _onSave() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final newTask = Task(
      id: const Uuid().v4(),
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      dueDate: _selectedDate,
      priority: _selectedPriority,
      isCompleted: false,
      collaborators: const [],
    );

    // Normally we'd have an AddTask event, let's check TaskBloc.
    // Looking at TaskBloc, it doesn't have an AddTask event yet!
    // I should add it.
    
    // For now, I'll use a placeholder or add the event to Bloc first.
    // Actually, I'll add the event to TaskBloc in the next step.
    
    context.read<TaskBloc>().add(AddTaskRequested(newTask));
    
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + SanctuarySpacing.xl,
        top: SanctuarySpacing.xl,
        left: SanctuarySpacing.xl,
        right: SanctuarySpacing.xl,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'New Intention',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(LucideIcons.x, size: 20),
              ),
            ],
          ),
          const SizedBox(height: SanctuarySpacing.l),
          TextFormField(
            controller: _titleController,
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'What is your core focus?',
              hintStyle: TextStyle(color: Theme.of(context).colorScheme.outline),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
              hintMaxLines: 1,
            ),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please give your intention a name';
              }
              return null;
            },
          ),
          const SizedBox(height: SanctuarySpacing.m),
          TextFormField(
            controller: _descController,
            decoration: InputDecoration(
              hintText: 'Add a gentle detail...',
              hintStyle: TextStyle(color: Theme.of(context).colorScheme.outline),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            style: TextStyle(
                fontSize: 16, color: Theme.of(context).colorScheme.onSurfaceVariant),
            maxLines: 3,
            minLines: 1,
          ),
          const SizedBox(height: SanctuarySpacing.xl),
          Text(
            'PRIORITY',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: SanctuarySpacing.m),
          Row(
            children: [
              _PriorityChip(
                label: 'High',
                isSelected: _selectedPriority == TaskPriority.high,
                onSelected: () => setState(() => _selectedPriority = TaskPriority.high),
                color: Theme.of(context).colorScheme.errorContainer,
              ),
              const SizedBox(width: SanctuarySpacing.s),
              _PriorityChip(
                label: 'Medium',
                isSelected: _selectedPriority == TaskPriority.medium,
                onSelected: () => setState(() => _selectedPriority = TaskPriority.medium),
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
              ),
              const SizedBox(width: SanctuarySpacing.s),
              _PriorityChip(
                label: 'Low',
                isSelected: _selectedPriority == TaskPriority.low,
                onSelected: () => setState(() => _selectedPriority = TaskPriority.low),
                color: Theme.of(context).colorScheme.surfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: SanctuarySpacing.xl),
          Row(
            children: [
              InkWell(
                onTap: () => _selectDate(context),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(LucideIcons.calendar,
                          size: 16, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('MMM d, yyyy').format(_selectedDate),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text('Save',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: SanctuarySpacing.xxxl + 50),
        ],
      ),
    ),
    );
  }
}

class _PriorityChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onSelected;
  final Color color;

  const _PriorityChip({
    required this.label,
    required this.isSelected,
    required this.onSelected,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primary : color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isSelected ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
