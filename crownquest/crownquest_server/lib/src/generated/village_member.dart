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

abstract class VillageMember
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VillageMember._({
    this.id,
    required this.villageId,
    required this.playerName,
    String? gender,
    String? avatarCrest,
    int? positionRank,
    String? royalTitle,
    int? xp,
    int? goldContributed,
    int? studyMinutes,
    int? missionsCompleted,
    int? dailyTargetMins,
    int? todayStudyMins,
    int? dailyBreakBudgetMins,
    int? todayBreakMins,
    bool? hasBurnoutDebuff,
    bool? isFocusingNow,
    String? currentFocusTask,
    bool? isDetached,
    int? streakDays,
    String? bioTag,
    String? auraElement,
    this.googleSub,
    this.email,
    this.avatarUrl,
    DateTime? joinedAt,
    DateTime? lastTaskAt,
  }) : gender = gender ?? 'male',
       avatarCrest = avatarCrest ?? 'lion',
       positionRank = positionRank ?? 10,
       royalTitle = royalTitle ?? 'Villager',
       xp = xp ?? 0,
       goldContributed = goldContributed ?? 0,
       studyMinutes = studyMinutes ?? 0,
       missionsCompleted = missionsCompleted ?? 0,
       dailyTargetMins = dailyTargetMins ?? 90,
       todayStudyMins = todayStudyMins ?? 0,
       dailyBreakBudgetMins = dailyBreakBudgetMins ?? 60,
       todayBreakMins = todayBreakMins ?? 0,
       hasBurnoutDebuff = hasBurnoutDebuff ?? false,
       isFocusingNow = isFocusingNow ?? false,
       currentFocusTask = currentFocusTask ?? '',
       isDetached = isDetached ?? false,
       streakDays = streakDays ?? 1,
       bioTag = bioTag ?? 'PCMB Scholar',
       auraElement = auraElement ?? 'fire',
       joinedAt = joinedAt ?? DateTime.now(),
       lastTaskAt = lastTaskAt ?? DateTime.now();

  factory VillageMember({
    int? id,
    required int villageId,
    required String playerName,
    String? gender,
    String? avatarCrest,
    int? positionRank,
    String? royalTitle,
    int? xp,
    int? goldContributed,
    int? studyMinutes,
    int? missionsCompleted,
    int? dailyTargetMins,
    int? todayStudyMins,
    int? dailyBreakBudgetMins,
    int? todayBreakMins,
    bool? hasBurnoutDebuff,
    bool? isFocusingNow,
    String? currentFocusTask,
    bool? isDetached,
    int? streakDays,
    String? bioTag,
    String? auraElement,
    String? googleSub,
    String? email,
    String? avatarUrl,
    DateTime? joinedAt,
    DateTime? lastTaskAt,
  }) = _VillageMemberImpl;

  factory VillageMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return VillageMember(
      id: jsonSerialization['id'] as int?,
      villageId: jsonSerialization['villageId'] as int,
      playerName: jsonSerialization['playerName'] as String,
      gender: jsonSerialization['gender'] as String?,
      avatarCrest: jsonSerialization['avatarCrest'] as String?,
      positionRank: jsonSerialization['positionRank'] as int?,
      royalTitle: jsonSerialization['royalTitle'] as String?,
      xp: jsonSerialization['xp'] as int?,
      goldContributed: jsonSerialization['goldContributed'] as int?,
      studyMinutes: jsonSerialization['studyMinutes'] as int?,
      missionsCompleted: jsonSerialization['missionsCompleted'] as int?,
      dailyTargetMins: jsonSerialization['dailyTargetMins'] as int?,
      todayStudyMins: jsonSerialization['todayStudyMins'] as int?,
      dailyBreakBudgetMins: jsonSerialization['dailyBreakBudgetMins'] as int?,
      todayBreakMins: jsonSerialization['todayBreakMins'] as int?,
      hasBurnoutDebuff: jsonSerialization['hasBurnoutDebuff'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['hasBurnoutDebuff'],
            ),
      isFocusingNow: jsonSerialization['isFocusingNow'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isFocusingNow']),
      currentFocusTask: jsonSerialization['currentFocusTask'] as String?,
      isDetached: jsonSerialization['isDetached'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isDetached']),
      streakDays: jsonSerialization['streakDays'] as int?,
      bioTag: jsonSerialization['bioTag'] as String?,
      auraElement: jsonSerialization['auraElement'] as String?,
      googleSub: jsonSerialization['googleSub'] as String?,
      email: jsonSerialization['email'] as String?,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      lastTaskAt: jsonSerialization['lastTaskAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastTaskAt']),
    );
  }

  static final t = VillageMemberTable();

  static const db = VillageMemberRepository._();

  @override
  int? id;

  int villageId;

  String playerName;

  String gender;

  String avatarCrest;

  int positionRank;

  String royalTitle;

  int xp;

  int goldContributed;

  int studyMinutes;

  int missionsCompleted;

  int dailyTargetMins;

  int todayStudyMins;

  int dailyBreakBudgetMins;

  int todayBreakMins;

  bool hasBurnoutDebuff;

  bool isFocusingNow;

  String currentFocusTask;

  bool isDetached;

  int streakDays;

  String bioTag;

  String auraElement;

  String? googleSub;

  String? email;

  String? avatarUrl;

  DateTime joinedAt;

  DateTime lastTaskAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VillageMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VillageMember copyWith({
    int? id,
    int? villageId,
    String? playerName,
    String? gender,
    String? avatarCrest,
    int? positionRank,
    String? royalTitle,
    int? xp,
    int? goldContributed,
    int? studyMinutes,
    int? missionsCompleted,
    int? dailyTargetMins,
    int? todayStudyMins,
    int? dailyBreakBudgetMins,
    int? todayBreakMins,
    bool? hasBurnoutDebuff,
    bool? isFocusingNow,
    String? currentFocusTask,
    bool? isDetached,
    int? streakDays,
    String? bioTag,
    String? auraElement,
    String? googleSub,
    String? email,
    String? avatarUrl,
    DateTime? joinedAt,
    DateTime? lastTaskAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VillageMember',
      if (id != null) 'id': id,
      'villageId': villageId,
      'playerName': playerName,
      'gender': gender,
      'avatarCrest': avatarCrest,
      'positionRank': positionRank,
      'royalTitle': royalTitle,
      'xp': xp,
      'goldContributed': goldContributed,
      'studyMinutes': studyMinutes,
      'missionsCompleted': missionsCompleted,
      'dailyTargetMins': dailyTargetMins,
      'todayStudyMins': todayStudyMins,
      'dailyBreakBudgetMins': dailyBreakBudgetMins,
      'todayBreakMins': todayBreakMins,
      'hasBurnoutDebuff': hasBurnoutDebuff,
      'isFocusingNow': isFocusingNow,
      'currentFocusTask': currentFocusTask,
      'isDetached': isDetached,
      'streakDays': streakDays,
      'bioTag': bioTag,
      'auraElement': auraElement,
      if (googleSub != null) 'googleSub': googleSub,
      if (email != null) 'email': email,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'joinedAt': joinedAt.toJson(),
      'lastTaskAt': lastTaskAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VillageMember',
      if (id != null) 'id': id,
      'villageId': villageId,
      'playerName': playerName,
      'gender': gender,
      'avatarCrest': avatarCrest,
      'positionRank': positionRank,
      'royalTitle': royalTitle,
      'xp': xp,
      'goldContributed': goldContributed,
      'studyMinutes': studyMinutes,
      'missionsCompleted': missionsCompleted,
      'dailyTargetMins': dailyTargetMins,
      'todayStudyMins': todayStudyMins,
      'dailyBreakBudgetMins': dailyBreakBudgetMins,
      'todayBreakMins': todayBreakMins,
      'hasBurnoutDebuff': hasBurnoutDebuff,
      'isFocusingNow': isFocusingNow,
      'currentFocusTask': currentFocusTask,
      'isDetached': isDetached,
      'streakDays': streakDays,
      'bioTag': bioTag,
      'auraElement': auraElement,
      if (googleSub != null) 'googleSub': googleSub,
      if (email != null) 'email': email,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'joinedAt': joinedAt.toJson(),
      'lastTaskAt': lastTaskAt.toJson(),
    };
  }

  static VillageMemberInclude include() {
    return VillageMemberInclude._();
  }

  static VillageMemberIncludeList includeList({
    _is.WhereExpressionBuilder<VillageMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VillageMemberTable>? orderBy,
    _is.OrderByListBuilder<VillageMemberTable>? orderByList,
    VillageMemberInclude? include,
  }) {
    return VillageMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VillageMember.t),
      orderByList: orderByList?.call(VillageMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VillageMemberImpl extends VillageMember {
  _VillageMemberImpl({
    int? id,
    required int villageId,
    required String playerName,
    String? gender,
    String? avatarCrest,
    int? positionRank,
    String? royalTitle,
    int? xp,
    int? goldContributed,
    int? studyMinutes,
    int? missionsCompleted,
    int? dailyTargetMins,
    int? todayStudyMins,
    int? dailyBreakBudgetMins,
    int? todayBreakMins,
    bool? hasBurnoutDebuff,
    bool? isFocusingNow,
    String? currentFocusTask,
    bool? isDetached,
    int? streakDays,
    String? bioTag,
    String? auraElement,
    String? googleSub,
    String? email,
    String? avatarUrl,
    DateTime? joinedAt,
    DateTime? lastTaskAt,
  }) : super._(
         id: id,
         villageId: villageId,
         playerName: playerName,
         gender: gender,
         avatarCrest: avatarCrest,
         positionRank: positionRank,
         royalTitle: royalTitle,
         xp: xp,
         goldContributed: goldContributed,
         studyMinutes: studyMinutes,
         missionsCompleted: missionsCompleted,
         dailyTargetMins: dailyTargetMins,
         todayStudyMins: todayStudyMins,
         dailyBreakBudgetMins: dailyBreakBudgetMins,
         todayBreakMins: todayBreakMins,
         hasBurnoutDebuff: hasBurnoutDebuff,
         isFocusingNow: isFocusingNow,
         currentFocusTask: currentFocusTask,
         isDetached: isDetached,
         streakDays: streakDays,
         bioTag: bioTag,
         auraElement: auraElement,
         googleSub: googleSub,
         email: email,
         avatarUrl: avatarUrl,
         joinedAt: joinedAt,
         lastTaskAt: lastTaskAt,
       );

  /// Returns a shallow copy of this [VillageMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VillageMember copyWith({
    Object? id = _Undefined,
    int? villageId,
    String? playerName,
    String? gender,
    String? avatarCrest,
    int? positionRank,
    String? royalTitle,
    int? xp,
    int? goldContributed,
    int? studyMinutes,
    int? missionsCompleted,
    int? dailyTargetMins,
    int? todayStudyMins,
    int? dailyBreakBudgetMins,
    int? todayBreakMins,
    bool? hasBurnoutDebuff,
    bool? isFocusingNow,
    String? currentFocusTask,
    bool? isDetached,
    int? streakDays,
    String? bioTag,
    String? auraElement,
    Object? googleSub = _Undefined,
    Object? email = _Undefined,
    Object? avatarUrl = _Undefined,
    DateTime? joinedAt,
    DateTime? lastTaskAt,
  }) {
    return VillageMember(
      id: id is int? ? id : this.id,
      villageId: villageId ?? this.villageId,
      playerName: playerName ?? this.playerName,
      gender: gender ?? this.gender,
      avatarCrest: avatarCrest ?? this.avatarCrest,
      positionRank: positionRank ?? this.positionRank,
      royalTitle: royalTitle ?? this.royalTitle,
      xp: xp ?? this.xp,
      goldContributed: goldContributed ?? this.goldContributed,
      studyMinutes: studyMinutes ?? this.studyMinutes,
      missionsCompleted: missionsCompleted ?? this.missionsCompleted,
      dailyTargetMins: dailyTargetMins ?? this.dailyTargetMins,
      todayStudyMins: todayStudyMins ?? this.todayStudyMins,
      dailyBreakBudgetMins: dailyBreakBudgetMins ?? this.dailyBreakBudgetMins,
      todayBreakMins: todayBreakMins ?? this.todayBreakMins,
      hasBurnoutDebuff: hasBurnoutDebuff ?? this.hasBurnoutDebuff,
      isFocusingNow: isFocusingNow ?? this.isFocusingNow,
      currentFocusTask: currentFocusTask ?? this.currentFocusTask,
      isDetached: isDetached ?? this.isDetached,
      streakDays: streakDays ?? this.streakDays,
      bioTag: bioTag ?? this.bioTag,
      auraElement: auraElement ?? this.auraElement,
      googleSub: googleSub is String? ? googleSub : this.googleSub,
      email: email is String? ? email : this.email,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      joinedAt: joinedAt ?? this.joinedAt,
      lastTaskAt: lastTaskAt ?? this.lastTaskAt,
    );
  }
}

class VillageMemberUpdateTable extends _is.UpdateTable<VillageMemberTable> {
  VillageMemberUpdateTable(super.table);

  _is.ColumnValue<int, int> villageId(int value) => _is.ColumnValue(
    table.villageId,
    value,
  );

  _is.ColumnValue<String, String> playerName(String value) => _is.ColumnValue(
    table.playerName,
    value,
  );

  _is.ColumnValue<String, String> gender(String value) => _is.ColumnValue(
    table.gender,
    value,
  );

  _is.ColumnValue<String, String> avatarCrest(String value) => _is.ColumnValue(
    table.avatarCrest,
    value,
  );

  _is.ColumnValue<int, int> positionRank(int value) => _is.ColumnValue(
    table.positionRank,
    value,
  );

  _is.ColumnValue<String, String> royalTitle(String value) => _is.ColumnValue(
    table.royalTitle,
    value,
  );

  _is.ColumnValue<int, int> xp(int value) => _is.ColumnValue(
    table.xp,
    value,
  );

  _is.ColumnValue<int, int> goldContributed(int value) => _is.ColumnValue(
    table.goldContributed,
    value,
  );

  _is.ColumnValue<int, int> studyMinutes(int value) => _is.ColumnValue(
    table.studyMinutes,
    value,
  );

  _is.ColumnValue<int, int> missionsCompleted(int value) => _is.ColumnValue(
    table.missionsCompleted,
    value,
  );

  _is.ColumnValue<int, int> dailyTargetMins(int value) => _is.ColumnValue(
    table.dailyTargetMins,
    value,
  );

  _is.ColumnValue<int, int> todayStudyMins(int value) => _is.ColumnValue(
    table.todayStudyMins,
    value,
  );

  _is.ColumnValue<int, int> dailyBreakBudgetMins(int value) => _is.ColumnValue(
    table.dailyBreakBudgetMins,
    value,
  );

  _is.ColumnValue<int, int> todayBreakMins(int value) => _is.ColumnValue(
    table.todayBreakMins,
    value,
  );

  _is.ColumnValue<bool, bool> hasBurnoutDebuff(bool value) => _is.ColumnValue(
    table.hasBurnoutDebuff,
    value,
  );

  _is.ColumnValue<bool, bool> isFocusingNow(bool value) => _is.ColumnValue(
    table.isFocusingNow,
    value,
  );

  _is.ColumnValue<String, String> currentFocusTask(String value) =>
      _is.ColumnValue(
        table.currentFocusTask,
        value,
      );

  _is.ColumnValue<bool, bool> isDetached(bool value) => _is.ColumnValue(
    table.isDetached,
    value,
  );

  _is.ColumnValue<int, int> streakDays(int value) => _is.ColumnValue(
    table.streakDays,
    value,
  );

  _is.ColumnValue<String, String> bioTag(String value) => _is.ColumnValue(
    table.bioTag,
    value,
  );

  _is.ColumnValue<String, String> auraElement(String value) => _is.ColumnValue(
    table.auraElement,
    value,
  );

  _is.ColumnValue<String, String> googleSub(String? value) => _is.ColumnValue(
    table.googleSub,
    value,
  );

  _is.ColumnValue<String, String> email(String? value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> avatarUrl(String? value) => _is.ColumnValue(
    table.avatarUrl,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastTaskAt(DateTime value) =>
      _is.ColumnValue(
        table.lastTaskAt,
        value,
      );
}

class VillageMemberTable extends _is.Table<int?> {
  VillageMemberTable({super.tableRelation})
    : super(tableName: 'village_member') {
    updateTable = VillageMemberUpdateTable(this);
    villageId = _is.ColumnInt(
      'villageId',
      this,
    );
    playerName = _is.ColumnString(
      'playerName',
      this,
    );
    gender = _is.ColumnString(
      'gender',
      this,
      hasDefault: true,
    );
    avatarCrest = _is.ColumnString(
      'avatarCrest',
      this,
      hasDefault: true,
    );
    positionRank = _is.ColumnInt(
      'positionRank',
      this,
      hasDefault: true,
    );
    royalTitle = _is.ColumnString(
      'royalTitle',
      this,
      hasDefault: true,
    );
    xp = _is.ColumnInt(
      'xp',
      this,
      hasDefault: true,
    );
    goldContributed = _is.ColumnInt(
      'goldContributed',
      this,
      hasDefault: true,
    );
    studyMinutes = _is.ColumnInt(
      'studyMinutes',
      this,
      hasDefault: true,
    );
    missionsCompleted = _is.ColumnInt(
      'missionsCompleted',
      this,
      hasDefault: true,
    );
    dailyTargetMins = _is.ColumnInt(
      'dailyTargetMins',
      this,
      hasDefault: true,
    );
    todayStudyMins = _is.ColumnInt(
      'todayStudyMins',
      this,
      hasDefault: true,
    );
    dailyBreakBudgetMins = _is.ColumnInt(
      'dailyBreakBudgetMins',
      this,
      hasDefault: true,
    );
    todayBreakMins = _is.ColumnInt(
      'todayBreakMins',
      this,
      hasDefault: true,
    );
    hasBurnoutDebuff = _is.ColumnBool(
      'hasBurnoutDebuff',
      this,
      hasDefault: true,
    );
    isFocusingNow = _is.ColumnBool(
      'isFocusingNow',
      this,
      hasDefault: true,
    );
    currentFocusTask = _is.ColumnString(
      'currentFocusTask',
      this,
      hasDefault: true,
    );
    isDetached = _is.ColumnBool(
      'isDetached',
      this,
      hasDefault: true,
    );
    streakDays = _is.ColumnInt(
      'streakDays',
      this,
      hasDefault: true,
    );
    bioTag = _is.ColumnString(
      'bioTag',
      this,
      hasDefault: true,
    );
    auraElement = _is.ColumnString(
      'auraElement',
      this,
      hasDefault: true,
    );
    googleSub = _is.ColumnString(
      'googleSub',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    avatarUrl = _is.ColumnString(
      'avatarUrl',
      this,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
    lastTaskAt = _is.ColumnDateTime(
      'lastTaskAt',
      this,
      hasDefault: true,
    );
  }

  late final VillageMemberUpdateTable updateTable;

  late final _is.ColumnInt villageId;

  late final _is.ColumnString playerName;

  late final _is.ColumnString gender;

  late final _is.ColumnString avatarCrest;

  late final _is.ColumnInt positionRank;

  late final _is.ColumnString royalTitle;

  late final _is.ColumnInt xp;

  late final _is.ColumnInt goldContributed;

  late final _is.ColumnInt studyMinutes;

  late final _is.ColumnInt missionsCompleted;

  late final _is.ColumnInt dailyTargetMins;

  late final _is.ColumnInt todayStudyMins;

  late final _is.ColumnInt dailyBreakBudgetMins;

  late final _is.ColumnInt todayBreakMins;

  late final _is.ColumnBool hasBurnoutDebuff;

  late final _is.ColumnBool isFocusingNow;

  late final _is.ColumnString currentFocusTask;

  late final _is.ColumnBool isDetached;

  late final _is.ColumnInt streakDays;

  late final _is.ColumnString bioTag;

  late final _is.ColumnString auraElement;

  late final _is.ColumnString googleSub;

  late final _is.ColumnString email;

  late final _is.ColumnString avatarUrl;

  late final _is.ColumnDateTime joinedAt;

  late final _is.ColumnDateTime lastTaskAt;

  @override
  List<_is.Column> get columns => [
    id,
    villageId,
    playerName,
    gender,
    avatarCrest,
    positionRank,
    royalTitle,
    xp,
    goldContributed,
    studyMinutes,
    missionsCompleted,
    dailyTargetMins,
    todayStudyMins,
    dailyBreakBudgetMins,
    todayBreakMins,
    hasBurnoutDebuff,
    isFocusingNow,
    currentFocusTask,
    isDetached,
    streakDays,
    bioTag,
    auraElement,
    googleSub,
    email,
    avatarUrl,
    joinedAt,
    lastTaskAt,
  ];
}

class VillageMemberInclude extends _is.IncludeObject {
  VillageMemberInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VillageMember.t;
}

class VillageMemberIncludeList extends _is.IncludeList {
  VillageMemberIncludeList._({
    _is.WhereExpressionBuilder<VillageMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VillageMember.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VillageMember.t;
}

class VillageMemberRepository {
  const VillageMemberRepository._();

  /// Returns a list of [VillageMember]s matching the given query parameters.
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
  Future<List<VillageMember>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VillageMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VillageMemberTable>? orderBy,
    _is.OrderByListBuilder<VillageMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VillageMember>(
      where: where?.call(VillageMember.t),
      orderBy: orderBy?.call(VillageMember.t),
      orderByList: orderByList?.call(VillageMember.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VillageMember]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VillageMember.t`.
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
  _ida.Stream<List<VillageMember>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VillageMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VillageMemberTable>? orderBy,
    _is.OrderByListBuilder<VillageMemberTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VillageMember>(
      where: where?.call(VillageMember.t),
      orderBy: orderBy?.call(VillageMember.t),
      orderByList: orderByList?.call(VillageMember.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VillageMember] matching the given query parameters.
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
  Future<VillageMember?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VillageMemberTable>? where,
    int? offset,
    _is.OrderByBuilder<VillageMemberTable>? orderBy,
    _is.OrderByListBuilder<VillageMemberTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VillageMember>(
      where: where?.call(VillageMember.t),
      orderBy: orderBy?.call(VillageMember.t),
      orderByList: orderByList?.call(VillageMember.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VillageMember] by its [id] or null if no such row exists.
  Future<VillageMember?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VillageMember>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VillageMember]s in the list and returns the inserted rows.
  ///
  /// The returned [VillageMember]s will have their `id` fields set.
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
  Future<List<VillageMember>> insert(
    _is.DatabaseSession session,
    List<VillageMember> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VillageMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VillageMember] and returns the inserted row.
  ///
  /// The returned [VillageMember] will have its `id` field set.
  Future<VillageMember> insertRow(
    _is.DatabaseSession session,
    VillageMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VillageMember>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VillageMember]s in the list and returns the resulting rows.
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
  /// The returned [VillageMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VillageMember>> upsert(
    _is.DatabaseSession session,
    List<VillageMember> rows, {
    required _is.ColumnSelections<VillageMemberTable> conflictColumns,
    _is.ColumnSelections<VillageMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<VillageMemberTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VillageMember>(
      rows,
      conflictColumns: conflictColumns(VillageMember.t),
      updateColumns: updateColumns?.call(VillageMember.t),
      updateWhere: updateWhere?.call(VillageMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VillageMember] and returns the resulting row.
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
  /// The returned [VillageMember] will have its `id` field set.
  Future<VillageMember?> upsertRow(
    _is.DatabaseSession session,
    VillageMember row, {
    required _is.ColumnSelections<VillageMemberTable> conflictColumns,
    _is.ColumnSelections<VillageMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<VillageMemberTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VillageMember>(
      row,
      conflictColumns: conflictColumns(VillageMember.t),
      updateColumns: updateColumns?.call(VillageMember.t),
      updateWhere: updateWhere?.call(VillageMember.t),
      transaction: transaction,
    );
  }

  /// Updates all [VillageMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VillageMember>> update(
    _is.DatabaseSession session,
    List<VillageMember> rows, {
    _is.ColumnSelections<VillageMemberTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VillageMember>(
      rows,
      columns: columns?.call(VillageMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VillageMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VillageMember> updateRow(
    _is.DatabaseSession session,
    VillageMember row, {
    _is.ColumnSelections<VillageMemberTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VillageMember>(
      row,
      columns: columns?.call(VillageMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VillageMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VillageMember?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VillageMemberUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VillageMember>(
      id,
      columnValues: columnValues(VillageMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VillageMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VillageMember>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VillageMemberUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VillageMemberTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VillageMemberTable>? orderBy,
    _is.OrderByListBuilder<VillageMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VillageMember>(
      columnValues: columnValues(VillageMember.t.updateTable),
      where: where(VillageMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VillageMember.t),
      orderByList: orderByList?.call(VillageMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VillageMember]s in the list and returns the deleted rows.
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
  Future<List<VillageMember>> delete(
    _is.DatabaseSession session,
    List<VillageMember> rows, {
    _is.OrderByBuilder<VillageMemberTable>? orderBy,
    _is.OrderByListBuilder<VillageMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VillageMember>(
      rows,
      orderBy: orderBy?.call(VillageMember.t),
      orderByList: orderByList?.call(VillageMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VillageMember].
  Future<VillageMember> deleteRow(
    _is.DatabaseSession session,
    VillageMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VillageMember>(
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
  Future<List<VillageMember>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VillageMemberTable> where,
    _is.OrderByBuilder<VillageMemberTable>? orderBy,
    _is.OrderByListBuilder<VillageMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VillageMember>(
      where: where(VillageMember.t),
      orderBy: orderBy?.call(VillageMember.t),
      orderByList: orderByList?.call(VillageMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VillageMemberTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VillageMember>(
      where: where?.call(VillageMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VillageMember] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VillageMemberTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VillageMember>(
      where: where(VillageMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
