/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class QuestMission
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  QuestMission._({
    this.id,
    required this.villageId,
    this.memberId,
    String? ownerName,
    required this.title,
    String? subjectTag,
    int? targetMinutes,
    int? loggedMinutes,
    int? rewardXp,
    int? rewardGold,
    int? bossDamage,
    bool? isCommonQuest,
    bool? isCompleted,
    DateTime? createdAt,
    this.completedAt,
  }) : ownerName = ownerName ?? '',
       subjectTag = subjectTag ?? 'Core Study',
       targetMinutes = targetMinutes ?? 30,
       loggedMinutes = loggedMinutes ?? 0,
       rewardXp = rewardXp ?? 100,
       rewardGold = rewardGold ?? 65,
       bossDamage = bossDamage ?? 55,
       isCommonQuest = isCommonQuest ?? false,
       isCompleted = isCompleted ?? false,
       createdAt = createdAt ?? DateTime.now();

  factory QuestMission({
    int? id,
    required int villageId,
    int? memberId,
    String? ownerName,
    required String title,
    String? subjectTag,
    int? targetMinutes,
    int? loggedMinutes,
    int? rewardXp,
    int? rewardGold,
    int? bossDamage,
    bool? isCommonQuest,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt,
  }) = _QuestMissionImpl;

  factory QuestMission.fromJson(Map<String, dynamic> jsonSerialization) {
    return QuestMission(
      id: jsonSerialization['id'] as int?,
      villageId: jsonSerialization['villageId'] as int,
      memberId: jsonSerialization['memberId'] as int?,
      ownerName: jsonSerialization['ownerName'] as String?,
      title: jsonSerialization['title'] as String,
      subjectTag: jsonSerialization['subjectTag'] as String?,
      targetMinutes: jsonSerialization['targetMinutes'] as int?,
      loggedMinutes: jsonSerialization['loggedMinutes'] as int?,
      rewardXp: jsonSerialization['rewardXp'] as int?,
      rewardGold: jsonSerialization['rewardGold'] as int?,
      bossDamage: jsonSerialization['bossDamage'] as int?,
      isCommonQuest: jsonSerialization['isCommonQuest'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCommonQuest']),
      isCompleted: jsonSerialization['isCompleted'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCompleted']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = QuestMissionTable();

  static const db = QuestMissionRepository._();

  @override
  int? id;

  int villageId;

  int? memberId;

  String ownerName;

  String title;

  String subjectTag;

  int targetMinutes;

  int loggedMinutes;

  int rewardXp;

  int rewardGold;

  int bossDamage;

  bool isCommonQuest;

  bool isCompleted;

  DateTime createdAt;

  DateTime? completedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [QuestMission]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  QuestMission copyWith({
    int? id,
    int? villageId,
    int? memberId,
    String? ownerName,
    String? title,
    String? subjectTag,
    int? targetMinutes,
    int? loggedMinutes,
    int? rewardXp,
    int? rewardGold,
    int? bossDamage,
    bool? isCommonQuest,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QuestMission',
      if (id != null) 'id': id,
      'villageId': villageId,
      if (memberId != null) 'memberId': memberId,
      'ownerName': ownerName,
      'title': title,
      'subjectTag': subjectTag,
      'targetMinutes': targetMinutes,
      'loggedMinutes': loggedMinutes,
      'rewardXp': rewardXp,
      'rewardGold': rewardGold,
      'bossDamage': bossDamage,
      'isCommonQuest': isCommonQuest,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QuestMission',
      if (id != null) 'id': id,
      'villageId': villageId,
      if (memberId != null) 'memberId': memberId,
      'ownerName': ownerName,
      'title': title,
      'subjectTag': subjectTag,
      'targetMinutes': targetMinutes,
      'loggedMinutes': loggedMinutes,
      'rewardXp': rewardXp,
      'rewardGold': rewardGold,
      'bossDamage': bossDamage,
      'isCommonQuest': isCommonQuest,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  static QuestMissionInclude include() {
    return QuestMissionInclude._();
  }

  static QuestMissionIncludeList includeList({
    _is.WhereExpressionBuilder<QuestMissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestMissionTable>? orderBy,
    _is.OrderByListBuilder<QuestMissionTable>? orderByList,
    QuestMissionInclude? include,
  }) {
    return QuestMissionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestMission.t),
      orderByList: orderByList?.call(QuestMission.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QuestMissionImpl extends QuestMission {
  _QuestMissionImpl({
    int? id,
    required int villageId,
    int? memberId,
    String? ownerName,
    required String title,
    String? subjectTag,
    int? targetMinutes,
    int? loggedMinutes,
    int? rewardXp,
    int? rewardGold,
    int? bossDamage,
    bool? isCommonQuest,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         villageId: villageId,
         memberId: memberId,
         ownerName: ownerName,
         title: title,
         subjectTag: subjectTag,
         targetMinutes: targetMinutes,
         loggedMinutes: loggedMinutes,
         rewardXp: rewardXp,
         rewardGold: rewardGold,
         bossDamage: bossDamage,
         isCommonQuest: isCommonQuest,
         isCompleted: isCompleted,
         createdAt: createdAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [QuestMission]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  QuestMission copyWith({
    Object? id = _Undefined,
    int? villageId,
    Object? memberId = _Undefined,
    String? ownerName,
    String? title,
    String? subjectTag,
    int? targetMinutes,
    int? loggedMinutes,
    int? rewardXp,
    int? rewardGold,
    int? bossDamage,
    bool? isCommonQuest,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? completedAt = const _is.$UndefinedDateTime(),
  }) {
    return QuestMission(
      id: id is int? ? id : this.id,
      villageId: villageId ?? this.villageId,
      memberId: memberId is int? ? memberId : this.memberId,
      ownerName: ownerName ?? this.ownerName,
      title: title ?? this.title,
      subjectTag: subjectTag ?? this.subjectTag,
      targetMinutes: targetMinutes ?? this.targetMinutes,
      loggedMinutes: loggedMinutes ?? this.loggedMinutes,
      rewardXp: rewardXp ?? this.rewardXp,
      rewardGold: rewardGold ?? this.rewardGold,
      bossDamage: bossDamage ?? this.bossDamage,
      isCommonQuest: isCommonQuest ?? this.isCommonQuest,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}

class QuestMissionUpdateTable extends _is.UpdateTable<QuestMissionTable> {
  QuestMissionUpdateTable(super.table);

  _is.ColumnValue<int, int> villageId(int value) => _is.ColumnValue(
    table.villageId,
    value,
  );

  _is.ColumnValue<int, int> memberId(int? value) => _is.ColumnValue(
    table.memberId,
    value,
  );

  _is.ColumnValue<String, String> ownerName(String value) => _is.ColumnValue(
    table.ownerName,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> subjectTag(String value) => _is.ColumnValue(
    table.subjectTag,
    value,
  );

  _is.ColumnValue<int, int> targetMinutes(int value) => _is.ColumnValue(
    table.targetMinutes,
    value,
  );

  _is.ColumnValue<int, int> loggedMinutes(int value) => _is.ColumnValue(
    table.loggedMinutes,
    value,
  );

  _is.ColumnValue<int, int> rewardXp(int value) => _is.ColumnValue(
    table.rewardXp,
    value,
  );

  _is.ColumnValue<int, int> rewardGold(int value) => _is.ColumnValue(
    table.rewardGold,
    value,
  );

  _is.ColumnValue<int, int> bossDamage(int value) => _is.ColumnValue(
    table.bossDamage,
    value,
  );

  _is.ColumnValue<bool, bool> isCommonQuest(bool value) => _is.ColumnValue(
    table.isCommonQuest,
    value,
  );

  _is.ColumnValue<bool, bool> isCompleted(bool value) => _is.ColumnValue(
    table.isCompleted,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );
}

class QuestMissionTable extends _is.Table<int?> {
  QuestMissionTable({super.tableRelation}) : super(tableName: 'quest_mission') {
    updateTable = QuestMissionUpdateTable(this);
    villageId = _is.ColumnInt(
      'villageId',
      this,
    );
    memberId = _is.ColumnInt(
      'memberId',
      this,
    );
    ownerName = _is.ColumnString(
      'ownerName',
      this,
      hasDefault: true,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    subjectTag = _is.ColumnString(
      'subjectTag',
      this,
      hasDefault: true,
    );
    targetMinutes = _is.ColumnInt(
      'targetMinutes',
      this,
      hasDefault: true,
    );
    loggedMinutes = _is.ColumnInt(
      'loggedMinutes',
      this,
      hasDefault: true,
    );
    rewardXp = _is.ColumnInt(
      'rewardXp',
      this,
      hasDefault: true,
    );
    rewardGold = _is.ColumnInt(
      'rewardGold',
      this,
      hasDefault: true,
    );
    bossDamage = _is.ColumnInt(
      'bossDamage',
      this,
      hasDefault: true,
    );
    isCommonQuest = _is.ColumnBool(
      'isCommonQuest',
      this,
      hasDefault: true,
    );
    isCompleted = _is.ColumnBool(
      'isCompleted',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final QuestMissionUpdateTable updateTable;

  late final _is.ColumnInt villageId;

  late final _is.ColumnInt memberId;

  late final _is.ColumnString ownerName;

  late final _is.ColumnString title;

  late final _is.ColumnString subjectTag;

  late final _is.ColumnInt targetMinutes;

  late final _is.ColumnInt loggedMinutes;

  late final _is.ColumnInt rewardXp;

  late final _is.ColumnInt rewardGold;

  late final _is.ColumnInt bossDamage;

  late final _is.ColumnBool isCommonQuest;

  late final _is.ColumnBool isCompleted;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime completedAt;

  @override
  List<_is.Column> get columns => [
    id,
    villageId,
    memberId,
    ownerName,
    title,
    subjectTag,
    targetMinutes,
    loggedMinutes,
    rewardXp,
    rewardGold,
    bossDamage,
    isCommonQuest,
    isCompleted,
    createdAt,
    completedAt,
  ];
}

class QuestMissionInclude extends _is.IncludeObject {
  QuestMissionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => QuestMission.t;
}

class QuestMissionIncludeList extends _is.IncludeList {
  QuestMissionIncludeList._({
    _is.WhereExpressionBuilder<QuestMissionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QuestMission.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => QuestMission.t;
}

class QuestMissionRepository {
  const QuestMissionRepository._();

  /// Returns a list of [QuestMission]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<QuestMission>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestMissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestMissionTable>? orderBy,
    _is.OrderByListBuilder<QuestMissionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QuestMission>(
      where: where?.call(QuestMission.t),
      orderBy: orderBy?.call(QuestMission.t),
      orderByList: orderByList?.call(QuestMission.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [QuestMission]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `QuestMission.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<QuestMission>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestMissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestMissionTable>? orderBy,
    _is.OrderByListBuilder<QuestMissionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<QuestMission>(
      where: where?.call(QuestMission.t),
      orderBy: orderBy?.call(QuestMission.t),
      orderByList: orderByList?.call(QuestMission.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [QuestMission] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<QuestMission?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestMissionTable>? where,
    int? offset,
    _is.OrderByBuilder<QuestMissionTable>? orderBy,
    _is.OrderByListBuilder<QuestMissionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QuestMission>(
      where: where?.call(QuestMission.t),
      orderBy: orderBy?.call(QuestMission.t),
      orderByList: orderByList?.call(QuestMission.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QuestMission] by its [id] or null if no such row exists.
  Future<QuestMission?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QuestMission>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QuestMission]s in the list and returns the inserted rows.
  ///
  /// The returned [QuestMission]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestMission>> insert(
    _is.DatabaseSession session,
    List<QuestMission> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<QuestMission>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [QuestMission] and returns the inserted row.
  ///
  /// The returned [QuestMission] will have its `id` field set.
  Future<QuestMission> insertRow(
    _is.DatabaseSession session,
    QuestMission row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<QuestMission>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [QuestMission]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [QuestMission]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestMission>> upsert(
    _is.DatabaseSession session,
    List<QuestMission> rows, {
    required _is.ColumnSelections<QuestMissionTable> conflictColumns,
    _is.ColumnSelections<QuestMissionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestMissionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<QuestMission>(
      rows,
      conflictColumns: conflictColumns(QuestMission.t),
      updateColumns: updateColumns?.call(QuestMission.t),
      updateWhere: updateWhere?.call(QuestMission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [QuestMission] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [QuestMission] will have its `id` field set.
  Future<QuestMission?> upsertRow(
    _is.DatabaseSession session,
    QuestMission row, {
    required _is.ColumnSelections<QuestMissionTable> conflictColumns,
    _is.ColumnSelections<QuestMissionTable>? updateColumns,
    _is.WhereExpressionBuilder<QuestMissionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<QuestMission>(
      row,
      conflictColumns: conflictColumns(QuestMission.t),
      updateColumns: updateColumns?.call(QuestMission.t),
      updateWhere: updateWhere?.call(QuestMission.t),
      transaction: transaction,
    );
  }

  /// Updates all [QuestMission]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestMission>> update(
    _is.DatabaseSession session,
    List<QuestMission> rows, {
    _is.ColumnSelections<QuestMissionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<QuestMission>(
      rows,
      columns: columns?.call(QuestMission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [QuestMission]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QuestMission> updateRow(
    _is.DatabaseSession session,
    QuestMission row, {
    _is.ColumnSelections<QuestMissionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<QuestMission>(
      row,
      columns: columns?.call(QuestMission.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QuestMission] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QuestMission?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<QuestMissionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<QuestMission>(
      id,
      columnValues: columnValues(QuestMission.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QuestMission]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestMission>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<QuestMissionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<QuestMissionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<QuestMissionTable>? orderBy,
    _is.OrderByListBuilder<QuestMissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<QuestMission>(
      columnValues: columnValues(QuestMission.t.updateTable),
      where: where(QuestMission.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QuestMission.t),
      orderByList: orderByList?.call(QuestMission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [QuestMission]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestMission>> delete(
    _is.DatabaseSession session,
    List<QuestMission> rows, {
    _is.OrderByBuilder<QuestMissionTable>? orderBy,
    _is.OrderByListBuilder<QuestMissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<QuestMission>(
      rows,
      orderBy: orderBy?.call(QuestMission.t),
      orderByList: orderByList?.call(QuestMission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [QuestMission].
  Future<QuestMission> deleteRow(
    _is.DatabaseSession session,
    QuestMission row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QuestMission>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<QuestMission>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestMissionTable> where,
    _is.OrderByBuilder<QuestMissionTable>? orderBy,
    _is.OrderByListBuilder<QuestMissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<QuestMission>(
      where: where(QuestMission.t),
      orderBy: orderBy?.call(QuestMission.t),
      orderByList: orderByList?.call(QuestMission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<QuestMissionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<QuestMission>(
      where: where?.call(QuestMission.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QuestMission] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<QuestMissionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QuestMission>(
      where: where(QuestMission.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
