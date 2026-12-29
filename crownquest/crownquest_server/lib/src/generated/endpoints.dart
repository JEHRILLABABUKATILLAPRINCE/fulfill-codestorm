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
import 'package:crownquest_server/src/generated/future_calls.dart' as _i8ctxjjl;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/village_endpoint.dart' as _i7km3t90;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
export 'future_calls.dart' show ServerpodFutureCallsGetter;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'village': _i7km3t90.VillageEndpoint()
        ..initialize(
          server,
          'village',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['village'] = _is.EndpointConnector(
      name: 'village',
      endpoint: endpoints['village']!,
      methodConnectors: {
        'createVillage': _is.MethodConnector(
          name: 'createVillage',
          params: {
            'villageName': _is.ParameterDescription(
              name: 'villageName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mode': _is.ParameterDescription(
              name: 'mode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'playerName': _is.ParameterDescription(
              name: 'playerName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'gender': _is.ParameterDescription(
              name: 'gender',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'avatarCrest': _is.ParameterDescription(
              name: 'avatarCrest',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'dailyTargetMins': _is.ParameterDescription(
              name: 'dailyTargetMins',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'dailyBreakBudgetMins': _is.ParameterDescription(
              name: 'dailyBreakBudgetMins',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .createVillage(
                    session,
                    villageName: params['villageName'],
                    mode: params['mode'],
                    playerName: params['playerName'],
                    gender: params['gender'],
                    avatarCrest: params['avatarCrest'],
                    dailyTargetMins: params['dailyTargetMins'],
                    dailyBreakBudgetMins: params['dailyBreakBudgetMins'],
                  ),
        ),
        'createPopulatedDemo': _is.MethodConnector(
          name: 'createPopulatedDemo',
          params: {
            'playerName': _is.ParameterDescription(
              name: 'playerName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'gender': _is.ParameterDescription(
              name: 'gender',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .createPopulatedDemo(
                    session,
                    playerName: params['playerName'],
                    gender: params['gender'],
                  ),
        ),
        'joinVillage': _is.MethodConnector(
          name: 'joinVillage',
          params: {
            'inviteCode': _is.ParameterDescription(
              name: 'inviteCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'playerName': _is.ParameterDescription(
              name: 'playerName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'gender': _is.ParameterDescription(
              name: 'gender',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'avatarCrest': _is.ParameterDescription(
              name: 'avatarCrest',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .joinVillage(
                    session,
                    inviteCode: params['inviteCode'],
                    playerName: params['playerName'],
                    gender: params['gender'],
                    avatarCrest: params['avatarCrest'],
                  ),
        ),
        'getVillageSnapshot': _is.MethodConnector(
          name: 'getVillageSnapshot',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .getVillageSnapshot(
                    session,
                    params['villageId'],
                  ),
        ),
        'createMission': _is.MethodConnector(
          name: 'createMission',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subjectTag': _is.ParameterDescription(
              name: 'subjectTag',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'targetMinutes': _is.ParameterDescription(
              name: 'targetMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isCommonQuest': _is.ParameterDescription(
              name: 'isCommonQuest',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .createMission(
                    session,
                    villageId: params['villageId'],
                    memberId: params['memberId'],
                    title: params['title'],
                    subjectTag: params['subjectTag'],
                    targetMinutes: params['targetMinutes'],
                    isCommonQuest: params['isCommonQuest'],
                  ),
        ),
        'completeStudyWork': _is.MethodConnector(
          name: 'completeStudyWork',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'missionId': _is.ParameterDescription(
              name: 'missionId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'minutesStudied': _is.ParameterDescription(
              name: 'minutesStudied',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'customSummary': _is.ParameterDescription(
              name: 'customSummary',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .completeStudyWork(
                    session,
                    villageId: params['villageId'],
                    memberId: params['memberId'],
                    missionId: params['missionId'],
                    minutesStudied: params['minutesStudied'],
                    customSummary: params['customSummary'],
                  ),
        ),
        'logRestBreak': _is.MethodConnector(
          name: 'logRestBreak',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'breakMinutes': _is.ParameterDescription(
              name: 'breakMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .logRestBreak(
                    session,
                    villageId: params['villageId'],
                    memberId: params['memberId'],
                    breakMinutes: params['breakMinutes'],
                  ),
        ),
        'upgradeStructure': _is.MethodConnector(
          name: 'upgradeStructure',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'structureKey': _is.ParameterDescription(
              name: 'structureKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .upgradeStructure(
                    session,
                    villageId: params['villageId'],
                    memberId: params['memberId'],
                    structureKey: params['structureKey'],
                  ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'playerName': _is.ParameterDescription(
              name: 'playerName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'gender': _is.ParameterDescription(
              name: 'gender',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'bioTag': _is.ParameterDescription(
              name: 'bioTag',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'villageName': _is.ParameterDescription(
              name: 'villageName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'auraElement': _is.ParameterDescription(
              name: 'auraElement',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .updateProfile(
                    session,
                    villageId: params['villageId'],
                    memberId: params['memberId'],
                    playerName: params['playerName'],
                    gender: params['gender'],
                    bioTag: params['bioTag'],
                    villageName: params['villageName'],
                    auraElement: params['auraElement'],
                  ),
        ),
        'kickMember': _is.MethodConnector(
          name: 'kickMember',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'actorMemberId': _is.ParameterDescription(
              name: 'actorMemberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetMemberId': _is.ParameterDescription(
              name: 'targetMemberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .kickMember(
                    session,
                    villageId: params['villageId'],
                    actorMemberId: params['actorMemberId'],
                    targetMemberId: params['targetMemberId'],
                  ),
        ),
        'sendChatMessage': _is.MethodConnector(
          name: 'sendChatMessage',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'memberId': _is.ParameterDescription(
              name: 'memberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'text': _is.ParameterDescription(
              name: 'text',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mediaType': _is.ParameterDescription(
              name: 'mediaType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mediaData': _is.ParameterDescription(
              name: 'mediaData',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .sendChatMessage(
                    session,
                    villageId: params['villageId'],
                    memberId: params['memberId'],
                    text: params['text'],
                    mediaType: params['mediaType'],
                    mediaData: params['mediaData'],
                  ),
        ),
        'setChatEnabled': _is.MethodConnector(
          name: 'setChatEnabled',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'actorMemberId': _is.ParameterDescription(
              name: 'actorMemberId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'enabled': _is.ParameterDescription(
              name: 'enabled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .setChatEnabled(
                    session,
                    villageId: params['villageId'],
                    actorMemberId: params['actorMemberId'],
                    enabled: params['enabled'],
                  ),
        ),
        'watchVillage': _is.MethodStreamConnector(
          name: 'watchVillage',
          params: {
            'villageId': _is.ParameterDescription(
              name: 'villageId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['village'] as _i7km3t90.VillageEndpoint)
                  .watchVillage(
                    session,
                    params['villageId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }

  @override
  _is.FutureCallDispatch? get futureCalls {
    return _i8ctxjjl.FutureCalls();
  }
}
