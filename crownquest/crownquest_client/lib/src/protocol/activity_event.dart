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

abstract class ActivityEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ActivityEvent._({
    this.id,
    required this.villageId,
    required this.eventType,
    required this.actorName,
    required this.headline,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ActivityEvent({
    int? id,
    required int villageId,
    required String eventType,
    required String actorName,
    required String headline,
    DateTime? createdAt,
  }) = _ActivityEventImpl;

  factory ActivityEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ActivityEvent(
      id: jsonSerialization['id'] as int?,
      villageId: jsonSerialization['villageId'] as int,
      eventType: jsonSerialization['eventType'] as String,
      actorName: jsonSerialization['actorName'] as String,
      headline: jsonSerialization['headline'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int villageId;

  String eventType;

  String actorName;

  String headline;

  DateTime createdAt;

  /// Returns a shallow copy of this [ActivityEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ActivityEvent copyWith({
    int? id,
    int? villageId,
    String? eventType,
    String? actorName,
    String? headline,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ActivityEvent',
      if (id != null) 'id': id,
      'villageId': villageId,
      'eventType': eventType,
      'actorName': actorName,
      'headline': headline,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ActivityEvent',
      if (id != null) 'id': id,
      'villageId': villageId,
      'eventType': eventType,
      'actorName': actorName,
      'headline': headline,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ActivityEventImpl extends ActivityEvent {
  _ActivityEventImpl({
    int? id,
    required int villageId,
    required String eventType,
    required String actorName,
    required String headline,
    DateTime? createdAt,
  }) : super._(
         id: id,
         villageId: villageId,
         eventType: eventType,
         actorName: actorName,
         headline: headline,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ActivityEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ActivityEvent copyWith({
    Object? id = _Undefined,
    int? villageId,
    String? eventType,
    String? actorName,
    String? headline,
    DateTime? createdAt,
  }) {
    return ActivityEvent(
      id: id is int? ? id : this.id,
      villageId: villageId ?? this.villageId,
      eventType: eventType ?? this.eventType,
      actorName: actorName ?? this.actorName,
      headline: headline ?? this.headline,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
