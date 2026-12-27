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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class QuestMission
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCommonQuest']),
      isCompleted: jsonSerialization['isCompleted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCompleted']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [QuestMission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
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
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
