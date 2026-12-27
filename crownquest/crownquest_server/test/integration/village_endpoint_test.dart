import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given CrownQuest VillageEndpoint', (sessionBuilder, endpoints) {
    test(
      '10-Warrior Royal Darbar assigns 1 King, 1 Queen, 1 Minister, 2 Sipahi, and 5 Villagers and promotes on work completion',
      () async {
        final demoSnap = await endpoints.village.createPopulatedDemo(
          sessionBuilder,
          playerName: 'Prince',
          gender: 'male',
        );

        expect(demoSnap.village.maxMembers, 10);
        expect(demoSnap.members.length, 10);

        final titles = <String, int>{};
        for (final m in demoSnap.members) {
          titles[m.royalTitle] = (titles[m.royalTitle] ?? 0) + 1;
        }

        expect(titles['King'], 1);
        expect(titles['Queen'], 1);
        expect(titles['Minister'], 1);
        expect(titles['Sipahi'], 2);
        expect(titles['Villager'], 5);

        // Prince starts as Sipahi at 445 XP; completing one 135 XP mission overtakes Vansh (540 XP) to become KING!
        final prince = demoSnap.members.firstWhere((m) => m.playerName == 'Prince');
        expect(prince.royalTitle, 'Sipahi');

        final princeMission = demoSnap.missions.firstWhere(
          (q) => q.memberId == prince.id && !q.isCompleted,
        );

        final afterWork = await endpoints.village.completeStudyWork(
          sessionBuilder,
          villageId: demoSnap.village.id!,
          memberId: prince.id!,
          missionId: princeMission.id,
          minutesStudied: princeMission.targetMinutes,
          customSummary: 'DP State Transitions',
        );

        final promotedPrince = afterWork.members.firstWhere((m) => m.id == prince.id);
        expect(promotedPrince.positionRank, 1);
        expect(promotedPrince.royalTitle, 'King');
        expect(afterWork.village.gold, greaterThan(demoSnap.village.gold));
      },
    );

    test(
      'Solo mode locks capacity to 1 player and blocks multiplayer raid code joins',
      () async {
        final soloSnap = await endpoints.village.createVillage(
          sessionBuilder,
          villageName: 'Solo Citadel',
          mode: 'solo',
          playerName: 'Ananya',
          gender: 'female',
          avatarCrest: 'lotus',
          dailyTargetMins: 90,
          dailyBreakBudgetMins: 60,
        );

        expect(soloSnap.village.maxMembers, 1);
        expect(soloSnap.members.first.royalTitle, 'Villager');

        expect(
          () => endpoints.village.joinVillage(
            sessionBuilder,
            inviteCode: soloSnap.village.inviteCode,
            playerName: 'Intruder',
            gender: 'male',
            avatarCrest: 'spear',
          ),
          throwsA(anything),
        );
      },
    );
  });
}
