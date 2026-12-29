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

abstract class Village
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['chatEnabled']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastActivityAt: jsonSerialization['lastActivityAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastActivityAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Village]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
