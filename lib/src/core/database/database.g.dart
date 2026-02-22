// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $UserSettingsTable extends UserSettings
    with TableInfo<$UserSettingsTable, UserSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _isRamadanModeMeta = const VerificationMeta(
    'isRamadanMode',
  );
  @override
  late final GeneratedColumn<bool> isRamadanMode = GeneratedColumn<bool>(
    'is_ramadan_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_ramadan_mode" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _themeVibeMeta = const VerificationMeta(
    'themeVibe',
  );
  @override
  late final GeneratedColumn<String> themeVibe = GeneratedColumn<String>(
    'theme_vibe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('action'),
  );
  static const VerificationMeta _restDaysPerWeekMeta = const VerificationMeta(
    'restDaysPerWeek',
  );
  @override
  late final GeneratedColumn<int> restDaysPerWeek = GeneratedColumn<int>(
    'rest_days_per_week',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    isRamadanMode,
    themeVibe,
    restDaysPerWeek,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('is_ramadan_mode')) {
      context.handle(
        _isRamadanModeMeta,
        isRamadanMode.isAcceptableOrUnknown(
          data['is_ramadan_mode']!,
          _isRamadanModeMeta,
        ),
      );
    }
    if (data.containsKey('theme_vibe')) {
      context.handle(
        _themeVibeMeta,
        themeVibe.isAcceptableOrUnknown(data['theme_vibe']!, _themeVibeMeta),
      );
    }
    if (data.containsKey('rest_days_per_week')) {
      context.handle(
        _restDaysPerWeekMeta,
        restDaysPerWeek.isAcceptableOrUnknown(
          data['rest_days_per_week']!,
          _restDaysPerWeekMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSetting(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      isRamadanMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_ramadan_mode'],
      )!,
      themeVibe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_vibe'],
      )!,
      restDaysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_days_per_week'],
      )!,
    );
  }

  @override
  $UserSettingsTable createAlias(String alias) {
    return $UserSettingsTable(attachedDatabase, alias);
  }
}

class UserSetting extends DataClass implements Insertable<UserSetting> {
  final int id;
  final bool isRamadanMode;
  final String themeVibe;
  final int restDaysPerWeek;
  const UserSetting({
    required this.id,
    required this.isRamadanMode,
    required this.themeVibe,
    required this.restDaysPerWeek,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['is_ramadan_mode'] = Variable<bool>(isRamadanMode);
    map['theme_vibe'] = Variable<String>(themeVibe);
    map['rest_days_per_week'] = Variable<int>(restDaysPerWeek);
    return map;
  }

  UserSettingsCompanion toCompanion(bool nullToAbsent) {
    return UserSettingsCompanion(
      id: Value(id),
      isRamadanMode: Value(isRamadanMode),
      themeVibe: Value(themeVibe),
      restDaysPerWeek: Value(restDaysPerWeek),
    );
  }

  factory UserSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSetting(
      id: serializer.fromJson<int>(json['id']),
      isRamadanMode: serializer.fromJson<bool>(json['isRamadanMode']),
      themeVibe: serializer.fromJson<String>(json['themeVibe']),
      restDaysPerWeek: serializer.fromJson<int>(json['restDaysPerWeek']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'isRamadanMode': serializer.toJson<bool>(isRamadanMode),
      'themeVibe': serializer.toJson<String>(themeVibe),
      'restDaysPerWeek': serializer.toJson<int>(restDaysPerWeek),
    };
  }

  UserSetting copyWith({
    int? id,
    bool? isRamadanMode,
    String? themeVibe,
    int? restDaysPerWeek,
  }) => UserSetting(
    id: id ?? this.id,
    isRamadanMode: isRamadanMode ?? this.isRamadanMode,
    themeVibe: themeVibe ?? this.themeVibe,
    restDaysPerWeek: restDaysPerWeek ?? this.restDaysPerWeek,
  );
  UserSetting copyWithCompanion(UserSettingsCompanion data) {
    return UserSetting(
      id: data.id.present ? data.id.value : this.id,
      isRamadanMode: data.isRamadanMode.present
          ? data.isRamadanMode.value
          : this.isRamadanMode,
      themeVibe: data.themeVibe.present ? data.themeVibe.value : this.themeVibe,
      restDaysPerWeek: data.restDaysPerWeek.present
          ? data.restDaysPerWeek.value
          : this.restDaysPerWeek,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSetting(')
          ..write('id: $id, ')
          ..write('isRamadanMode: $isRamadanMode, ')
          ..write('themeVibe: $themeVibe, ')
          ..write('restDaysPerWeek: $restDaysPerWeek')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, isRamadanMode, themeVibe, restDaysPerWeek);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSetting &&
          other.id == this.id &&
          other.isRamadanMode == this.isRamadanMode &&
          other.themeVibe == this.themeVibe &&
          other.restDaysPerWeek == this.restDaysPerWeek);
}

class UserSettingsCompanion extends UpdateCompanion<UserSetting> {
  final Value<int> id;
  final Value<bool> isRamadanMode;
  final Value<String> themeVibe;
  final Value<int> restDaysPerWeek;
  const UserSettingsCompanion({
    this.id = const Value.absent(),
    this.isRamadanMode = const Value.absent(),
    this.themeVibe = const Value.absent(),
    this.restDaysPerWeek = const Value.absent(),
  });
  UserSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.isRamadanMode = const Value.absent(),
    this.themeVibe = const Value.absent(),
    this.restDaysPerWeek = const Value.absent(),
  });
  static Insertable<UserSetting> custom({
    Expression<int>? id,
    Expression<bool>? isRamadanMode,
    Expression<String>? themeVibe,
    Expression<int>? restDaysPerWeek,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (isRamadanMode != null) 'is_ramadan_mode': isRamadanMode,
      if (themeVibe != null) 'theme_vibe': themeVibe,
      if (restDaysPerWeek != null) 'rest_days_per_week': restDaysPerWeek,
    });
  }

  UserSettingsCompanion copyWith({
    Value<int>? id,
    Value<bool>? isRamadanMode,
    Value<String>? themeVibe,
    Value<int>? restDaysPerWeek,
  }) {
    return UserSettingsCompanion(
      id: id ?? this.id,
      isRamadanMode: isRamadanMode ?? this.isRamadanMode,
      themeVibe: themeVibe ?? this.themeVibe,
      restDaysPerWeek: restDaysPerWeek ?? this.restDaysPerWeek,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (isRamadanMode.present) {
      map['is_ramadan_mode'] = Variable<bool>(isRamadanMode.value);
    }
    if (themeVibe.present) {
      map['theme_vibe'] = Variable<String>(themeVibe.value);
    }
    if (restDaysPerWeek.present) {
      map['rest_days_per_week'] = Variable<int>(restDaysPerWeek.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsCompanion(')
          ..write('id: $id, ')
          ..write('isRamadanMode: $isRamadanMode, ')
          ..write('themeVibe: $themeVibe, ')
          ..write('restDaysPerWeek: $restDaysPerWeek')
          ..write(')'))
        .toString();
  }
}

class $WorkoutsTable extends Workouts with TableInfo<$WorkoutsTable, Workout> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _perceivedExertionMeta = const VerificationMeta(
    'perceivedExertion',
  );
  @override
  late final GeneratedColumn<int> perceivedExertion = GeneratedColumn<int>(
    'perceived_exertion',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    type,
    durationMinutes,
    perceivedExertion,
    isCompleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workouts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Workout> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationMinutesMeta);
    }
    if (data.containsKey('perceived_exertion')) {
      context.handle(
        _perceivedExertionMeta,
        perceivedExertion.isAcceptableOrUnknown(
          data['perceived_exertion']!,
          _perceivedExertionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_perceivedExertionMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_isCompletedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Workout map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Workout(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      )!,
      perceivedExertion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}perceived_exertion'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
    );
  }

  @override
  $WorkoutsTable createAlias(String alias) {
    return $WorkoutsTable(attachedDatabase, alias);
  }
}

class Workout extends DataClass implements Insertable<Workout> {
  final String id;
  final DateTime date;
  final String type;
  final int durationMinutes;
  final int perceivedExertion;
  final bool isCompleted;
  const Workout({
    required this.id,
    required this.date,
    required this.type,
    required this.durationMinutes,
    required this.perceivedExertion,
    required this.isCompleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    map['type'] = Variable<String>(type);
    map['duration_minutes'] = Variable<int>(durationMinutes);
    map['perceived_exertion'] = Variable<int>(perceivedExertion);
    map['is_completed'] = Variable<bool>(isCompleted);
    return map;
  }

  WorkoutsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutsCompanion(
      id: Value(id),
      date: Value(date),
      type: Value(type),
      durationMinutes: Value(durationMinutes),
      perceivedExertion: Value(perceivedExertion),
      isCompleted: Value(isCompleted),
    );
  }

  factory Workout.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Workout(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      type: serializer.fromJson<String>(json['type']),
      durationMinutes: serializer.fromJson<int>(json['durationMinutes']),
      perceivedExertion: serializer.fromJson<int>(json['perceivedExertion']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'type': serializer.toJson<String>(type),
      'durationMinutes': serializer.toJson<int>(durationMinutes),
      'perceivedExertion': serializer.toJson<int>(perceivedExertion),
      'isCompleted': serializer.toJson<bool>(isCompleted),
    };
  }

  Workout copyWith({
    String? id,
    DateTime? date,
    String? type,
    int? durationMinutes,
    int? perceivedExertion,
    bool? isCompleted,
  }) => Workout(
    id: id ?? this.id,
    date: date ?? this.date,
    type: type ?? this.type,
    durationMinutes: durationMinutes ?? this.durationMinutes,
    perceivedExertion: perceivedExertion ?? this.perceivedExertion,
    isCompleted: isCompleted ?? this.isCompleted,
  );
  Workout copyWithCompanion(WorkoutsCompanion data) {
    return Workout(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      type: data.type.present ? data.type.value : this.type,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      perceivedExertion: data.perceivedExertion.present
          ? data.perceivedExertion.value
          : this.perceivedExertion,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Workout(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('type: $type, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('perceivedExertion: $perceivedExertion, ')
          ..write('isCompleted: $isCompleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    date,
    type,
    durationMinutes,
    perceivedExertion,
    isCompleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Workout &&
          other.id == this.id &&
          other.date == this.date &&
          other.type == this.type &&
          other.durationMinutes == this.durationMinutes &&
          other.perceivedExertion == this.perceivedExertion &&
          other.isCompleted == this.isCompleted);
}

class WorkoutsCompanion extends UpdateCompanion<Workout> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<String> type;
  final Value<int> durationMinutes;
  final Value<int> perceivedExertion;
  final Value<bool> isCompleted;
  final Value<int> rowid;
  const WorkoutsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.type = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.perceivedExertion = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutsCompanion.insert({
    required String id,
    required DateTime date,
    required String type,
    required int durationMinutes,
    required int perceivedExertion,
    required bool isCompleted,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       type = Value(type),
       durationMinutes = Value(durationMinutes),
       perceivedExertion = Value(perceivedExertion),
       isCompleted = Value(isCompleted);
  static Insertable<Workout> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<String>? type,
    Expression<int>? durationMinutes,
    Expression<int>? perceivedExertion,
    Expression<bool>? isCompleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (type != null) 'type': type,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (perceivedExertion != null) 'perceived_exertion': perceivedExertion,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? date,
    Value<String>? type,
    Value<int>? durationMinutes,
    Value<int>? perceivedExertion,
    Value<bool>? isCompleted,
    Value<int>? rowid,
  }) {
    return WorkoutsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      type: type ?? this.type,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      perceivedExertion: perceivedExertion ?? this.perceivedExertion,
      isCompleted: isCompleted ?? this.isCompleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (perceivedExertion.present) {
      map['perceived_exertion'] = Variable<int>(perceivedExertion.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('type: $type, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('perceivedExertion: $perceivedExertion, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SprintLogsTable extends SprintLogs
    with TableInfo<$SprintLogsTable, SprintLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SprintLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workoutIdMeta = const VerificationMeta(
    'workoutId',
  );
  @override
  late final GeneratedColumn<String> workoutId = GeneratedColumn<String>(
    'workout_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workouts (id)',
    ),
  );
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<int> distanceMeters = GeneratedColumn<int>(
    'distance_meters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeSecondsMeta = const VerificationMeta(
    'timeSeconds',
  );
  @override
  late final GeneratedColumn<double> timeSeconds = GeneratedColumn<double>(
    'time_seconds',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topSpeedKmhMeta = const VerificationMeta(
    'topSpeedKmh',
  );
  @override
  late final GeneratedColumn<double> topSpeedKmh = GeneratedColumn<double>(
    'top_speed_kmh',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workoutId,
    distanceMeters,
    timeSeconds,
    topSpeedKmh,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sprint_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SprintLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workout_id')) {
      context.handle(
        _workoutIdMeta,
        workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workoutIdMeta);
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distance_meters']!,
          _distanceMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distanceMetersMeta);
    }
    if (data.containsKey('time_seconds')) {
      context.handle(
        _timeSecondsMeta,
        timeSeconds.isAcceptableOrUnknown(
          data['time_seconds']!,
          _timeSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timeSecondsMeta);
    }
    if (data.containsKey('top_speed_kmh')) {
      context.handle(
        _topSpeedKmhMeta,
        topSpeedKmh.isAcceptableOrUnknown(
          data['top_speed_kmh']!,
          _topSpeedKmhMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SprintLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SprintLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      workoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_id'],
      )!,
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_meters'],
      )!,
      timeSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}time_seconds'],
      )!,
      topSpeedKmh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}top_speed_kmh'],
      ),
    );
  }

  @override
  $SprintLogsTable createAlias(String alias) {
    return $SprintLogsTable(attachedDatabase, alias);
  }
}

class SprintLog extends DataClass implements Insertable<SprintLog> {
  final String id;
  final String workoutId;
  final int distanceMeters;
  final double timeSeconds;
  final double? topSpeedKmh;
  const SprintLog({
    required this.id,
    required this.workoutId,
    required this.distanceMeters,
    required this.timeSeconds,
    this.topSpeedKmh,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workout_id'] = Variable<String>(workoutId);
    map['distance_meters'] = Variable<int>(distanceMeters);
    map['time_seconds'] = Variable<double>(timeSeconds);
    if (!nullToAbsent || topSpeedKmh != null) {
      map['top_speed_kmh'] = Variable<double>(topSpeedKmh);
    }
    return map;
  }

  SprintLogsCompanion toCompanion(bool nullToAbsent) {
    return SprintLogsCompanion(
      id: Value(id),
      workoutId: Value(workoutId),
      distanceMeters: Value(distanceMeters),
      timeSeconds: Value(timeSeconds),
      topSpeedKmh: topSpeedKmh == null && nullToAbsent
          ? const Value.absent()
          : Value(topSpeedKmh),
    );
  }

  factory SprintLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SprintLog(
      id: serializer.fromJson<String>(json['id']),
      workoutId: serializer.fromJson<String>(json['workoutId']),
      distanceMeters: serializer.fromJson<int>(json['distanceMeters']),
      timeSeconds: serializer.fromJson<double>(json['timeSeconds']),
      topSpeedKmh: serializer.fromJson<double?>(json['topSpeedKmh']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workoutId': serializer.toJson<String>(workoutId),
      'distanceMeters': serializer.toJson<int>(distanceMeters),
      'timeSeconds': serializer.toJson<double>(timeSeconds),
      'topSpeedKmh': serializer.toJson<double?>(topSpeedKmh),
    };
  }

  SprintLog copyWith({
    String? id,
    String? workoutId,
    int? distanceMeters,
    double? timeSeconds,
    Value<double?> topSpeedKmh = const Value.absent(),
  }) => SprintLog(
    id: id ?? this.id,
    workoutId: workoutId ?? this.workoutId,
    distanceMeters: distanceMeters ?? this.distanceMeters,
    timeSeconds: timeSeconds ?? this.timeSeconds,
    topSpeedKmh: topSpeedKmh.present ? topSpeedKmh.value : this.topSpeedKmh,
  );
  SprintLog copyWithCompanion(SprintLogsCompanion data) {
    return SprintLog(
      id: data.id.present ? data.id.value : this.id,
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      timeSeconds: data.timeSeconds.present
          ? data.timeSeconds.value
          : this.timeSeconds,
      topSpeedKmh: data.topSpeedKmh.present
          ? data.topSpeedKmh.value
          : this.topSpeedKmh,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SprintLog(')
          ..write('id: $id, ')
          ..write('workoutId: $workoutId, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('timeSeconds: $timeSeconds, ')
          ..write('topSpeedKmh: $topSpeedKmh')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, workoutId, distanceMeters, timeSeconds, topSpeedKmh);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SprintLog &&
          other.id == this.id &&
          other.workoutId == this.workoutId &&
          other.distanceMeters == this.distanceMeters &&
          other.timeSeconds == this.timeSeconds &&
          other.topSpeedKmh == this.topSpeedKmh);
}

class SprintLogsCompanion extends UpdateCompanion<SprintLog> {
  final Value<String> id;
  final Value<String> workoutId;
  final Value<int> distanceMeters;
  final Value<double> timeSeconds;
  final Value<double?> topSpeedKmh;
  final Value<int> rowid;
  const SprintLogsCompanion({
    this.id = const Value.absent(),
    this.workoutId = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.timeSeconds = const Value.absent(),
    this.topSpeedKmh = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SprintLogsCompanion.insert({
    required String id,
    required String workoutId,
    required int distanceMeters,
    required double timeSeconds,
    this.topSpeedKmh = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workoutId = Value(workoutId),
       distanceMeters = Value(distanceMeters),
       timeSeconds = Value(timeSeconds);
  static Insertable<SprintLog> custom({
    Expression<String>? id,
    Expression<String>? workoutId,
    Expression<int>? distanceMeters,
    Expression<double>? timeSeconds,
    Expression<double>? topSpeedKmh,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutId != null) 'workout_id': workoutId,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (timeSeconds != null) 'time_seconds': timeSeconds,
      if (topSpeedKmh != null) 'top_speed_kmh': topSpeedKmh,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SprintLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? workoutId,
    Value<int>? distanceMeters,
    Value<double>? timeSeconds,
    Value<double?>? topSpeedKmh,
    Value<int>? rowid,
  }) {
    return SprintLogsCompanion(
      id: id ?? this.id,
      workoutId: workoutId ?? this.workoutId,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      timeSeconds: timeSeconds ?? this.timeSeconds,
      topSpeedKmh: topSpeedKmh ?? this.topSpeedKmh,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workoutId.present) {
      map['workout_id'] = Variable<String>(workoutId.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<int>(distanceMeters.value);
    }
    if (timeSeconds.present) {
      map['time_seconds'] = Variable<double>(timeSeconds.value);
    }
    if (topSpeedKmh.present) {
      map['top_speed_kmh'] = Variable<double>(topSpeedKmh.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SprintLogsCompanion(')
          ..write('id: $id, ')
          ..write('workoutId: $workoutId, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('timeSeconds: $timeSeconds, ')
          ..write('topSpeedKmh: $topSpeedKmh, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthMetricsTable extends HealthMetrics
    with TableInfo<$HealthMetricsTable, HealthMetric> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthMetricsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avgHeartRateMeta = const VerificationMeta(
    'avgHeartRate',
  );
  @override
  late final GeneratedColumn<int> avgHeartRate = GeneratedColumn<int>(
    'avg_heart_rate',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sleepHoursMeta = const VerificationMeta(
    'sleepHours',
  );
  @override
  late final GeneratedColumn<double> sleepHours = GeneratedColumn<double>(
    'sleep_hours',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    avgHeartRate,
    sleepHours,
    steps,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_metrics';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthMetric> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('avg_heart_rate')) {
      context.handle(
        _avgHeartRateMeta,
        avgHeartRate.isAcceptableOrUnknown(
          data['avg_heart_rate']!,
          _avgHeartRateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_avgHeartRateMeta);
    }
    if (data.containsKey('sleep_hours')) {
      context.handle(
        _sleepHoursMeta,
        sleepHours.isAcceptableOrUnknown(data['sleep_hours']!, _sleepHoursMeta),
      );
    } else if (isInserting) {
      context.missing(_sleepHoursMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    } else if (isInserting) {
      context.missing(_stepsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthMetric map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthMetric(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      avgHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avg_heart_rate'],
      )!,
      sleepHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sleep_hours'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      )!,
    );
  }

  @override
  $HealthMetricsTable createAlias(String alias) {
    return $HealthMetricsTable(attachedDatabase, alias);
  }
}

class HealthMetric extends DataClass implements Insertable<HealthMetric> {
  final String id;
  final DateTime date;
  final int avgHeartRate;
  final double sleepHours;
  final int steps;
  const HealthMetric({
    required this.id,
    required this.date,
    required this.avgHeartRate,
    required this.sleepHours,
    required this.steps,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['date'] = Variable<DateTime>(date);
    map['avg_heart_rate'] = Variable<int>(avgHeartRate);
    map['sleep_hours'] = Variable<double>(sleepHours);
    map['steps'] = Variable<int>(steps);
    return map;
  }

  HealthMetricsCompanion toCompanion(bool nullToAbsent) {
    return HealthMetricsCompanion(
      id: Value(id),
      date: Value(date),
      avgHeartRate: Value(avgHeartRate),
      sleepHours: Value(sleepHours),
      steps: Value(steps),
    );
  }

  factory HealthMetric.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthMetric(
      id: serializer.fromJson<String>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      avgHeartRate: serializer.fromJson<int>(json['avgHeartRate']),
      sleepHours: serializer.fromJson<double>(json['sleepHours']),
      steps: serializer.fromJson<int>(json['steps']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'date': serializer.toJson<DateTime>(date),
      'avgHeartRate': serializer.toJson<int>(avgHeartRate),
      'sleepHours': serializer.toJson<double>(sleepHours),
      'steps': serializer.toJson<int>(steps),
    };
  }

  HealthMetric copyWith({
    String? id,
    DateTime? date,
    int? avgHeartRate,
    double? sleepHours,
    int? steps,
  }) => HealthMetric(
    id: id ?? this.id,
    date: date ?? this.date,
    avgHeartRate: avgHeartRate ?? this.avgHeartRate,
    sleepHours: sleepHours ?? this.sleepHours,
    steps: steps ?? this.steps,
  );
  HealthMetric copyWithCompanion(HealthMetricsCompanion data) {
    return HealthMetric(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      avgHeartRate: data.avgHeartRate.present
          ? data.avgHeartRate.value
          : this.avgHeartRate,
      sleepHours: data.sleepHours.present
          ? data.sleepHours.value
          : this.sleepHours,
      steps: data.steps.present ? data.steps.value : this.steps,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthMetric(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('steps: $steps')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, avgHeartRate, sleepHours, steps);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthMetric &&
          other.id == this.id &&
          other.date == this.date &&
          other.avgHeartRate == this.avgHeartRate &&
          other.sleepHours == this.sleepHours &&
          other.steps == this.steps);
}

class HealthMetricsCompanion extends UpdateCompanion<HealthMetric> {
  final Value<String> id;
  final Value<DateTime> date;
  final Value<int> avgHeartRate;
  final Value<double> sleepHours;
  final Value<int> steps;
  final Value<int> rowid;
  const HealthMetricsCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.avgHeartRate = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.steps = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthMetricsCompanion.insert({
    required String id,
    required DateTime date,
    required int avgHeartRate,
    required double sleepHours,
    required int steps,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       date = Value(date),
       avgHeartRate = Value(avgHeartRate),
       sleepHours = Value(sleepHours),
       steps = Value(steps);
  static Insertable<HealthMetric> custom({
    Expression<String>? id,
    Expression<DateTime>? date,
    Expression<int>? avgHeartRate,
    Expression<double>? sleepHours,
    Expression<int>? steps,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (avgHeartRate != null) 'avg_heart_rate': avgHeartRate,
      if (sleepHours != null) 'sleep_hours': sleepHours,
      if (steps != null) 'steps': steps,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthMetricsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? date,
    Value<int>? avgHeartRate,
    Value<double>? sleepHours,
    Value<int>? steps,
    Value<int>? rowid,
  }) {
    return HealthMetricsCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      avgHeartRate: avgHeartRate ?? this.avgHeartRate,
      sleepHours: sleepHours ?? this.sleepHours,
      steps: steps ?? this.steps,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (avgHeartRate.present) {
      map['avg_heart_rate'] = Variable<int>(avgHeartRate.value);
    }
    if (sleepHours.present) {
      map['sleep_hours'] = Variable<double>(sleepHours.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthMetricsCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('steps: $steps, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserSettingsTable userSettings = $UserSettingsTable(this);
  late final $WorkoutsTable workouts = $WorkoutsTable(this);
  late final $SprintLogsTable sprintLogs = $SprintLogsTable(this);
  late final $HealthMetricsTable healthMetrics = $HealthMetricsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userSettings,
    workouts,
    sprintLogs,
    healthMetrics,
  ];
}

typedef $$UserSettingsTableCreateCompanionBuilder =
    UserSettingsCompanion Function({
      Value<int> id,
      Value<bool> isRamadanMode,
      Value<String> themeVibe,
      Value<int> restDaysPerWeek,
    });
typedef $$UserSettingsTableUpdateCompanionBuilder =
    UserSettingsCompanion Function({
      Value<int> id,
      Value<bool> isRamadanMode,
      Value<String> themeVibe,
      Value<int> restDaysPerWeek,
    });

class $$UserSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRamadanMode => $composableBuilder(
    column: $table.isRamadanMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeVibe => $composableBuilder(
    column: $table.themeVibe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restDaysPerWeek => $composableBuilder(
    column: $table.restDaysPerWeek,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRamadanMode => $composableBuilder(
    column: $table.isRamadanMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeVibe => $composableBuilder(
    column: $table.themeVibe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restDaysPerWeek => $composableBuilder(
    column: $table.restDaysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isRamadanMode => $composableBuilder(
    column: $table.isRamadanMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeVibe =>
      $composableBuilder(column: $table.themeVibe, builder: (column) => column);

  GeneratedColumn<int> get restDaysPerWeek => $composableBuilder(
    column: $table.restDaysPerWeek,
    builder: (column) => column,
  );
}

class $$UserSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserSettingsTable,
          UserSetting,
          $$UserSettingsTableFilterComposer,
          $$UserSettingsTableOrderingComposer,
          $$UserSettingsTableAnnotationComposer,
          $$UserSettingsTableCreateCompanionBuilder,
          $$UserSettingsTableUpdateCompanionBuilder,
          (
            UserSetting,
            BaseReferences<_$AppDatabase, $UserSettingsTable, UserSetting>,
          ),
          UserSetting,
          PrefetchHooks Function()
        > {
  $$UserSettingsTableTableManager(_$AppDatabase db, $UserSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> isRamadanMode = const Value.absent(),
                Value<String> themeVibe = const Value.absent(),
                Value<int> restDaysPerWeek = const Value.absent(),
              }) => UserSettingsCompanion(
                id: id,
                isRamadanMode: isRamadanMode,
                themeVibe: themeVibe,
                restDaysPerWeek: restDaysPerWeek,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> isRamadanMode = const Value.absent(),
                Value<String> themeVibe = const Value.absent(),
                Value<int> restDaysPerWeek = const Value.absent(),
              }) => UserSettingsCompanion.insert(
                id: id,
                isRamadanMode: isRamadanMode,
                themeVibe: themeVibe,
                restDaysPerWeek: restDaysPerWeek,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserSettingsTable,
      UserSetting,
      $$UserSettingsTableFilterComposer,
      $$UserSettingsTableOrderingComposer,
      $$UserSettingsTableAnnotationComposer,
      $$UserSettingsTableCreateCompanionBuilder,
      $$UserSettingsTableUpdateCompanionBuilder,
      (
        UserSetting,
        BaseReferences<_$AppDatabase, $UserSettingsTable, UserSetting>,
      ),
      UserSetting,
      PrefetchHooks Function()
    >;
typedef $$WorkoutsTableCreateCompanionBuilder =
    WorkoutsCompanion Function({
      required String id,
      required DateTime date,
      required String type,
      required int durationMinutes,
      required int perceivedExertion,
      required bool isCompleted,
      Value<int> rowid,
    });
typedef $$WorkoutsTableUpdateCompanionBuilder =
    WorkoutsCompanion Function({
      Value<String> id,
      Value<DateTime> date,
      Value<String> type,
      Value<int> durationMinutes,
      Value<int> perceivedExertion,
      Value<bool> isCompleted,
      Value<int> rowid,
    });

final class $$WorkoutsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkoutsTable, Workout> {
  $$WorkoutsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SprintLogsTable, List<SprintLog>>
  _sprintLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sprintLogs,
    aliasName: $_aliasNameGenerator(db.workouts.id, db.sprintLogs.workoutId),
  );

  $$SprintLogsTableProcessedTableManager get sprintLogsRefs {
    final manager = $$SprintLogsTableTableManager(
      $_db,
      $_db.sprintLogs,
    ).filter((f) => f.workoutId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sprintLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkoutsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutsTable> {
  $$WorkoutsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get perceivedExertion => $composableBuilder(
    column: $table.perceivedExertion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> sprintLogsRefs(
    Expression<bool> Function($$SprintLogsTableFilterComposer f) f,
  ) {
    final $$SprintLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprintLogs,
      getReferencedColumn: (t) => t.workoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprintLogsTableFilterComposer(
            $db: $db,
            $table: $db.sprintLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutsTable> {
  $$WorkoutsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get perceivedExertion => $composableBuilder(
    column: $table.perceivedExertion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutsTable> {
  $$WorkoutsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get perceivedExertion => $composableBuilder(
    column: $table.perceivedExertion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  Expression<T> sprintLogsRefs<T extends Object>(
    Expression<T> Function($$SprintLogsTableAnnotationComposer a) f,
  ) {
    final $$SprintLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sprintLogs,
      getReferencedColumn: (t) => t.workoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SprintLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.sprintLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutsTable,
          Workout,
          $$WorkoutsTableFilterComposer,
          $$WorkoutsTableOrderingComposer,
          $$WorkoutsTableAnnotationComposer,
          $$WorkoutsTableCreateCompanionBuilder,
          $$WorkoutsTableUpdateCompanionBuilder,
          (Workout, $$WorkoutsTableReferences),
          Workout,
          PrefetchHooks Function({bool sprintLogsRefs})
        > {
  $$WorkoutsTableTableManager(_$AppDatabase db, $WorkoutsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int> durationMinutes = const Value.absent(),
                Value<int> perceivedExertion = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutsCompanion(
                id: id,
                date: date,
                type: type,
                durationMinutes: durationMinutes,
                perceivedExertion: perceivedExertion,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime date,
                required String type,
                required int durationMinutes,
                required int perceivedExertion,
                required bool isCompleted,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutsCompanion.insert(
                id: id,
                date: date,
                type: type,
                durationMinutes: durationMinutes,
                perceivedExertion: perceivedExertion,
                isCompleted: isCompleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WorkoutsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sprintLogsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (sprintLogsRefs) db.sprintLogs],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sprintLogsRefs)
                    await $_getPrefetchedData<
                      Workout,
                      $WorkoutsTable,
                      SprintLog
                    >(
                      currentTable: table,
                      referencedTable: $$WorkoutsTableReferences
                          ._sprintLogsRefsTable(db),
                      managerFromTypedResult: (p0) => $$WorkoutsTableReferences(
                        db,
                        table,
                        p0,
                      ).sprintLogsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.workoutId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$WorkoutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutsTable,
      Workout,
      $$WorkoutsTableFilterComposer,
      $$WorkoutsTableOrderingComposer,
      $$WorkoutsTableAnnotationComposer,
      $$WorkoutsTableCreateCompanionBuilder,
      $$WorkoutsTableUpdateCompanionBuilder,
      (Workout, $$WorkoutsTableReferences),
      Workout,
      PrefetchHooks Function({bool sprintLogsRefs})
    >;
typedef $$SprintLogsTableCreateCompanionBuilder =
    SprintLogsCompanion Function({
      required String id,
      required String workoutId,
      required int distanceMeters,
      required double timeSeconds,
      Value<double?> topSpeedKmh,
      Value<int> rowid,
    });
typedef $$SprintLogsTableUpdateCompanionBuilder =
    SprintLogsCompanion Function({
      Value<String> id,
      Value<String> workoutId,
      Value<int> distanceMeters,
      Value<double> timeSeconds,
      Value<double?> topSpeedKmh,
      Value<int> rowid,
    });

final class $$SprintLogsTableReferences
    extends BaseReferences<_$AppDatabase, $SprintLogsTable, SprintLog> {
  $$SprintLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkoutsTable _workoutIdTable(_$AppDatabase db) =>
      db.workouts.createAlias(
        $_aliasNameGenerator(db.sprintLogs.workoutId, db.workouts.id),
      );

  $$WorkoutsTableProcessedTableManager get workoutId {
    final $_column = $_itemColumn<String>('workout_id')!;

    final manager = $$WorkoutsTableTableManager(
      $_db,
      $_db.workouts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SprintLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SprintLogsTable> {
  $$SprintLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get timeSeconds => $composableBuilder(
    column: $table.timeSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get topSpeedKmh => $composableBuilder(
    column: $table.topSpeedKmh,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkoutsTableFilterComposer get workoutId {
    final $$WorkoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableFilterComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprintLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SprintLogsTable> {
  $$SprintLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get timeSeconds => $composableBuilder(
    column: $table.timeSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get topSpeedKmh => $composableBuilder(
    column: $table.topSpeedKmh,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkoutsTableOrderingComposer get workoutId {
    final $$WorkoutsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableOrderingComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprintLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SprintLogsTable> {
  $$SprintLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => column,
  );

  GeneratedColumn<double> get timeSeconds => $composableBuilder(
    column: $table.timeSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<double> get topSpeedKmh => $composableBuilder(
    column: $table.topSpeedKmh,
    builder: (column) => column,
  );

  $$WorkoutsTableAnnotationComposer get workoutId {
    final $$WorkoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SprintLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SprintLogsTable,
          SprintLog,
          $$SprintLogsTableFilterComposer,
          $$SprintLogsTableOrderingComposer,
          $$SprintLogsTableAnnotationComposer,
          $$SprintLogsTableCreateCompanionBuilder,
          $$SprintLogsTableUpdateCompanionBuilder,
          (SprintLog, $$SprintLogsTableReferences),
          SprintLog,
          PrefetchHooks Function({bool workoutId})
        > {
  $$SprintLogsTableTableManager(_$AppDatabase db, $SprintLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SprintLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SprintLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SprintLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workoutId = const Value.absent(),
                Value<int> distanceMeters = const Value.absent(),
                Value<double> timeSeconds = const Value.absent(),
                Value<double?> topSpeedKmh = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SprintLogsCompanion(
                id: id,
                workoutId: workoutId,
                distanceMeters: distanceMeters,
                timeSeconds: timeSeconds,
                topSpeedKmh: topSpeedKmh,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workoutId,
                required int distanceMeters,
                required double timeSeconds,
                Value<double?> topSpeedKmh = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SprintLogsCompanion.insert(
                id: id,
                workoutId: workoutId,
                distanceMeters: distanceMeters,
                timeSeconds: timeSeconds,
                topSpeedKmh: topSpeedKmh,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SprintLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workoutId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workoutId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.workoutId,
                                referencedTable: $$SprintLogsTableReferences
                                    ._workoutIdTable(db),
                                referencedColumn: $$SprintLogsTableReferences
                                    ._workoutIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SprintLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SprintLogsTable,
      SprintLog,
      $$SprintLogsTableFilterComposer,
      $$SprintLogsTableOrderingComposer,
      $$SprintLogsTableAnnotationComposer,
      $$SprintLogsTableCreateCompanionBuilder,
      $$SprintLogsTableUpdateCompanionBuilder,
      (SprintLog, $$SprintLogsTableReferences),
      SprintLog,
      PrefetchHooks Function({bool workoutId})
    >;
typedef $$HealthMetricsTableCreateCompanionBuilder =
    HealthMetricsCompanion Function({
      required String id,
      required DateTime date,
      required int avgHeartRate,
      required double sleepHours,
      required int steps,
      Value<int> rowid,
    });
typedef $$HealthMetricsTableUpdateCompanionBuilder =
    HealthMetricsCompanion Function({
      Value<String> id,
      Value<DateTime> date,
      Value<int> avgHeartRate,
      Value<double> sleepHours,
      Value<int> steps,
      Value<int> rowid,
    });

class $$HealthMetricsTableFilterComposer
    extends Composer<_$AppDatabase, $HealthMetricsTable> {
  $$HealthMetricsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HealthMetricsTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthMetricsTable> {
  $$HealthMetricsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HealthMetricsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthMetricsTable> {
  $$HealthMetricsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => column,
  );

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);
}

class $$HealthMetricsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthMetricsTable,
          HealthMetric,
          $$HealthMetricsTableFilterComposer,
          $$HealthMetricsTableOrderingComposer,
          $$HealthMetricsTableAnnotationComposer,
          $$HealthMetricsTableCreateCompanionBuilder,
          $$HealthMetricsTableUpdateCompanionBuilder,
          (
            HealthMetric,
            BaseReferences<_$AppDatabase, $HealthMetricsTable, HealthMetric>,
          ),
          HealthMetric,
          PrefetchHooks Function()
        > {
  $$HealthMetricsTableTableManager(_$AppDatabase db, $HealthMetricsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthMetricsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthMetricsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthMetricsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> avgHeartRate = const Value.absent(),
                Value<double> sleepHours = const Value.absent(),
                Value<int> steps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthMetricsCompanion(
                id: id,
                date: date,
                avgHeartRate: avgHeartRate,
                sleepHours: sleepHours,
                steps: steps,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime date,
                required int avgHeartRate,
                required double sleepHours,
                required int steps,
                Value<int> rowid = const Value.absent(),
              }) => HealthMetricsCompanion.insert(
                id: id,
                date: date,
                avgHeartRate: avgHeartRate,
                sleepHours: sleepHours,
                steps: steps,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthMetricsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthMetricsTable,
      HealthMetric,
      $$HealthMetricsTableFilterComposer,
      $$HealthMetricsTableOrderingComposer,
      $$HealthMetricsTableAnnotationComposer,
      $$HealthMetricsTableCreateCompanionBuilder,
      $$HealthMetricsTableUpdateCompanionBuilder,
      (
        HealthMetric,
        BaseReferences<_$AppDatabase, $HealthMetricsTable, HealthMetric>,
      ),
      HealthMetric,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserSettingsTableTableManager get userSettings =>
      $$UserSettingsTableTableManager(_db, _db.userSettings);
  $$WorkoutsTableTableManager get workouts =>
      $$WorkoutsTableTableManager(_db, _db.workouts);
  $$SprintLogsTableTableManager get sprintLogs =>
      $$SprintLogsTableTableManager(_db, _db.sprintLogs);
  $$HealthMetricsTableTableManager get healthMetrics =>
      $$HealthMetricsTableTableManager(_db, _db.healthMetrics);
}
