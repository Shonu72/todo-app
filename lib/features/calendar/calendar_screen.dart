import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/sanctuary_colors.dart';
import '../../core/constants/sanctuary_spacing.dart';
import '../../core/widgets/sanctuary_app_bar.dart';
import '../tasks/presentation/bloc/task_bloc.dart';
import '../../core/models/task_model.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  final DateTime _today = DateTime(2024, 6, 11);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SanctuaryColors.surface,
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
                  final priorityTasks = state.tasks.where((t) => t.priority == TaskPriority.high).toList();
                  final normalTasks = state.tasks.where((t) => t.priority != TaskPriority.high).toList();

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
          onPressed: () {},
          backgroundColor: SanctuaryColors.primary,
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
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'JUNE 2024',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: SanctuaryColors.primary,
                ),
              ),
              Text(
                'Daily Planner',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: SanctuaryColors.onSurface,
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildNavButton(LucideIcons.chevronLeft),
              const SizedBox(width: SanctuarySpacing.s),
              _buildNavButton(LucideIcons.chevronRight),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: SanctuaryColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 18, color: SanctuaryColors.onSurface),
    );
  }

  Widget _buildCalendarGrid() {
    return Container(
      margin: const EdgeInsets.all(SanctuarySpacing.l),
      padding: const EdgeInsets.all(SanctuarySpacing.l),
      decoration: BoxDecoration(
        color: SanctuaryColors.surfaceContainerLow.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT'].map((day) {
              return Text(
                day,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: SanctuaryColors.outline,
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
    final List<String> days = [
      '26', '27', '28', '29', '30', '31', '1',
      '2', '3', '4', '5', '6', '7', '8',
      '9', '10', '11', '12', '13', '14', '15'
    ];
    return Column(
      children: List.generate(3, (rowIndex) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (colIndex) {
              final day = days[rowIndex * 7 + colIndex];
              final isCurrentMonth = int.parse(day) < 20 || int.parse(day) == 1;
              final isSelected = day == _today.day.toString();
              final hasDots = day == '6';

              return Column(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? SanctuaryColors.primary : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      day,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isSelected 
                            ? Colors.white 
                            : (isCurrentMonth ? SanctuaryColors.onSurface : SanctuaryColors.outlineVariant),
                      ),
                    ),
                  ),
                  if (hasDots)
                    const Padding(
                      padding: EdgeInsets.only(top: 2),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.circle, size: 3, color: SanctuaryColors.primary),
                          SizedBox(width: 2),
                          Icon(Icons.circle, size: 3, color: SanctuaryColors.primary),
                        ],
                      ),
                    ),
                ],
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
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: SanctuaryColors.onSurfaceVariant,
          letterSpacing: 2,
        ),
      ),
    );
  }

  Widget _buildPillDateSelector() {
    final List<Map<String, String>> nextDays = [
      {'day': 'TUE', 'num': '11'},
      {'day': 'WED', 'num': '12'},
      {'day': 'THU', 'num': '13'},
      {'day': 'FRI', 'num': '14'},
    ];

    return Container(
      height: 100,
      margin: const EdgeInsets.only(top: SanctuarySpacing.m),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: SanctuarySpacing.m),
        itemCount: nextDays.length,
        itemBuilder: (context, index) {
          final isSelected = nextDays[index]['num'] == _today.day.toString();
          return Container(
            width: 75,
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? SanctuaryColors.primary : Colors.white,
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
                  nextDays[index]['day']!,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white70 : SanctuaryColors.onSurfaceVariant,
                  ),
                ),
                Text(
                  nextDays[index]['num']!,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : SanctuaryColors.onSurface,
                  ),
                ),
                if (isSelected) 
                  const SizedBox(height: 4)
              ],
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
          const Text(
            'TODAY\'S FOCUS',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: SanctuaryColors.onSurfaceVariant,
              letterSpacing: 1,
            ),
          ),
          BlocBuilder<TaskBloc, TaskState>(
            builder: (context, state) {
              int remaining = 0;
              if (state is TaskLoaded) {
                remaining = state.tasks.where((t) => !t.isCompleted).length;
              }
              return Text(
                '$remaining Tasks Remaining',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: SanctuaryColors.primary,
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
        color: Colors.white,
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
                    color: SanctuaryColors.priorityHigh,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    priority,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: SanctuaryColors.priorityHighText,
                    ),
                  ),
                ),
                const Icon(LucideIcons.moreVertical, size: 16, color: SanctuaryColors.outline),
              ],
            ),
            const SizedBox(height: SanctuarySpacing.m),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: SanctuaryColors.onSurface,
                decoration: isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              desc,
              style: const TextStyle(
                fontSize: 13,
                color: SanctuaryColors.onSurfaceVariant,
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
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: SanctuaryColors.onSurfaceVariant,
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
                image: DecorationImage(
                  image: NetworkImage(avatars[index]),
                  fit: BoxFit.cover,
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
        color: SanctuaryColors.surfaceContainerLow.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Opacity(
        opacity: isCompleted ? 0.6 : 1.0,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: SanctuaryColors.primary),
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
                    style: const TextStyle(fontSize: 11, color: SanctuaryColors.onSurfaceVariant),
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
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: SanctuaryColors.primary,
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
        color: SanctuaryColors.surfaceContainerHigh.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            bottom: -20,
            child: Opacity(
              opacity: 0.1,
              child: Icon(LucideIcons.sparkles, size: 100, color: SanctuaryColors.onSurface),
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
                    style: const TextStyle(fontSize: 13, color: SanctuaryColors.onSurfaceVariant, height: 1.4),
                  );
                },
              ),
              const SizedBox(height: SanctuarySpacing.l),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: SanctuaryColors.onSurface,
                  foregroundColor: Colors.white,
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
