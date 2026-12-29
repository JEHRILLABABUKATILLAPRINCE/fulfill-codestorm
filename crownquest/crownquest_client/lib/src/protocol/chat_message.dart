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

abstract class ChatMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChatMessage._({
    this.id,
    required this.villageId,
    required this.memberId,
    required this.senderName,
    String? senderPost,
    required this.text,
    String? mediaType,
    this.mediaData,
    DateTime? createdAt,
  }) : senderPost = senderPost ?? 'Villager',
       mediaType = mediaType ?? 'none',
       createdAt = createdAt ?? DateTime.now();

  factory ChatMessage({
    int? id,
    required int villageId,
    required int memberId,
    required String senderName,
    String? senderPost,
    required String text,
    String? mediaType,
    String? mediaData,
    DateTime? createdAt,
  }) = _ChatMessageImpl;

  factory ChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChatMessage(
      id: jsonSerialization['id'] as int?,
      villageId: jsonSerialization['villageId'] as int,
      memberId: jsonSerialization['memberId'] as int,
      senderName: jsonSerialization['senderName'] as String,
      senderPost: jsonSerialization['senderPost'] as String?,
      text: jsonSerialization['text'] as String,
      mediaType: jsonSerialization['mediaType'] as String?,
      mediaData: jsonSerialization['mediaData'] as String?,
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

  int memberId;

  String senderName;

  String senderPost;

  String text;

  String mediaType;

  String? mediaData;

  DateTime createdAt;

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChatMessage copyWith({
    int? id,
    int? villageId,
    int? memberId,
    String? senderName,
    String? senderPost,
    String? text,
    String? mediaType,
    String? mediaData,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChatMessage',
      if (id != null) 'id': id,
      'villageId': villageId,
      'memberId': memberId,
      'senderName': senderName,
      'senderPost': senderPost,
      'text': text,
      'mediaType': mediaType,
      if (mediaData != null) 'mediaData': mediaData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChatMessage',
      if (id != null) 'id': id,
      'villageId': villageId,
      'memberId': memberId,
      'senderName': senderName,
      'senderPost': senderPost,
      'text': text,
      'mediaType': mediaType,
      if (mediaData != null) 'mediaData': mediaData,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChatMessageImpl extends ChatMessage {
  _ChatMessageImpl({
    int? id,
    required int villageId,
    required int memberId,
    required String senderName,
    String? senderPost,
    required String text,
    String? mediaType,
    String? mediaData,
    DateTime? createdAt,
  }) : super._(
         id: id,
         villageId: villageId,
         memberId: memberId,
         senderName: senderName,
         senderPost: senderPost,
         text: text,
         mediaType: mediaType,
         mediaData: mediaData,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChatMessage copyWith({
    Object? id = _Undefined,
    int? villageId,
    int? memberId,
    String? senderName,
    String? senderPost,
    String? text,
    String? mediaType,
    Object? mediaData = _Undefined,
    DateTime? createdAt,
  }) {
    return ChatMessage(
      id: id is int? ? id : this.id,
      villageId: villageId ?? this.villageId,
      memberId: memberId ?? this.memberId,
      senderName: senderName ?? this.senderName,
      senderPost: senderPost ?? this.senderPost,
      text: text ?? this.text,
      mediaType: mediaType ?? this.mediaType,
      mediaData: mediaData is String? ? mediaData : this.mediaData,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
