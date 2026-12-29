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

abstract class Village
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Village._({
    this.id,
    required this.name,
    required this.inviteCode,
    String? mode,
    int? maxMembers,
    int? level,
    int? gold,
    int? xpTotal,
    int? hp,
    int? maxHp,
    String? bossName,
    int? bossLevel,
    int? bossHp,
    int? bossMaxHp,
    int? darbarLevel,
    int? sanctumLevel,
    int? treasuryLevel,
    int? rampartLevel,
    int? barracksLevel,
    String? commonQuestTitle,
    int? commonQuestTargetMins,
    int? commonQuestProgressMins,
    String? status,
    this.founderMemberId,
    bool? chatEnabled,
    DateTime? createdAt,
    DateTime? lastActivityAt,
  }) : mode = mode ?? 'squad',
       maxMembers = maxMembers ?? 10,
       level = level ?? 1,
       gold = gold ?? 150,
       xpTotal = xpTotal ?? 0,
       hp = hp ?? 100,
       maxHp = maxHp ?? 100,
       bossName = bossName ?? 'Kaal-Senapati',
       bossLevel = bossLevel ?? 1,
       bossHp = bossHp ?? 500,
       bossMaxHp = bossMaxHp ?? 500,
       darbarLevel = darbarLevel ?? 1,
       sanctumLevel = sanctumLevel ?? 1,
       treasuryLevel = treasuryLevel ?? 1,
       rampartLevel = rampartLevel ?? 1,
       barracksLevel = barracksLevel ?? 1,
       commonQuestTitle =
           commonQuestTitle ??
           'Fortify the Highland Prakara & Repel Kaal-Senapati',
       commonQuestTargetMins = commonQuestTargetMins ?? 300,
       commonQuestProgressMins = commonQuestProgressMins ?? 0,
       status = status ?? 'active',
       chatEnabled = chatEnabled ?? true,
       createdAt = createdAt ?? DateTime.now(),
       lastActivityAt = lastActivityAt ?? DateTime.now();

  factory Village({
    int? id,
    required String name,
    required String inviteCode,
    String? mode,
    int? maxMembers,
    int? level,
    int? gold,
    int? xpTotal,
    int? hp,
    int? maxHp,
    String? bossName,
    int? bossLevel,
    int? bossHp,
    int? bossMaxHp,
    int? darbarLevel,
    int? sanctumLevel,
    int? treasuryLevel,
    int? rampartLevel,
    int? barracksLevel,
    String? commonQuestTitle,
    int? commonQuestTargetMins,
    int? commonQuestProgressMins,
    String? status,
    int? founderMemberId,
    bool? chatEnabled,
    DateTime? createdAt,
    DateTime? lastActivityAt,
  }) = _VillageImpl;

  factory Village.fromJson(Map<String, dynamic> jsonSerialization) {
    return Village(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      inviteCode: jsonSerialization['inviteCode'] as String,
      mode: jsonSerialization['mode'] as String?,
      maxMembers: jsonSerialization['maxMembers'] as int?,
      level: jsonSerialization['level'] as int?,
      gold: jsonSerialization['gold'] as int?,
      xpTotal: jsonSerialization['xpTotal'] as int?,
      hp: jsonSerialization['hp'] as int?,
      maxHp: jsonSerialization['maxHp'] as int?,
      bossName: jsonSerialization['bossName'] as String?,
      bossLevel: jsonSerialization['bossLevel'] as int?,
      bossHp: jsonSerialization['bossHp'] as int?,
      bossMaxHp: jsonSerialization['bossMaxHp'] as int?,
      darbarLevel: jsonSerialization['darbarLevel'] as int?,
      sanctumLevel: jsonSerialization['sanctumLevel'] as int?,
      treasuryLevel: jsonSerialization['treasuryLevel'] as int?,
      rampartLevel: jsonSerialization['rampartLevel'] as int?,
      barracksLevel: jsonSerialization['barracksLevel'] as int?,
      commonQuestTitle: jsonSerialization['commonQuestTitle'] as String?,
      commonQuestTargetMins: jsonSerialization['commonQuestTargetMins'] as int?,
      commonQuestProgressMins:
          jsonSerialization['commonQuestProgressMins'] as int?,
      status: jsonSerialization['status'] as String?,
      founderMemberId: jsonSerialization['founderMemberId'] as int?,
      chatEnabled: jsonSerialization['chatEnabled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['chatEnabled']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastActivityAt: jsonSerialization['lastActivityAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastActivityAt'],
            ),
    );
  }

  static final t = VillageTable();

  static const db = VillageRepository._();

  @override
  int? id;

  String name;

  String inviteCode;

  String mode;

  int maxMembers;

  int level;

  int gold;

  int xpTotal;

  int hp;

  int maxHp;

  String bossName;

  int bossLevel;

  int bossHp;

  int bossMaxHp;

  int darbarLevel;

  int sanctumLevel;

  int treasuryLevel;

  int rampartLevel;

  int barracksLevel;

  String commonQuestTitle;

  int commonQuestTargetMins;

  int commonQuestProgressMins;

  String status;

  int? founderMemberId;

  bool chatEnabled;

  DateTime createdAt;

  DateTime lastActivityAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Village]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Village copyWith({
    int? id,
    String? name,
    String? inviteCode,
    String? mode,
    int? maxMembers,
    int? level,
    int? gold,
    int? xpTotal,
    int? hp,
    int? maxHp,
    String? bossName,
    int? bossLevel,
    int? bossHp,
    int? bossMaxHp,
    int? darbarLevel,
    int? sanctumLevel,
    int? treasuryLevel,
    int? rampartLevel,
    int? barracksLevel,
    String? commonQuestTitle,
    int? commonQuestTargetMins,
    int? commonQuestProgressMins,
    String? status,
    int? founderMemberId,
    bool? chatEnabled,
    DateTime? createdAt,
    DateTime? lastActivityAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Village',
      if (id != null) 'id': id,
      'name': name,
      'inviteCode': inviteCode,
      'mode': mode,
      'maxMembers': maxMembers,
      'level': level,
      'gold': gold,
      'xpTotal': xpTotal,
      'hp': hp,
      'maxHp': maxHp,
      'bossName': bossName,
      'bossLevel': bossLevel,
      'bossHp': bossHp,
      'bossMaxHp': bossMaxHp,
      'darbarLevel': darbarLevel,
      'sanctumLevel': sanctumLevel,
      'treasuryLevel': treasuryLevel,
      'rampartLevel': rampartLevel,
      'barracksLevel': barracksLevel,
      'commonQuestTitle': commonQuestTitle,
      'commonQuestTargetMins': commonQuestTargetMins,
      'commonQuestProgressMins': commonQuestProgressMins,
      'status': status,
      if (founderMemberId != null) 'founderMemberId': founderMemberId,
      'chatEnabled': chatEnabled,
      'createdAt': createdAt.toJson(),
      'lastActivityAt': lastActivityAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Village',
      if (id != null) 'id': id,
      'name': name,
      'inviteCode': inviteCode,
      'mode': mode,
      'maxMembers': maxMembers,
      'level': level,
      'gold': gold,
      'xpTotal': xpTotal,
      'hp': hp,
      'maxHp': maxHp,
      'bossName': bossName,
      'bossLevel': bossLevel,
      'bossHp': bossHp,
      'bossMaxHp': bossMaxHp,
      'darbarLevel': darbarLevel,
      'sanctumLevel': sanctumLevel,
      'treasuryLevel': treasuryLevel,
      'rampartLevel': rampartLevel,
      'barracksLevel': barracksLevel,
      'commonQuestTitle': commonQuestTitle,
      'commonQuestTargetMins': commonQuestTargetMins,
      'commonQuestProgressMins': commonQuestProgressMins,
      'status': status,
      if (founderMemberId != null) 'founderMemberId': founderMemberId,
      'chatEnabled': chatEnabled,
      'createdAt': createdAt.toJson(),
      'lastActivityAt': lastActivityAt.toJson(),
    };
  }

  static VillageInclude include() {
    return VillageInclude._();
  }

  static VillageIncludeList includeList({
    _is.WhereExpressionBuilder<VillageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VillageTable>? orderBy,
    _is.OrderByListBuilder<VillageTable>? orderByList,
    VillageInclude? include,
  }) {
    return VillageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Village.t),
      orderByList: orderByList?.call(Village.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VillageImpl extends Village {
  _VillageImpl({
    int? id,
    required String name,
    required String inviteCode,
    String? mode,
    int? maxMembers,
    int? level,
    int? gold,
    int? xpTotal,
    int? hp,
    int? maxHp,
    String? bossName,
    int? bossLevel,
    int? bossHp,
    int? bossMaxHp,
    int? darbarLevel,
    int? sanctumLevel,
    int? treasuryLevel,
    int? rampartLevel,
    int? barracksLevel,
    String? commonQuestTitle,
    int? commonQuestTargetMins,
    int? commonQuestProgressMins,
    String? status,
    int? founderMemberId,
    bool? chatEnabled,
    DateTime? createdAt,
    DateTime? lastActivityAt,
  }) : super._(
         id: id,
         name: name,
         inviteCode: inviteCode,
         mode: mode,
         maxMembers: maxMembers,
         level: level,
         gold: gold,
         xpTotal: xpTotal,
         hp: hp,
         maxHp: maxHp,
         bossName: bossName,
         bossLevel: bossLevel,
         bossHp: bossHp,
         bossMaxHp: bossMaxHp,
         darbarLevel: darbarLevel,
         sanctumLevel: sanctumLevel,
         treasuryLevel: treasuryLevel,
         rampartLevel: rampartLevel,
         barracksLevel: barracksLevel,
         commonQuestTitle: commonQuestTitle,
         commonQuestTargetMins: commonQuestTargetMins,
         commonQuestProgressMins: commonQuestProgressMins,
         status: status,
         founderMemberId: founderMemberId,
         chatEnabled: chatEnabled,
         createdAt: createdAt,
         lastActivityAt: lastActivityAt,
       );

  /// Returns a shallow copy of this [Village]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Village copyWith({
    Object? id = _Undefined,
    String? name,
    String? inviteCode,
    String? mode,
    int? maxMembers,
    int? level,
    int? gold,
    int? xpTotal,
    int? hp,
    int? maxHp,
    String? bossName,
    int? bossLevel,
    int? bossHp,
    int? bossMaxHp,
    int? darbarLevel,
    int? sanctumLevel,
    int? treasuryLevel,
    int? rampartLevel,
    int? barracksLevel,
    String? commonQuestTitle,
    int? commonQuestTargetMins,
    int? commonQuestProgressMins,
    String? status,
    Object? founderMemberId = _Undefined,
    bool? chatEnabled,
    DateTime? createdAt,
    DateTime? lastActivityAt,
  }) {
    return Village(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      inviteCode: inviteCode ?? this.inviteCode,
      mode: mode ?? this.mode,
      maxMembers: maxMembers ?? this.maxMembers,
      level: level ?? this.level,
      gold: gold ?? this.gold,
      xpTotal: xpTotal ?? this.xpTotal,
      hp: hp ?? this.hp,
      maxHp: maxHp ?? this.maxHp,
      bossName: bossName ?? this.bossName,
      bossLevel: bossLevel ?? this.bossLevel,
      bossHp: bossHp ?? this.bossHp,
      bossMaxHp: bossMaxHp ?? this.bossMaxHp,
      darbarLevel: darbarLevel ?? this.darbarLevel,
      sanctumLevel: sanctumLevel ?? this.sanctumLevel,
      treasuryLevel: treasuryLevel ?? this.treasuryLevel,
      rampartLevel: rampartLevel ?? this.rampartLevel,
      barracksLevel: barracksLevel ?? this.barracksLevel,
      commonQuestTitle: commonQuestTitle ?? this.commonQuestTitle,
      commonQuestTargetMins:
          commonQuestTargetMins ?? this.commonQuestTargetMins,
      commonQuestProgressMins:
          commonQuestProgressMins ?? this.commonQuestProgressMins,
      status: status ?? this.status,
      founderMemberId: founderMemberId is int?
          ? founderMemberId
          : this.founderMemberId,
      chatEnabled: chatEnabled ?? this.chatEnabled,
      createdAt: createdAt ?? this.createdAt,
      lastActivityAt: lastActivityAt ?? this.lastActivityAt,
    );
  }
}

class VillageUpdateTable extends _is.UpdateTable<VillageTable> {
  VillageUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> inviteCode(String value) => _is.ColumnValue(
    table.inviteCode,
    value,
  );

  _is.ColumnValue<String, String> mode(String value) => _is.ColumnValue(
    table.mode,
    value,
  );

  _is.ColumnValue<int, int> maxMembers(int value) => _is.ColumnValue(
    table.maxMembers,
    value,
  );

  _is.ColumnValue<int, int> level(int value) => _is.ColumnValue(
    table.level,
    value,
  );

  _is.ColumnValue<int, int> gold(int value) => _is.ColumnValue(
    table.gold,
    value,
  );

  _is.ColumnValue<int, int> xpTotal(int value) => _is.ColumnValue(
    table.xpTotal,
    value,
  );

  _is.ColumnValue<int, int> hp(int value) => _is.ColumnValue(
    table.hp,
    value,
  );

  _is.ColumnValue<int, int> maxHp(int value) => _is.ColumnValue(
    table.maxHp,
    value,
  );

  _is.ColumnValue<String, String> bossName(String value) => _is.ColumnValue(
    table.bossName,
    value,
  );

  _is.ColumnValue<int, int> bossLevel(int value) => _is.ColumnValue(
    table.bossLevel,
    value,
  );

  _is.ColumnValue<int, int> bossHp(int value) => _is.ColumnValue(
    table.bossHp,
    value,
  );

  _is.ColumnValue<int, int> bossMaxHp(int value) => _is.ColumnValue(
    table.bossMaxHp,
    value,
  );

  _is.ColumnValue<int, int> darbarLevel(int value) => _is.ColumnValue(
    table.darbarLevel,
    value,
  );

  _is.ColumnValue<int, int> sanctumLevel(int value) => _is.ColumnValue(
    table.sanctumLevel,
    value,
  );

  _is.ColumnValue<int, int> treasuryLevel(int value) => _is.ColumnValue(
    table.treasuryLevel,
    value,
  );

  _is.ColumnValue<int, int> rampartLevel(int value) => _is.ColumnValue(
    table.rampartLevel,
    value,
  );

  _is.ColumnValue<int, int> barracksLevel(int value) => _is.ColumnValue(
    table.barracksLevel,
    value,
  );

  _is.ColumnValue<String, String> commonQuestTitle(String value) =>
      _is.ColumnValue(
        table.commonQuestTitle,
        value,
      );

  _is.ColumnValue<int, int> commonQuestTargetMins(int value) => _is.ColumnValue(
    table.commonQuestTargetMins,
    value,
  );

  _is.ColumnValue<int, int> commonQuestProgressMins(int value) =>
      _is.ColumnValue(
        table.commonQuestProgressMins,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> founderMemberId(int? value) => _is.ColumnValue(
    table.founderMemberId,
    value,
  );

  _is.ColumnValue<bool, bool> chatEnabled(bool value) => _is.ColumnValue(
    table.chatEnabled,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastActivityAt(DateTime value) =>
      _is.ColumnValue(
        table.lastActivityAt,
        value,
      );
}

class VillageTable extends _is.Table<int?> {
  VillageTable({super.tableRelation}) : super(tableName: 'village') {
    updateTable = VillageUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    inviteCode = _is.ColumnString(
      'inviteCode',
      this,
    );
    mode = _is.ColumnString(
      'mode',
      this,
      hasDefault: true,
    );
    maxMembers = _is.ColumnInt(
      'maxMembers',
      this,
      hasDefault: true,
    );
    level = _is.ColumnInt(
      'level',
      this,
      hasDefault: true,
    );
    gold = _is.ColumnInt(
      'gold',
      this,
      hasDefault: true,
    );
    xpTotal = _is.ColumnInt(
      'xpTotal',
      this,
      hasDefault: true,
    );
    hp = _is.ColumnInt(
      'hp',
      this,
      hasDefault: true,
    );
    maxHp = _is.ColumnInt(
      'maxHp',
      this,
      hasDefault: true,
    );
    bossName = _is.ColumnString(
      'bossName',
      this,
      hasDefault: true,
    );
    bossLevel = _is.ColumnInt(
      'bossLevel',
      this,
      hasDefault: true,
    );
    bossHp = _is.ColumnInt(
      'bossHp',
      this,
      hasDefault: true,
    );
    bossMaxHp = _is.ColumnInt(
      'bossMaxHp',
      this,
      hasDefault: true,
    );
    darbarLevel = _is.ColumnInt(
      'darbarLevel',
      this,
      hasDefault: true,
    );
    sanctumLevel = _is.ColumnInt(
      'sanctumLevel',
      this,
      hasDefault: true,
    );
    treasuryLevel = _is.ColumnInt(
      'treasuryLevel',
      this,
      hasDefault: true,
    );
    rampartLevel = _is.ColumnInt(
      'rampartLevel',
      this,
      hasDefault: true,
    );
    barracksLevel = _is.ColumnInt(
      'barracksLevel',
      this,
      hasDefault: true,
    );
    commonQuestTitle = _is.ColumnString(
      'commonQuestTitle',
      this,
      hasDefault: true,
    );
    commonQuestTargetMins = _is.ColumnInt(
      'commonQuestTargetMins',
      this,
      hasDefault: true,
    );
    commonQuestProgressMins = _is.ColumnInt(
      'commonQuestProgressMins',
      this,
      hasDefault: true,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    founderMemberId = _is.ColumnInt(
      'founderMemberId',
      this,
    );
    chatEnabled = _is.ColumnBool(
      'chatEnabled',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    lastActivityAt = _is.ColumnDateTime(
      'lastActivityAt',
      this,
      hasDefault: true,
    );
  }

  late final VillageUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString inviteCode;

  late final _is.ColumnString mode;

  late final _is.ColumnInt maxMembers;

  late final _is.ColumnInt level;

  late final _is.ColumnInt gold;

  late final _is.ColumnInt xpTotal;

  late final _is.ColumnInt hp;

  late final _is.ColumnInt maxHp;

  late final _is.ColumnString bossName;

  late final _is.ColumnInt bossLevel;

  late final _is.ColumnInt bossHp;

  late final _is.ColumnInt bossMaxHp;

  late final _is.ColumnInt darbarLevel;

  late final _is.ColumnInt sanctumLevel;

  late final _is.ColumnInt treasuryLevel;

  late final _is.ColumnInt rampartLevel;

  late final _is.ColumnInt barracksLevel;

  late final _is.ColumnString commonQuestTitle;

  late final _is.ColumnInt commonQuestTargetMins;

  late final _is.ColumnInt commonQuestProgressMins;

  late final _is.ColumnString status;

  late final _is.ColumnInt founderMemberId;

  late final _is.ColumnBool chatEnabled;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime lastActivityAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    inviteCode,
    mode,
    maxMembers,
    level,
    gold,
    xpTotal,
    hp,
    maxHp,
    bossName,
    bossLevel,
    bossHp,
    bossMaxHp,
    darbarLevel,
    sanctumLevel,
    treasuryLevel,
    rampartLevel,
    barracksLevel,
    commonQuestTitle,
    commonQuestTargetMins,
    commonQuestProgressMins,
    status,
    founderMemberId,
    chatEnabled,
    createdAt,
    lastActivityAt,
  ];
}

class VillageInclude extends _is.IncludeObject {
  VillageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Village.t;
}

class VillageIncludeList extends _is.IncludeList {
  VillageIncludeList._({
    _is.WhereExpressionBuilder<VillageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Village.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Village.t;
}

class VillageRepository {
  const VillageRepository._();

  /// Returns a list of [Village]s matching the given query parameters.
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
  Future<List<Village>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VillageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VillageTable>? orderBy,
    _is.OrderByListBuilder<VillageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Village>(
      where: where?.call(Village.t),
      orderBy: orderBy?.call(Village.t),
      orderByList: orderByList?.call(Village.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Village]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Village.t`.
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
  _ida.Stream<List<Village>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VillageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VillageTable>? orderBy,
    _is.OrderByListBuilder<VillageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Village>(
      where: where?.call(Village.t),
      orderBy: orderBy?.call(Village.t),
      orderByList: orderByList?.call(Village.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Village] matching the given query parameters.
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
  Future<Village?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VillageTable>? where,
    int? offset,
    _is.OrderByBuilder<VillageTable>? orderBy,
    _is.OrderByListBuilder<VillageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Village>(
      where: where?.call(Village.t),
      orderBy: orderBy?.call(Village.t),
      orderByList: orderByList?.call(Village.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Village] by its [id] or null if no such row exists.
  Future<Village?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Village>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Village]s in the list and returns the inserted rows.
  ///
  /// The returned [Village]s will have their `id` fields set.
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
  Future<List<Village>> insert(
    _is.DatabaseSession session,
    List<Village> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Village>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Village] and returns the inserted row.
  ///
  /// The returned [Village] will have its `id` field set.
  Future<Village> insertRow(
    _is.DatabaseSession session,
    Village row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Village>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Village]s in the list and returns the resulting rows.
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
  /// The returned [Village]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Village>> upsert(
    _is.DatabaseSession session,
    List<Village> rows, {
    required _is.ColumnSelections<VillageTable> conflictColumns,
    _is.ColumnSelections<VillageTable>? updateColumns,
    _is.WhereExpressionBuilder<VillageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Village>(
      rows,
      conflictColumns: conflictColumns(Village.t),
      updateColumns: updateColumns?.call(Village.t),
      updateWhere: updateWhere?.call(Village.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Village] and returns the resulting row.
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
  /// The returned [Village] will have its `id` field set.
  Future<Village?> upsertRow(
    _is.DatabaseSession session,
    Village row, {
    required _is.ColumnSelections<VillageTable> conflictColumns,
    _is.ColumnSelections<VillageTable>? updateColumns,
    _is.WhereExpressionBuilder<VillageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Village>(
      row,
      conflictColumns: conflictColumns(Village.t),
      updateColumns: updateColumns?.call(Village.t),
      updateWhere: updateWhere?.call(Village.t),
      transaction: transaction,
    );
  }

  /// Updates all [Village]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Village>> update(
    _is.DatabaseSession session,
    List<Village> rows, {
    _is.ColumnSelections<VillageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Village>(
      rows,
      columns: columns?.call(Village.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Village]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Village> updateRow(
    _is.DatabaseSession session,
    Village row, {
    _is.ColumnSelections<VillageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Village>(
      row,
      columns: columns?.call(Village.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Village] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Village?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VillageUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Village>(
      id,
      columnValues: columnValues(Village.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Village]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Village>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VillageUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VillageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VillageTable>? orderBy,
    _is.OrderByListBuilder<VillageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Village>(
      columnValues: columnValues(Village.t.updateTable),
      where: where(Village.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Village.t),
      orderByList: orderByList?.call(Village.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Village]s in the list and returns the deleted rows.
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
  Future<List<Village>> delete(
    _is.DatabaseSession session,
    List<Village> rows, {
    _is.OrderByBuilder<VillageTable>? orderBy,
    _is.OrderByListBuilder<VillageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Village>(
      rows,
      orderBy: orderBy?.call(Village.t),
      orderByList: orderByList?.call(Village.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Village].
  Future<Village> deleteRow(
    _is.DatabaseSession session,
    Village row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Village>(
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
  Future<List<Village>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VillageTable> where,
    _is.OrderByBuilder<VillageTable>? orderBy,
    _is.OrderByListBuilder<VillageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Village>(
      where: where(Village.t),
      orderBy: orderBy?.call(Village.t),
      orderByList: orderByList?.call(Village.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VillageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Village>(
      where: where?.call(Village.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Village] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VillageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Village>(
      where: where(Village.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
