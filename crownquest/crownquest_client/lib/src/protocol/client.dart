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
import 'package:crownquest_client/src/protocol/greetings/greeting.dart'
    as _i2ukzn4w;
import 'package:crownquest_client/src/protocol/village_snapshot.dart'
    as _i4xl8kd8;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Type-safe Serverpod RPC & Real-Time WebSocket Streaming Endpoint for CrownQuest.
/// {@category Endpoint}
class EndpointVillage extends _isc.EndpointRef {
  EndpointVillage(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'village';

  _ida.Future<_i4xl8kd8.VillageSnapshot> createVillage({
    required String villageName,
    required String mode,
    required String playerName,
    required String gender,
    required String avatarCrest,
    required int dailyTargetMins,
    required int dailyBreakBudgetMins,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'createVillage',
    {
      'villageName': villageName,
      'mode': mode,
      'playerName': playerName,
      'gender': gender,
      'avatarCrest': avatarCrest,
      'dailyTargetMins': dailyTargetMins,
      'dailyBreakBudgetMins': dailyBreakBudgetMins,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> createPopulatedDemo({
    required String playerName,
    required String gender,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'createPopulatedDemo',
    {
      'playerName': playerName,
      'gender': gender,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> joinVillage({
    required String inviteCode,
    required String playerName,
    required String gender,
    required String avatarCrest,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'joinVillage',
    {
      'inviteCode': inviteCode,
      'playerName': playerName,
      'gender': gender,
      'avatarCrest': avatarCrest,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> getVillageSnapshot(int villageId) =>
      caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
        'village',
        'getVillageSnapshot',
        {'villageId': villageId},
      );

  _ida.Future<_i4xl8kd8.VillageSnapshot> createMission({
    required int villageId,
    required int memberId,
    required String title,
    required String subjectTag,
    required int targetMinutes,
    required bool isCommonQuest,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'createMission',
    {
      'villageId': villageId,
      'memberId': memberId,
      'title': title,
      'subjectTag': subjectTag,
      'targetMinutes': targetMinutes,
      'isCommonQuest': isCommonQuest,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> completeStudyWork({
    required int villageId,
    required int memberId,
    int? missionId,
    required int minutesStudied,
    required String customSummary,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'completeStudyWork',
    {
      'villageId': villageId,
      'memberId': memberId,
      'missionId': missionId,
      'minutesStudied': minutesStudied,
      'customSummary': customSummary,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> logRestBreak({
    required int villageId,
    required int memberId,
    required int breakMinutes,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'logRestBreak',
    {
      'villageId': villageId,
      'memberId': memberId,
      'breakMinutes': breakMinutes,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> upgradeStructure({
    required int villageId,
    required int memberId,
    required String structureKey,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'upgradeStructure',
    {
      'villageId': villageId,
      'memberId': memberId,
      'structureKey': structureKey,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> updateProfile({
    required int villageId,
    required int memberId,
    required String playerName,
    String? gender,
    String? bioTag,
    String? villageName,
    String? auraElement,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'updateProfile',
    {
      'villageId': villageId,
      'memberId': memberId,
      'playerName': playerName,
      'gender': gender,
      'bioTag': bioTag,
      'villageName': villageName,
      'auraElement': auraElement,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> kickMember({
    required int villageId,
    required int actorMemberId,
    required int targetMemberId,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'kickMember',
    {
      'villageId': villageId,
      'actorMemberId': actorMemberId,
      'targetMemberId': targetMemberId,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> sendChatMessage({
    required int villageId,
    required int memberId,
    required String text,
    required String mediaType,
    String? mediaData,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'sendChatMessage',
    {
      'villageId': villageId,
      'memberId': memberId,
      'text': text,
      'mediaType': mediaType,
      'mediaData': mediaData,
    },
  );

  _ida.Future<_i4xl8kd8.VillageSnapshot> setChatEnabled({
    required int villageId,
    required int actorMemberId,
    required bool enabled,
  }) => caller.callServerEndpoint<_i4xl8kd8.VillageSnapshot>(
    'village',
    'setChatEnabled',
    {
      'villageId': villageId,
      'actorMemberId': actorMemberId,
      'enabled': enabled,
    },
  );

  /// Live WebSocket stream broadcasting instant Royal Darbar coronations, Boss HP drops,
  /// and squad focus updates to all connected clients in the Village.
  _ida.Stream<_i4xl8kd8.VillageSnapshot> watchVillage(int villageId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i4xl8kd8.VillageSnapshot>,
        _i4xl8kd8.VillageSnapshot
      >(
        'village',
        'watchVillage',
        {'villageId': villageId},
        {},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i2ukzn4w.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i2ukzn4w.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointVillage village = EndpointVillage(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'village': village,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
