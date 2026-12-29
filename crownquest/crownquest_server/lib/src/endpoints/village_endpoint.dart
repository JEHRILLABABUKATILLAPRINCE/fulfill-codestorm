import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/game_engine_service.dart';

/// Type-safe Serverpod RPC & Real-Time WebSocket Streaming Endpoint for CrownQuest.
class VillageEndpoint extends Endpoint {
  Future<VillageSnapshot> createVillage(
    Session session, {
    required String villageName,
    required String mode,
    required String playerName,
    required String gender,
    String avatarCrest = 'lion',
    int dailyTargetMins = 90,
    int dailyBreakBudgetMins = 60,
  }) async {
    final res = await GameEngineService.createVillage(
      session,
      villageName: villageName,
      mode: mode,
      playerName: playerName,
      gender: gender,
      avatarCrest: avatarCrest,
      dailyTargetMins: dailyTargetMins,
      dailyBreakBudgetMins: dailyBreakBudgetMins,
    );
    return res.snapshot;
  }

  Future<VillageSnapshot> createPopulatedDemo(
    Session session, {
    required String playerName,
    required String gender,
  }) async {
    final res = await GameEngineService.createPopulatedRoyalDemo(
      session,
      playerName: playerName,
      gender: gender,
    );
    return res.snapshot;
  }

  Future<VillageSnapshot> joinVillage(
    Session session, {
    required String inviteCode,
    required String playerName,
    required String gender,
    String avatarCrest = 'falcon',
  }) async {
    final res = await GameEngineService.joinVillage(
      session,
      inviteCode: inviteCode,
      playerName: playerName,
      gender: gender,
      avatarCrest: avatarCrest,
    );
    return res.snapshot;
  }

  Future<VillageSnapshot> getVillageSnapshot(Session session, int villageId) {
    return GameEngineService.getSnapshot(session, villageId);
  }

  Future<VillageSnapshot> createMission(
    Session session, {
    required int villageId,
    required int memberId,
    required String title,
    String subjectTag = 'Study',
    int targetMinutes = 30,
    bool isCommonQuest = false,
  }) {
    return GameEngineService.createMission(
      session,
      villageId: villageId,
      memberId: memberId,
      title: title,
      subjectTag: subjectTag,
      targetMinutes: targetMinutes,
      isCommonQuest: isCommonQuest,
    );
  }

  Future<VillageSnapshot> completeStudyWork(
    Session session, {
    required int villageId,
    required int memberId,
    int? missionId,
    int minutesStudied = 25,
    String customSummary = '',
  }) {
    return GameEngineService.completeStudyWork(
      session,
      villageId: villageId,
      memberId: memberId,
      missionId: missionId,
      minutesStudied: minutesStudied,
      customSummary: customSummary,
    );
  }

  Future<VillageSnapshot> logRestBreak(
    Session session, {
    required int villageId,
    required int memberId,
    required int breakMinutes,
  }) {
    return GameEngineService.logRestBreak(
      session,
      villageId: villageId,
      memberId: memberId,
      breakMinutes: breakMinutes,
    );
  }

  Future<VillageSnapshot> upgradeStructure(
    Session session, {
    required int villageId,
    required int memberId,
    required String structureKey,
  }) {
    return GameEngineService.upgradeStructure(
      session,
      villageId: villageId,
      memberId: memberId,
      structureKey: structureKey,
    );
  }

  Future<VillageSnapshot> updateProfile(
    Session session, {
    required int villageId,
    required int memberId,
    required String playerName,
    String? gender,
    String? bioTag,
    String? villageName,
    String? auraElement,
  }) {
    return GameEngineService.updateProfile(
      session,
      villageId: villageId,
      memberId: memberId,
      playerName: playerName,
      gender: gender,
      bioTag: bioTag,
      villageName: villageName,
      auraElement: auraElement,
    );
  }

  Future<VillageSnapshot> kickMember(
    Session session, {
    required int villageId,
    required int actorMemberId,
    required int targetMemberId,
  }) {
    return GameEngineService.kickMember(
      session,
      villageId: villageId,
      actorMemberId: actorMemberId,
      targetMemberId: targetMemberId,
    );
  }

  Future<VillageSnapshot> sendChatMessage(
    Session session, {
    required int villageId,
    required int memberId,
    required String text,
    String mediaType = 'none',
    String? mediaData,
  }) {
    return GameEngineService.sendChatMessage(
      session,
      villageId: villageId,
      memberId: memberId,
      text: text,
      mediaType: mediaType,
      mediaData: mediaData,
    );
  }

  Future<VillageSnapshot> setChatEnabled(
    Session session, {
    required int villageId,
    required int actorMemberId,
    required bool enabled,
  }) {
    return GameEngineService.setChatEnabled(
      session,
      villageId: villageId,
      actorMemberId: actorMemberId,
      enabled: enabled,
    );
  }

  /// Live WebSocket stream broadcasting instant Royal Darbar coronations, Boss HP drops,
  /// and squad focus updates to all connected clients in the Village.
  Stream<VillageSnapshot> watchVillage(Session session, int villageId) async* {
    final stream = session.messages.createStream<VillageSnapshot>(
      GameEngineService.channelForVillage(villageId),
    );
    yield await GameEngineService.getSnapshot(session, villageId);
    await for (final update in stream) {
      yield update;
    }
  }
}
