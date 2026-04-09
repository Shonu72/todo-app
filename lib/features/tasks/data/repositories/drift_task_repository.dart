import 'dart:async';
import 'package:drift/drift.dart';
import '../../../../core/database/database.dart';
import '../../../../core/models/task_model.dart' as domain;
import '../../domain/repositories/task_repository.dart';

class DriftTaskRepository implements TaskRepository {
  final AppDatabase db;

  DriftTaskRepository(this.db);

  @override
  Future<List<domain.Task>> getTasks() async {
    final entries = await db.select(db.tasks).get();
    return entries.map((e) => _mapToDomain(e)).toList();
  }

  @override
  Stream<List<domain.Task>> watchTasks() {
    return db.select(db.tasks).watch().map((entries) {
      return entries.map((e) => _mapToDomain(e)).toList();
    });
  }

  @override
  Future<void> addTask(domain.Task task) async {
    await db.into(db.tasks).insert(
          _mapToCompanion(task),
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> updateTask(domain.Task task) async {
    await (db.update(db.tasks)..where((t) => t.id.equals(task.id)))
        .write(_mapToCompanion(task));
  }

  @override
  Future<void> deleteTask(String id) async {
    await (db.delete(db.tasks)..where((t) => t.id.equals(id))).go();
  }

  domain.Task _mapToDomain(TaskEntry entry) {
    return domain.Task(
      id: entry.id,
      title: entry.title,
      description: entry.description ?? '',
      dueDate: entry.dueDate ?? DateTime.now(),
      isCompleted: entry.isCompleted,
      priority: _intToPriority(entry.priority),
      collaborators: entry.collaborators?.split(',').where((s) => s.isNotEmpty).toList() ?? [],
    );
  }

  TasksCompanion _mapToCompanion(domain.Task task) {
    return TasksCompanion(
      id: Value(task.id),
      title: Value(task.title),
      description: Value(task.description),
      priority: Value(_priorityToInt(task.priority)),
      isCompleted: Value(task.isCompleted),
      dueDate: Value(task.dueDate),
      collaborators: Value(task.collaborators.join(',')),
    );
  }

  int _priorityToInt(domain.TaskPriority priority) {
    switch (priority) {
      case domain.TaskPriority.high:
        return 2;
      case domain.TaskPriority.medium:
        return 1;
      case domain.TaskPriority.low:
        return 0;
    }
  }

  domain.TaskPriority _intToPriority(int value) {
    switch (value) {
      case 2:
        return domain.TaskPriority.high;
      case 0:
        return domain.TaskPriority.low;
      case 1:
      default:
        return domain.TaskPriority.medium;
    }
  }
}
