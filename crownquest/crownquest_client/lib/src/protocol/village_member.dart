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

abstract class VillageMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['hasBurnoutDebuff'],
            ),
      isFocusingNow: jsonSerialization['isFocusingNow'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isFocusingNow']),
      currentFocusTask: jsonSerialization['currentFocusTask'] as String?,
      isDetached: jsonSerialization['isDetached'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDetached']),
      streakDays: jsonSerialization['streakDays'] as int?,
      bioTag: jsonSerialization['bioTag'] as String?,
      auraElement: jsonSerialization['auraElement'] as String?,
      googleSub: jsonSerialization['googleSub'] as String?,
      email: jsonSerialization['email'] as String?,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      lastTaskAt: jsonSerialization['lastTaskAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastTaskAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [VillageMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
