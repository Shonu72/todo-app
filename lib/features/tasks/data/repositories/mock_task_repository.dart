import 'dart:async';
import '../../../../core/models/task_model.dart';
import '../../domain/repositories/task_repository.dart';

class MockTaskRepository implements TaskRepository {
  final _controller = StreamController<List<Task>>.broadcast();
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Quarterly Review Meeting',
      description: 'Reviewing design systems ROI and team performance metrics for Q2.',
      dueDate: DateTime(2024, 6, 11, 10, 0),
      priority: TaskPriority.high,
      collaborators: const ['A', 'B', 'C'],
    ),
    Task(
      id: '2',
      title: 'Update Style Guide',
      description: 'Main documentation update for the new brand guidelines.',
      dueDate: DateTime(2024, 6, 11, 13, 0),
      priority: TaskPriority.medium,
    ),
    Task(
      id: '3',
      title: 'Daily Workout',
      description: 'HIIT Session at the gym.',
      dueDate: DateTime(2024, 6, 11, 17, 30),
      priority: TaskPriority.medium,
    ),
  ];

  MockTaskRepository() {
    _emit();
  }

  void _emit() => _controller.add(List.unmodifiable(_tasks));

  @override
  Future<List<Task>> getTasks() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.unmodifiable(_tasks);
  }

  @override
  Future<void> addTask(Task task) async {
    _tasks.add(task);
    _emit();
  }

  @override
  Future<void> updateTask(Task task) async {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      _emit();
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((t) => t.id == id);
    _emit();
  }

  @override
  Stream<List<Task>> watchTasks() => _controller.stream;
}
