import 'package:drift/drift.dart';
import 'database.dart';

class SampleDataSeeder {
  static Future<void> seedIfEmpty(AppDatabase db) async {
    final count = await db.tasks.count().getSingle();
    if (count > 0) return;

    final now = DateTime.now();
    
    final sampleTasks = [
      TasksCompanion.insert(
        id: '1',
        title: 'Quarterly Review Meeting',
        description: const Value('Reviewing design systems ROI and team performance metrics for Q2.'),
        dueDate: Value(now.add(const Duration(hours: 2))),
        priority: const Value(2), // High
        collaborators: const Value('A,B,C'),
      ),
      TasksCompanion.insert(
        id: '2',
        title: 'Update Style Guide',
        description: const Value('Main documentation update for the new brand guidelines.'),
        dueDate: Value(now.add(const Duration(hours: 5))),
        priority: const Value(1), // Medium
      ),
      TasksCompanion.insert(
        id: '3',
        title: 'Daily Workout',
        description: const Value('HIIT Session at the gym.'),
        dueDate: Value(now.add(const Duration(hours: 9))),
        priority: const Value(1), // Medium
      ),
    ];

    await db.batch((batch) {
      batch.insertAll(db.tasks, sampleTasks);
    });
  }
}
