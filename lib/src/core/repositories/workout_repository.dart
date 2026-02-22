import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/database.dart';
import 'settings_repository.dart';
import 'package:drift/drift.dart';

final workoutRepositoryProvider = Provider<WorkoutRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return WorkoutRepository(db);
});

class WorkoutRepository {
  final AppDatabase _db;

  WorkoutRepository(this._db);

  Future<void> addWorkout(WorkoutsCompanion workout) async {
    await _db.into(_db.workouts).insert(workout);
  }

  Future<List<Workout>> getAllWorkouts() async {
    return await _db.select(_db.workouts).get();
  }

  Future<void> addSprintLog(SprintLogsCompanion sprintLog) async {
    await _db.into(_db.sprintLogs).insert(sprintLog);
  }

  Future<List<SprintLog>> getSprintLogsForWorkout(String workoutId) async {
    final query = _db.select(_db.sprintLogs)..where((t) => t.workoutId.equals(workoutId));
    return await query.get();
  }
  
  Future<void> saveHealthMetrics(HealthMetricsCompanion metrics) async {
    await _db.into(_db.healthMetrics).insert(metrics);
  }
}
