import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../../services/game_engine_service.dart';

/// Serverpod Relic Web API module serving JSON + Live SSE stream for the Tactical RPG Web Client.
class GameApiModule extends Route {
  static const _idParam = IntPathParam(#id);

  @override
  Future<Result> handleCall(Session session, Request request) async {
    return Response.notFound();
  }

  @override
  void injectIn(RelicRouter router) {
    router
      ..get('/health', _health)
      ..get('/village/:id', _getVillage)
      ..get('/events/:id', _streamEvents)
      ..post('/create', _createVillage)
      ..post('/demo', _createDemo)
      ..post('/join', _joinVillage)
      ..post('/mission', _createMission)
      ..post('/complete', _completeWork)
      ..post('/focus', _setFocus)
      ..post('/break', _logBreak)
      ..post('/plan', _updatePlan)
      ..post('/profile', _updateProfile)
      ..post('/kick', _kickMember)
      ..post('/chat', _sendChat)
      ..post('/chat-toggle', _toggleChat)
      ..post('/upgrade', _upgradeStructure)
      ..post('/simulate', _simulateTimeSkip);
  }

  Response _jsonOk(Map<String, dynamic> payload) {
    return Response.ok(
      body: Body.fromString(
        jsonEncode(payload),
        mimeType: MimeType.json,
      ),
    );
  }

  Response _jsonError(Object error, [int status = 400]) {
    final msg = error is GameException
        ? error.message
        : error.toString().replaceFirst('Exception: ', '');
    return Response(
      status,
      body: Body.fromString(
        jsonEncode({'ok': false, 'error': msg}),
        mimeType: MimeType.json,
      ),
    );
  }

  Future<Map<String, dynamic>> _readJson(Request request) async {
    final raw = await request.readAsString();
    if (raw.trim().isEmpty) return <String, dynamic>{};
    final decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) return decoded;
    return <String, dynamic>{};
  }

  Map<String, dynamic> _serializeSnapshot(
    VillageSnapshot snap, {
    int? memberId,
  }) {
    return {
      'ok': true,
      'memberId': ?memberId,
      'snapshot': snap.toJson(),
    };
  }

  Future<Result> _health(Request request) async {
    return _jsonOk({
      'ok': true,
      'engine': 'CrownQuest Serverpod 4.2 Engine',
      'time': DateTime.now().toUtc().toIso8601String(),
    });
  }

  Future<Result> _getVillage(Request request) async {
    try {
      final session = await request.session;
      final villageId = request.pathParameters.get(_idParam);
      final snap = await GameEngineService.getSnapshot(session, villageId);
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e, 404);
    }
  }

  /// Real-time Server-Sent Events (SSE) bridge connected to Serverpod's internal message bus!
  Future<Result> _streamEvents(Request request) async {
    final session = await request.session;
    final villageId = request.pathParameters.get(_idParam);
    final busStream = session.messages.createStream<VillageSnapshot>(
      GameEngineService.channelForVillage(villageId),
    );

    Stream<Uint8List> sseByteStream() async* {
      yield Uint8List.fromList(utf8.encode(': connected to Serverpod stream\n\n'));
      await for (final snap in busStream) {
        final line = 'data: ${jsonEncode(snap.toJson())}\n\n';
        yield Uint8List.fromList(utf8.encode(line));
      }
    }

    return Response.ok(
      headers: Headers.build((h) {
        h['Cache-Control'] = ['no-cache'];
        h['X-Accel-Buffering'] = ['no'];
      }),
      body: Body.fromDataStream(
        sseByteStream(),
        mimeType: MimeType.parse('text/event-stream'),
      ),
    );
  }

  Future<Result> _createVillage(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final res = await GameEngineService.createVillage(
        session,
        villageName: (body['villageName'] ?? '').toString(),
        mode: (body['mode'] ?? 'squad').toString(),
        playerName: (body['playerName'] ?? '').toString(),
        gender: (body['gender'] ?? 'male').toString(),
        avatarCrest: (body['avatarCrest'] ?? 'lion').toString(),
        dailyTargetMins: _toInt(body['dailyTargetMins'], 90),
        dailyBreakBudgetMins: _toInt(body['dailyBreakBudgetMins'], 60),
        commonQuestTitle: body['commonQuestTitle']?.toString(),
        commonQuestTargetMins: _toInt(body['commonQuestTargetMins'], 300),
      );
      return _jsonOk(_serializeSnapshot(res.snapshot, memberId: res.memberId));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _createDemo(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final res = await GameEngineService.createPopulatedRoyalDemo(
        session,
        playerName: (body['playerName'] ?? 'Prince').toString(),
        gender: (body['gender'] ?? 'male').toString(),
        avatarCrest: (body['avatarCrest'] ?? 'lion').toString(),
      );
      return _jsonOk(_serializeSnapshot(res.snapshot, memberId: res.memberId));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _joinVillage(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final res = await GameEngineService.joinVillage(
        session,
        inviteCode: (body['inviteCode'] ?? '').toString(),
        playerName: (body['playerName'] ?? '').toString(),
        gender: (body['gender'] ?? 'male').toString(),
        avatarCrest: (body['avatarCrest'] ?? 'falcon').toString(),
        dailyTargetMins: _toInt(body['dailyTargetMins'], 90),
        dailyBreakBudgetMins: _toInt(body['dailyBreakBudgetMins'], 60),
      );
      return _jsonOk(_serializeSnapshot(res.snapshot, memberId: res.memberId));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _createMission(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.createMission(
        session,
        villageId: _toInt(body['villageId'], 0),
        memberId: _toInt(body['memberId'], 0),
        title: (body['title'] ?? '').toString(),
        subjectTag: (body['subjectTag'] ?? 'Study').toString(),
        targetMinutes: _toInt(body['targetMinutes'], 30),
        isCommonQuest: body['isCommonQuest'] == true,
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _completeWork(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final rawMissionId = body['missionId'];
      final snap = await GameEngineService.completeStudyWork(
        session,
        villageId: _toInt(body['villageId'], 0),
        memberId: _toInt(body['memberId'], 0),
        missionId: rawMissionId == null ? null : _toInt(rawMissionId, 0),
        minutesStudied: _toInt(body['minutesStudied'], 25),
        customSummary: (body['customSummary'] ?? '').toString(),
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _setFocus(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.setFocusPresence(
        session,
        villageId: _toInt(body['villageId'], 0),
        memberId: _toInt(body['memberId'], 0),
        isFocusing: body['isFocusing'] == true,
        taskLabel: (body['taskLabel'] ?? '').toString(),
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _logBreak(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.logRestBreak(
        session,
        villageId: _toInt(body['villageId'], 0),
        memberId: _toInt(body['memberId'], 0),
        breakMinutes: _toInt(body['breakMinutes'], 15),
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _updatePlan(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.updateDailyPlan(
        session,
        villageId: _toInt(body['villageId'], 0),
        memberId: _toInt(body['memberId'], 0),
        dailyTargetMins: _toInt(body['dailyTargetMins'], 90),
        dailyBreakBudgetMins: _toInt(body['dailyBreakBudgetMins'], 60),
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _upgradeStructure(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.upgradeStructure(
        session,
        villageId: _toInt(body['villageId'], 0),
        memberId: _toInt(body['memberId'], 0),
        structureKey: (body['structureKey'] ?? '').toString(),
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _updateProfile(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.updateProfile(
        session,
        villageId: _toInt(body['villageId'], 0),
        memberId: _toInt(body['memberId'], 0),
        playerName: (body['playerName'] ?? '').toString(),
        gender: body['gender']?.toString(),
        bioTag: body['bioTag']?.toString(),
        villageName: body['villageName']?.toString(),
        auraElement: body['auraElement']?.toString(),
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _kickMember(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.kickMember(
        session,
        villageId: _toInt(body['villageId'], 0),
        actorMemberId: _toInt(body['actorMemberId'] ?? body['memberId'], 0),
        targetMemberId: _toInt(body['targetMemberId'], 0),
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _sendChat(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.sendChatMessage(
        session,
        villageId: _toInt(body['villageId'], 0),
        memberId: _toInt(body['memberId'], 0),
        text: (body['text'] ?? '').toString(),
        mediaType: (body['mediaType'] ?? 'none').toString(),
        mediaData: body['mediaData']?.toString(),
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _toggleChat(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.setChatEnabled(
        session,
        villageId: _toInt(body['villageId'], 0),
        actorMemberId: _toInt(body['actorMemberId'] ?? body['memberId'], 0),
        enabled: body['enabled'] == true,
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  Future<Result> _simulateTimeSkip(Request request) async {
    try {
      final session = await request.session;
      final body = await _readJson(request);
      final snap = await GameEngineService.simulateTimeSkip(
        session,
        villageId: _toInt(body['villageId'], 0),
        memberId: _toInt(body['memberId'], 0),
        scenario: (body['scenario'] ?? 'idle_1_day').toString(),
      );
      return _jsonOk(_serializeSnapshot(snap));
    } catch (e) {
      return _jsonError(e);
    }
  }

  int _toInt(dynamic value, int fallback) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? fallback;
    return fallback;
  }
}
