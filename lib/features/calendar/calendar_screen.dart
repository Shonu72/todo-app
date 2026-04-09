import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';
import '../../core/constants/sanctuary_spacing.dart';
import '../../core/widgets/sanctuary_app_bar.dart';
import '../tasks/presentation/bloc/task_bloc.dart';
import '../tasks/presentation/widgets/add_task_bottom_sheet.dart';
import '../../core/models/task_model.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _selectedDate = DateTime.now();
  late DateTime _focusedMonth;

  @override
  void initState() {
    super.initState();
    _focusedMonth = DateTime(_selectedDate.year, _selectedDate.month);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: const SanctuaryAppBar(
        title: 'Daily Planner',
        showProfile: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildYearHeader(),
            _buildCalendarGrid(),
            const SizedBox(height: SanctuarySpacing.l),
            _buildSectionHeader('NEXT 7 DAYS'),
            _buildPillDateSelector(),
            const SizedBox(height: SanctuarySpacing.l),
            _buildTodayFocusHeader(),
            
            BlocBuilder<TaskBloc, TaskState>(
              builder: (context, state) {
                if (state is TaskLoading) {
                  return const Center(child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: CircularProgressIndicator(),
                  ));
                }
                if (state is TaskLoaded) {
                  final tasksForSelectedDate = state.tasks.where((t) {
                    return t.dueDate.year == _selectedDate.year &&
                        t.dueDate.month == _selectedDate.month &&
                        t.dueDate.day == _selectedDate.day;
                  }).toList();

                  final priorityTasks = tasksForSelectedDate.where((t) => t.priority == TaskPriority.high).toList();
                  final normalTasks = tasksForSelectedDate.where((t) => t.priority != TaskPriority.high).toList();

                  if (tasksForSelectedDate.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(SanctuarySpacing.xl),
                        child: Text(
                          'No intentions for this day.',
                          style: TextStyle(color: colorScheme.outline),
                        ),
                      ),
                    );
                  }

                  return Column(
                    children: [
                      ...priorityTasks.map((task) => _buildTaskListItem(
                        title: task.title,
                        desc: task.description,
                        time: '10:00 AM — 11:30 AM', // Mock time
                        priority: 'HIGH PRIORITY',
                        avatars: task.collaborators.map((c) => 'https://api.dicebear.com/7.x/avataaars/svg?seed=$c').toList(),
                        isCompleted: task.isCompleted,
                      )),
                      ...normalTasks.map((task) => _buildSmallTaskTile(
                        title: task.title,
                        desc: task.description,
                        time: '1:00 PM', // Mock time
                        type: task.priority == TaskPriority.medium ? 'WORK' : 'PERSONAL',
                        icon: task.priority == TaskPriority.medium ? LucideIcons.briefcase : LucideIcons.user,
                        isCompleted: task.isCompleted,
                      )),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),

            const SizedBox(height: SanctuarySpacing.l),
            _buildReflectionCard(),
            const SizedBox(height: 120),
          ],
        ),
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
          backgroundColor: colorScheme.primary,
          child: const Icon(LucideIcons.plus, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildYearHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(SanctuarySpacing.l, SanctuarySpacing.m, SanctuarySpacing.l, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('MMMM yyyy').format(_focusedMonth).toUpperCase(),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              Text(
                'Daily Planner',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildNavButton(LucideIcons.chevronLeft, () {
                setState(() {
                  _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
                });
              }),
              const SizedBox(width: SanctuarySpacing.s),
              _buildNavButton(LucideIcons.chevronRight, () {
                setState(() {
                  _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1);
                });
              }),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 18, color: Theme.of(context).colorScheme.onSurface),
      ),
    );
  }

  Widget _buildCalendarGrid() {
    return Container(
      margin: const EdgeInsets.all(SanctuarySpacing.l),
      padding: const EdgeInsets.all(SanctuarySpacing.l),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT'].map((day) {
              return Text(
                day,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.outline,
                  letterSpacing: 1,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          _buildCalendarRows(),
        ],
      ),
    );
  }

  Widget _buildCalendarRows() {
    final firstDayOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month, 1);
    final lastDayOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 0);
    final startOffset = firstDayOfMonth.weekday % 7;
    
    final prevMonthLastDay = DateTime(_focusedMonth.year, _focusedMonth.month, 0);
    
    return Column(
      children: List.generate(3, (rowIndex) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (colIndex) {
              final dayIndex = rowIndex * 7 + colIndex;
              late DateTime currentDay;
              
              if (dayIndex < startOffset) {
                currentDay = DateTime(prevMonthLastDay.year, prevMonthLastDay.month, prevMonthLastDay.day - (startOffset - dayIndex - 1));
              } else if (dayIndex < startOffset + lastDayOfMonth.day) {
                currentDay = DateTime(_focusedMonth.year, _focusedMonth.month, dayIndex - startOffset + 1);
              } else {
                currentDay = DateTime(_focusedMonth.year, _focusedMonth.month + 1, dayIndex - (startOffset + lastDayOfMonth.day) + 1);
              }

              final isCurrentMonth = currentDay.month == _focusedMonth.month;
              final isSelected = currentDay.year == _selectedDate.year &&
                                currentDay.month == _selectedDate.month &&
                                currentDay.day == _selectedDate.day;
              
              return GestureDetector(
                onTap: () => setState(() => _selectedDate = currentDay),
                child: Column(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        currentDay.day.toString(),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected 
                              ? Colors.white 
                              : (isCurrentMonth ? Theme.of(context).colorScheme.onSurface : Theme.of(context).colorScheme.outline),
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    // Show small dots if there are tasks for this day
                    BlocBuilder<TaskBloc, TaskState>(
                      builder: (context, state) {
                        if (state is TaskLoaded) {
                          final hasTasks = state.tasks.any((t) => 
                            t.dueDate.year == currentDay.year &&
                            t.dueDate.month == currentDay.month &&
                            t.dueDate.day == currentDay.day
                          );
                          if (hasTasks && !isSelected) {
                            return Icon(Icons.circle, size: 3, color: Theme.of(context).colorScheme.primary);
                          }
                        }
                        return const SizedBox(height: 3);
                      },
                    ),
                  ],
                ),
              );
            }),
          ),
        );
      }),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          letterSpacing: 2,
        ),
      ),
    );
  }

  Widget _buildPillDateSelector() {
    return Container(
      height: 100,
      margin: const EdgeInsets.only(top: SanctuarySpacing.m),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.m),
        itemCount: 14, // Show 2 weeks
        itemBuilder: (context, index) {
          final date = DateTime.now().add(Duration(days: index));
          final isSelected = date.year == _selectedDate.year &&
                            date.month == _selectedDate.month &&
                            date.day == _selectedDate.day;
          return GestureDetector(
            onTap: () => setState(() => _selectedDate = date),
            child: Container(
              width: 75,
              margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('E').format(date).toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white70 : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    date.day.toString(),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTodayFocusHeader() {
    return Padding(
      padding: const EdgeInsets.all(SanctuarySpacing.l),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'TODAY\'S FOCUS',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              letterSpacing: 1,
            ),
          ),
          BlocBuilder<TaskBloc, TaskState>(
            builder: (context, state) {
              int remaining = 0;
              if (state is TaskLoaded) {
                remaining = state.tasks.where((t) {
                  return !t.isCompleted &&
                      t.dueDate.year == _selectedDate.year &&
                      t.dueDate.month == _selectedDate.month &&
                      t.dueDate.day == _selectedDate.day;
                }).length;
              }
              return Text(
                '$remaining Tasks Remaining',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTaskListItem({
    required String title,
    required String desc,
    required String time,
    required String priority,
    required List<String> avatars,
    required bool isCompleted,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l, vertical: SanctuarySpacing.s),
      padding: const EdgeInsets.all(SanctuarySpacing.l),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Opacity(
        opacity: isCompleted ? 0.6 : 1.0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    priority,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                  ),
                ),
                Icon(LucideIcons.moreVertical, size: 16, color: Theme.of(context).colorScheme.outline),
              ],
            ),
            const SizedBox(height: SanctuarySpacing.m),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
                decoration: isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              desc,
              style: TextStyle(
                fontSize: 13,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
            ),
            const SizedBox(height: SanctuarySpacing.l),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildAvatarStack(avatars),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarStack(List<String> avatars) {
    return Row(
      children: [
        ...List.generate(avatars.length, (index) {
          return Align(
            widthFactor: 0.6,
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: ClipOval(
                child: SvgPicture.network(
                  avatars[index],
                  fit: BoxFit.cover,
                  placeholderBuilder: (context) => const Center(
                    child: CircularProgressIndicator(strokeWidth: 1),
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSmallTaskTile({
    required String title,
    required String desc,
    required String time,
    required String type,
    required IconData icon,
    required bool isCompleted,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.l, vertical: 4),
      padding: const EdgeInsets.all(SanctuarySpacing.m),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Opacity(
        opacity: isCompleted ? 0.6 : 1.0,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14, 
                      fontWeight: FontWeight.bold,
                      decoration: isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(
                    desc,
                    style: TextStyle(fontSize: 11, color: Theme.of(context).colorScheme.onSurfaceVariant),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  time,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                ),
                Text(
                  type,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReflectionCard() {
    return Container(
      margin: const EdgeInsets.all(SanctuarySpacing.l),
      padding: const EdgeInsets.all(SanctuarySpacing.xl),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Opacity(
              opacity: 0.1,
              child: Icon(LucideIcons.sparkles, size: 100, color: Theme.of(context).colorScheme.onSurface),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Reflect on Your Week',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              BlocBuilder<TaskBloc, TaskState>(
                builder: (context, state) {
                  int percent = 0;
                  if (state is TaskLoaded) {
                    percent = (state.completionPercentage * 100).toInt();
                  }
                  return Text(
                    'You\'ve completed $percent% of your planned tasks this week. Take a moment to see your productivity trends.',
                    style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurfaceVariant, height: 1.4),
                  );
                },
              ),
              const SizedBox(height: SanctuarySpacing.l),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.onSurface,
                  foregroundColor: Theme.of(context).colorScheme.surface,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text('View Insights', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
