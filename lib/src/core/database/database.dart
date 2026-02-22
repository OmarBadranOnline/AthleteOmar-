import 'package:drift/drift.dart';
import 'connection/shared.dart';

part 'database.g.dart';

class UserSettings extends Table {
  IntColumn get id => integer().autoIncrement()();
  BoolColumn get isRamadanMode => boolean().withDefault(const Constant(false))();
  TextColumn get themeVibe => text().withDefault(const Constant('action'))();
  IntColumn get restDaysPerWeek => integer().withDefault(const Constant(2))();
}

class Workouts extends Table {
  TextColumn get id => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get type => text()();
  IntColumn get durationMinutes => integer()();
  IntColumn get perceivedExertion => integer()();
  BoolColumn get isCompleted => boolean()();

  @override
  Set<Column> get primaryKey => {id};
}

class SprintLogs extends Table {
  TextColumn get id => text()();
  TextColumn get workoutId => text().references(Workouts, #id)();
  IntColumn get distanceMeters => integer()();
  RealColumn get timeSeconds => real()();
  RealColumn get topSpeedKmh => real().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class HealthMetrics extends Table {
  TextColumn get id => text()();
  DateTimeColumn get date => dateTime()();
  IntColumn get avgHeartRate => integer()();
  RealColumn get sleepHours => real()();
  IntColumn get steps => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [UserSettings, Workouts, SprintLogs, HealthMetrics])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  @override
  int get schemaVersion => 1;
}
