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
import 'package:crownquest_client/src/protocol/protocol.dart' as _i10o7upn;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'activity_event.dart' as _iwse5pgb;
import 'chat_message.dart' as _ivuncx2e;
import 'quest_mission.dart' as _is484629;
import 'village.dart' as _i4h1xuhc;
import 'village_member.dart' as _irglb486;

abstract class VillageSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VillageSnapshot._({
    required this.village,
    required this.members,
    required this.missions,
    required this.events,
    required this.chats,
    required this.serverTime,
  });

  factory VillageSnapshot({
    required _i4h1xuhc.Village village,
    required List<_irglb486.VillageMember> members,
    required List<_is484629.QuestMission> missions,
    required List<_iwse5pgb.ActivityEvent> events,
    required List<_ivuncx2e.ChatMessage> chats,
    required DateTime serverTime,
  }) = _VillageSnapshotImpl;

  factory VillageSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return VillageSnapshot(
      village: _i10o7upn.Protocol().deserialize<_i4h1xuhc.Village>(
        jsonSerialization['village'],
      ),
      members: _i10o7upn.Protocol().deserialize<List<_irglb486.VillageMember>>(
        jsonSerialization['members'],
      ),
      missions: _i10o7upn.Protocol().deserialize<List<_is484629.QuestMission>>(
        jsonSerialization['missions'],
      ),
      events: _i10o7upn.Protocol().deserialize<List<_iwse5pgb.ActivityEvent>>(
        jsonSerialization['events'],
      ),
      chats: _i10o7upn.Protocol().deserialize<List<_ivuncx2e.ChatMessage>>(
        jsonSerialization['chats'],
      ),
      serverTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverTime'],
      ),
    );
  }

  _i4h1xuhc.Village village;

  List<_irglb486.VillageMember> members;

  List<_is484629.QuestMission> missions;

  List<_iwse5pgb.ActivityEvent> events;

  List<_ivuncx2e.ChatMessage> chats;

  DateTime serverTime;

  /// Returns a shallow copy of this [VillageSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VillageSnapshot copyWith({
    _i4h1xuhc.Village? village,
    List<_irglb486.VillageMember>? members,
    List<_is484629.QuestMission>? missions,
    List<_iwse5pgb.ActivityEvent>? events,
    List<_ivuncx2e.ChatMessage>? chats,
    DateTime? serverTime,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VillageSnapshot',
      'village': village.toJson(),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
      'missions': missions.toJson(valueToJson: (v) => v.toJson()),
      'events': events.toJson(valueToJson: (v) => v.toJson()),
      'chats': chats.toJson(valueToJson: (v) => v.toJson()),
      'serverTime': serverTime.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VillageSnapshot',
      'village': village.toJsonForProtocol(),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'missions': missions.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'events': events.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'chats': chats.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'serverTime': serverTime.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _VillageSnapshotImpl extends VillageSnapshot {
  _VillageSnapshotImpl({
    required _i4h1xuhc.Village village,
    required List<_irglb486.VillageMember> members,
    required List<_is484629.QuestMission> missions,
    required List<_iwse5pgb.ActivityEvent> events,
    required List<_ivuncx2e.ChatMessage> chats,
    required DateTime serverTime,
  }) : super._(
         village: village,
         members: members,
         missions: missions,
         events: events,
         chats: chats,
         serverTime: serverTime,
       );

  /// Returns a shallow copy of this [VillageSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VillageSnapshot copyWith({
    _i4h1xuhc.Village? village,
    List<_irglb486.VillageMember>? members,
    List<_is484629.QuestMission>? missions,
    List<_iwse5pgb.ActivityEvent>? events,
    List<_ivuncx2e.ChatMessage>? chats,
    DateTime? serverTime,
  }) {
    return VillageSnapshot(
      village: village ?? this.village.copyWith(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
      missions: missions ?? this.missions.map((e0) => e0.copyWith()).toList(),
      events: events ?? this.events.map((e0) => e0.copyWith()).toList(),
      chats: chats ?? this.chats.map((e0) => e0.copyWith()).toList(),
      serverTime: serverTime ?? this.serverTime,
    );
  }
}
