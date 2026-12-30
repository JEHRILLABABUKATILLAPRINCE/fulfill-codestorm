import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class GameEngineService {
  static final Random _rng = Random();

  static String channelForVillage(int villageId) => 'village_stream_$villageId';

  static String _generateInviteCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final code = List.generate(6, (_) => chars[_rng.nextInt(chars.length)]).join();
    return code;
  }

  /// Creates a brand new Solo (max 1) or Squad (max 10) Village in PostgreSQL.
  static Future<({VillageSnapshot snapshot, int memberId})> createVillage(
    Session session, {
    required String villageName,
    required String mode,
    required String playerName,
    required String gender,
    String avatarCrest = 'lion',
    int dailyTargetMins = 90,
    int dailyBreakBudgetMins = 60,
    String? commonQuestTitle,
    int commonQuestTargetMins = 300,
  }) async {
    final cleanVillageName = villageName.trim().isEmpty
        ? 'Surya-Garh Outpost'
        : villageName.trim();
    final cleanPlayerName = playerName.trim().isEmpty
        ? 'Commander'
        : playerName.trim();
    final normalizedMode = mode == 'solo' ? 'solo' : 'squad';
    final normalizedGender = gender == 'female' ? 'female' : 'male';
    final maxCap = normalizedMode == 'solo' ? 1 : 10;

    String inviteCode = _generateInviteCode();
    for (var attempt = 0; attempt < 5; attempt++) {
      final existing = await Village.db.findFirstRow(
        session,
        where: (t) => t.inviteCode.equals(inviteCode),
      );
      if (existing == null) break;
      inviteCode = _generateInviteCode();
    }

    final now = DateTime.now().toUtc();
    var village = Village(
      name: cleanVillageName,
      inviteCode: inviteCode,
      mode: normalizedMode,
      maxMembers: maxCap,
      level: 1,
      gold: 160,
      xpTotal: 0,
      hp: 100,
      maxHp: 100,
      bossName: 'Kaal-Senapati',
      bossLevel: 1,
      bossHp: normalizedMode == 'solo' ? 300 : 600,
      bossMaxHp: normalizedMode == 'solo' ? 300 : 600,
      darbarLevel: 1,
      sanctumLevel: 1,
      treasuryLevel: 1,
      rampartLevel: 1,
      barracksLevel: 1,
      commonQuestTitle: (commonQuestTitle != null && commonQuestTitle.trim().isNotEmpty)
          ? commonQuestTitle.trim()
          : (normalizedMode == 'solo'
              ? 'Complete Daily Mastery & Fortify the Citadel'
              : 'Accumulate 300 Squad Study Minutes & Fortify the Northern Prakara'),
      commonQuestTargetMins: commonQuestTargetMins.clamp(60, 3000),
      commonQuestProgressMins: 0,
      status: 'active',
      createdAt: now,
      lastActivityAt: now,
    );
    village = await Village.db.insertRow(session, village);
    final villageId = village.id!;

    var founder = VillageMember(
      villageId: villageId,
      playerName: cleanPlayerName,
      gender: normalizedGender,
      avatarCrest: avatarCrest,
      positionRank: 1,
      royalTitle: 'Villager',
      xp: 0,
      goldContributed: 0,
      studyMinutes: 0,
      missionsCompleted: 0,
      dailyTargetMins: dailyTargetMins.clamp(15, 840),
      todayStudyMins: 0,
      dailyBreakBudgetMins: dailyBreakBudgetMins.clamp(15, 360),
      todayBreakMins: 0,
      hasBurnoutDebuff: false,
      isFocusingNow: false,
      currentFocusTask: '',
      isDetached: false,
      joinedAt: now,
      lastTaskAt: now,
    );
    founder = await VillageMember.db.insertRow(session, founder);
    village = await Village.db.updateRow(
      session,
      village.copyWith(founderMemberId: founder.id, chatEnabled: true),
    );

    // Seed initial tactical study missions so the player has immediate targets
    final starterMissions = <QuestMission>[
      QuestMission(
        villageId: villageId,
        memberId: founder.id,
        ownerName: cleanPlayerName,
        title: 'Rotational Motion — 20 Core PYQs',
        subjectTag: 'Physics',
        targetMinutes: 35,
        loggedMinutes: 0,
        rewardXp: 120,
        rewardGold: 75,
        bossDamage: 65,
        isCommonQuest: false,
        isCompleted: false,
        createdAt: now,
      ),
      QuestMission(
        villageId: villageId,
        memberId: founder.id,
        ownerName: cleanPlayerName,
        title: 'Chemical Bonding: VSEPR & Hybridisation Revision',
        subjectTag: 'Chemistry',
        targetMinutes: 25,
        loggedMinutes: 0,
        rewardXp: 95,
        rewardGold: 60,
        bossDamage: 50,
        isCommonQuest: false,
        isCompleted: false,
        createdAt: now,
      ),
      if (normalizedMode == 'squad')
        QuestMission(
          villageId: villageId,
          memberId: null,
          ownerName: 'All Darbar Warriors',
          title: 'Common Village Abhiyan: Collective Night Vigil Sprint',
          subjectTag: 'Village Raid',
          targetMinutes: 45,
          loggedMinutes: 0,
          rewardXp: 160,
          rewardGold: 110,
          bossDamage: 95,
          isCommonQuest: true,
          isCompleted: false,
          createdAt: now,
        ),
    ];

    for (final m in starterMissions) {
      await QuestMission.db.insertRow(session, m);
    }

    await _logEvent(
      session,
      villageId: villageId,
      eventType: 'join',
      actorName: cleanPlayerName,
      headline: normalizedMode == 'solo'
          ? '$cleanPlayerName raised the banner of $cleanVillageName (Solo Stronghold).'
          : '$cleanPlayerName founded $cleanVillageName in the Conflict Zone (10-Warrior Darbar).',
    );

    final snapshot = await buildAndBroadcastSnapshot(session, villageId);
    return (snapshot: snapshot, memberId: founder.id!);
  }

  /// Creates an instant 10-Warrior populated Royal Darbar Village so players or judges
  /// can immediately experience the full 10-position hierarchy (King, Queen, Minister, Sipahi, 5 Villagers)
  /// and overtake ranks live in 1 mission!
  static Future<({VillageSnapshot snapshot, int memberId})> createPopulatedRoyalDemo(
    Session session, {
    required String playerName,
    required String gender,
    String avatarCrest = 'lion',
  }) async {
    final cleanPlayer = playerName.trim().isEmpty ? 'Prince' : playerName.trim();
    final normalizedGender = gender == 'female' ? 'female' : 'male';
    final now = DateTime.now().toUtc();

    String inviteCode = _generateInviteCode();
    var village = Village(
      name: 'Fulfill Highland Room',
      inviteCode: inviteCode,
      mode: 'squad',
      maxMembers: 10,
      level: 3,
      gold: 340,
      xpTotal: 3120,
      hp: 128,
      maxHp: 140,
      bossName: 'Inactivity Raid Boss',
      bossLevel: 2,
      bossHp: 460,
      bossMaxHp: 750,
      darbarLevel: 2,
      sanctumLevel: 2,
      treasuryLevel: 2,
      rampartLevel: 2,
      barracksLevel: 1,
      commonQuestTitle: 'Complete 600 Combined Study Minutes & Reach Village Lv.4',
      commonQuestTargetMins: 600,
      commonQuestProgressMins: 385,
      status: 'active',
      createdAt: now.subtract(const Duration(days: 3)),
      lastActivityAt: now.subtract(const Duration(minutes: 12)),
    );
    village = await Village.db.insertRow(session, village);
    final villageId = village.id!;

    // 9 comrades + current player = 10 total capacity!
    // Placed right at 430 XP so completing ONE 120-XP mission launches the player into Minister / King-Queen contention!
    final roster = <({
      String name,
      String gender,
      String crest,
      int xp,
      int gold,
      int mins,
      int missions,
      int streak,
      String bio,
      String aura,
      bool focusing,
      String task,
      bool isHero,
    })>[
      (
        name: 'Vansh Sharma',
        gender: 'male',
        crest: 'falcon',
        xp: 540,
        gold: 310,
        mins: 840, // 14h MAX fixed aura!
        missions: 5,
        streak: 9,
        bio: 'Algorithms & Physics • Night Owl',
        aura: 'fire',
        focusing: true,
        task: 'Graph DP & Shortest Paths',
        isHero: false,
      ),
      (
        name: 'Ananya Verma',
        gender: 'female',
        crest: 'lotus',
        xp: 510,
        gold: 290,
        mins: 630, // 10.5h growing Water aura!
        missions: 4,
        streak: 8,
        bio: 'Systems & Maths • Deep Work',
        aura: 'water',
        focusing: true,
        task: 'Operating Systems Kernel Paging',
        isHero: false,
      ),
      (
        name: 'Aarav Mehta',
        gender: 'male',
        crest: 'elephant',
        xp: 475,
        gold: 255,
        mins: 480, // 8h growing Electricity aura!
        missions: 4,
        streak: 6,
        bio: 'Organic Chemistry & Calculus',
        aura: 'electricity',
        focusing: false,
        task: '',
        isHero: false,
      ),
      (
        name: cleanPlayer,
        gender: normalizedGender,
        crest: avatarCrest,
        xp: 445,
        gold: 240,
        mins: 240, // 4h (<6h Small Fire aura — grows as you study up to 14h!)
        missions: 3,
        streak: 5,
        bio: 'PCMB & Problem Solving',
        aura: 'fire',
        focusing: false,
        task: '',
        isHero: true,
      ),
      (
        name: 'Kabir Nair',
        gender: 'male',
        crest: 'spear',
        xp: 390,
        gold: 205,
        mins: 390, // 6.5h growing Electricity aura
        missions: 3,
        streak: 4,
        bio: 'Mechanics & PYQ Sprints',
        aura: 'electricity',
        focusing: false,
        task: '',
        isHero: false,
      ),
      (
        name: 'Riya Kapoor',
        gender: 'female',
        crest: 'sun',
        xp: 310,
        gold: 165,
        mins: 210, // 3.5h Small Water aura
        missions: 2,
        streak: 4,
        bio: 'DBMS & Revision Notes',
        aura: 'water',
        focusing: true,
        task: 'DBMS B+ Tree Indexing',
        isHero: false,
      ),
      (
        name: 'Devansh Rao',
        gender: 'male',
        crest: 'lion',
        xp: 240,
        gold: 130,
        mins: 150, // 2.5h Small Fire aura
        missions: 2,
        streak: 3,
        bio: 'Physical Chemistry',
        aura: 'fire',
        focusing: false,
        task: '',
        isHero: false,
      ),
      (
        name: 'Ishaan Joshi',
        gender: 'male',
        crest: 'falcon',
        xp: 160,
        gold: 95,
        mins: 110, // 1.8h Small Water aura
        missions: 1,
        streak: 2,
        bio: 'Biology NCERT Mastery',
        aura: 'water',
        focusing: false,
        task: '',
        isHero: false,
      ),
      (
        name: 'Meera Iyer',
        gender: 'female',
        crest: 'lotus',
        xp: 95,
        gold: 60,
        mins: 75, // 1.2h Small Electricity aura
        missions: 1,
        streak: 2,
        bio: 'Coordinate Geometry',
        aura: 'electricity',
        focusing: false,
        task: '',
        isHero: false,
      ),
      (
        name: 'Rohan Das',
        gender: 'male',
        crest: 'spear',
        xp: 50,
        gold: 35,
        mins: 45, // 0.75h Small Fire aura
        missions: 1,
        streak: 1,
        bio: 'Starter Pomodoro Scholar',
        aura: 'fire',
        focusing: false,
        task: '',
        isHero: false,
      ),
    ];

    int heroMemberId = 0;
    final insertedIds = <String, int>{};
    for (final entry in roster) {
      final inserted = await VillageMember.db.insertRow(
        session,
        VillageMember(
          villageId: villageId,
          playerName: entry.name,
          gender: entry.gender,
          avatarCrest: entry.crest,
          positionRank: 10,
          royalTitle: 'Villager',
          xp: entry.xp,
          goldContributed: entry.gold,
          studyMinutes: entry.mins,
          missionsCompleted: entry.missions,
          dailyTargetMins: 360,
          todayStudyMins: entry.mins.clamp(0, 840),
          dailyBreakBudgetMins: 60,
          todayBreakMins: 20,
          hasBurnoutDebuff: false,
          isFocusingNow: entry.focusing,
          currentFocusTask: entry.task,
          isDetached: false,
          streakDays: entry.streak,
          bioTag: entry.bio,
          auraElement: entry.aura,
          joinedAt: now.subtract(Duration(days: entry.streak)),
          lastTaskAt: now.subtract(Duration(minutes: 8 + _rng.nextInt(90))),
        ),
      );
      insertedIds[entry.name] = inserted.id!;
      if (entry.isHero) {
        heroMemberId = inserted.id!;
      }
    }

    village = await Village.db.updateRow(
      session,
      village.copyWith(founderMemberId: heroMemberId, chatEnabled: true),
    );

    await recalculateRoyalHierarchy(session, villageId, emitCoronationEvent: false);

    final demoMissions = <QuestMission>[
      QuestMission(
        villageId: villageId,
        memberId: heroMemberId,
        ownerName: cleanPlayer,
        title: 'Definite Integrals — Exercise 7.9 Practice Set',
        subjectTag: 'Maths',
        targetMinutes: 35,
        loggedMinutes: 0,
        rewardXp: 135,
        rewardGold: 85,
        bossDamage: 75,
        isCommonQuest: false,
        isCompleted: false,
        createdAt: now,
      ),
      QuestMission(
        villageId: villageId,
        memberId: heroMemberId,
        ownerName: cleanPlayer,
        title: 'Human Physiology: Neural Control & Coordination Notes',
        subjectTag: 'Biology',
        targetMinutes: 25,
        loggedMinutes: 0,
        rewardXp: 105,
        rewardGold: 65,
        bossDamage: 55,
        isCommonQuest: false,
        isCompleted: false,
        createdAt: now,
      ),
      QuestMission(
        villageId: villageId,
        memberId: null,
        ownerName: '10-Warrior Darbar',
        title: 'Common Village Abhiyan: Breach Kaal-Senapati Vanguard',
        subjectTag: 'Squad Raid',
        targetMinutes: 45,
        loggedMinutes: 0,
        rewardXp: 165,
        rewardGold: 115,
        bossDamage: 105,
        isCommonQuest: true,
        isCompleted: false,
        createdAt: now,
      ),
    ];

    for (final m in demoMissions) {
      await QuestMission.db.insertRow(session, m);
    }

    final seedChats = <ChatMessage>[
      ChatMessage(
        villageId: villageId,
        memberId: insertedIds['Vansh Sharma'] ?? heroMemberId,
        senderName: 'Vansh Sharma',
        senderPost: 'King',
        text: '9-day streak alive! Starting 50m Graph DP block — let\'s push the weekly village goal.',
        createdAt: now.subtract(const Duration(minutes: 18)),
      ),
      ChatMessage(
        villageId: villageId,
        memberId: insertedIds['Ananya Verma'] ?? heroMemberId,
        senderName: 'Ananya Verma',
        senderPost: 'Queen',
        text: 'OS paging notes wrapped up. Taking a 10m tea break, then joining the Boss Raid!',
        createdAt: now.subtract(const Duration(minutes: 11)),
      ),
      ChatMessage(
        villageId: villageId,
        memberId: insertedIds['Riya Kapoor'] ?? heroMemberId,
        senderName: 'Riya Kapoor',
        senderPost: 'Villager',
        text: 'Hey $cleanPlayer! One more task and you overtake the King seat — let\'s study!',
        createdAt: now.subtract(const Duration(minutes: 4)),
      ),
    ];
    for (final c in seedChats) {
      await ChatMessage.db.insertRow(session, c);
    }

    await _logEvent(
      session,
      villageId: villageId,
      eventType: 'coronation',
      actorName: 'Vansh Sharma',
      headline: 'Vansh Sharma holds the Sovereign Throne as KING (540 XP); Ananya Verma reigns as QUEEN (510 XP).',
    );
    await _logEvent(
      session,
      villageId: villageId,
      eventType: 'mission',
      actorName: cleanPlayer,
      headline: '$cleanPlayer entered the Royal Guard as Sipahi — just 96 XP away from dethroning the King!',
    );

    final snapshot = await buildAndBroadcastSnapshot(session, villageId);
    return (snapshot: snapshot, memberId: heroMemberId);
  }

  /// Joins an existing Squad Village up to the strict 10-player capacity.
  static Future<({VillageSnapshot snapshot, int memberId})> joinVillage(
    Session session, {
    required String inviteCode,
    required String playerName,
    required String gender,
    String avatarCrest = 'falcon',
    int dailyTargetMins = 90,
    int dailyBreakBudgetMins = 60,
  }) async {
    final code = inviteCode.trim().toUpperCase();
    final village = await Village.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(code),
    );
    if (village == null) {
      throw GameException(message: 'No Stronghold found with Invite Code "$code".');
    }
    if (village.status == 'destroyed') {
      throw GameException(
        message: '${village.name} was razed by ${village.bossName} after 7 days of abandonment.',
      );
    }
    if (village.mode == 'solo' || village.maxMembers <= 1) {
      throw GameException(
        message: '${village.name} is a Solo Mode Stronghold — multiplayer raid entry is disabled.',
      );
    }

    final cleanName = playerName.trim().isEmpty ? 'Warrior' : playerName.trim();
    final normalizedGender = gender == 'female' ? 'female' : 'male';

    // Check if returning member with exact same name exists
    final activeMembers = await VillageMember.db.find(
      session,
      where: (t) => t.villageId.equals(village.id!) & t.isDetached.equals(false),
    );

    for (final existing in activeMembers) {
      if (existing.playerName.toLowerCase() == cleanName.toLowerCase()) {
        final snap = await buildAndBroadcastSnapshot(session, village.id!);
        return (snapshot: snap, memberId: existing.id!);
      }
    }

    if (activeMembers.length >= village.maxMembers) {
      throw GameException(
        message: '${village.name} is at full ${village.maxMembers}/10 Royal Darbar capacity!',
      );
    }

    final now = DateTime.now().toUtc();
    var newMember = VillageMember(
      villageId: village.id!,
      playerName: cleanName,
      gender: normalizedGender,
      avatarCrest: avatarCrest,
      positionRank: activeMembers.length + 1,
      royalTitle: 'Villager',
      xp: 0,
      goldContributed: 0,
      studyMinutes: 0,
      missionsCompleted: 0,
      dailyTargetMins: dailyTargetMins.clamp(15, 840),
      todayStudyMins: 0,
      dailyBreakBudgetMins: dailyBreakBudgetMins.clamp(15, 360),
      todayBreakMins: 0,
      hasBurnoutDebuff: false,
      isFocusingNow: false,
      currentFocusTask: '',
      isDetached: false,
      streakDays: 1,
      bioTag: 'Squad Scholar',
      joinedAt: now,
      lastTaskAt: now,
    );
    newMember = await VillageMember.db.insertRow(session, newMember);

    await QuestMission.db.insertRow(
      session,
      QuestMission(
        villageId: village.id!,
        memberId: newMember.id,
        ownerName: cleanName,
        title: '$cleanName\'s First Campaign: 30-Min Deep Study Sprint',
        subjectTag: 'Core Target',
        targetMinutes: 30,
        loggedMinutes: 0,
        rewardXp: 110,
        rewardGold: 70,
        bossDamage: 60,
        isCommonQuest: false,
        isCompleted: false,
        createdAt: now,
      ),
    );

    await ChatMessage.db.insertRow(
      session,
      ChatMessage(
        villageId: village.id!,
        memberId: newMember.id!,
        senderName: cleanName,
        senderPost: 'Villager',
        text: 'Joined ${village.name}! Ready for today\'s study sprint.',
        createdAt: now,
      ),
    );

    await recalculateRoyalHierarchy(session, village.id!, emitCoronationEvent: false);

    await _logEvent(
      session,
      villageId: village.id!,
      eventType: 'join',
      actorName: cleanName,
      headline: '$cleanName entered ${village.name} as a Villager (${activeMembers.length + 1}/${village.maxMembers} warriors).',
    );

    final snapshot = await buildAndBroadcastSnapshot(session, village.id!);
    return (snapshot: snapshot, memberId: newMember.id!);
  }

  /// Dynamically assigns the 10-Position Royal Darbar Hierarchy:
  /// - Total Capacity: 10 positions.
  /// - Everyone starts as `Villager` when XP == 0.
  /// - Top 5 Royal Court & Guard (for active contributors with XP > 0):
  ///   * #1 Top Contributor: `Queen` (if female) or `King` (if male).
  ///   * If #1 is male `King` and a female contributor (`gender == 'female'`, `xp > 0`) is in the Village,
  ///     the top female contributor is crowned `Queen`!
  ///   * Next highest contributor: `Minister` (1 Wazir / Mahamantri).
  ///   * Remaining Top-5 court slots: `Sipahi` (2 to 3 Royal Guards).
  /// - Remaining 5 seats (Positions #6 to #10): `Villager`.
  static Future<void> recalculateRoyalHierarchy(
    Session session,
    int villageId, {
    bool emitCoronationEvent = true,
  }) async {
    final village = await Village.db.findById(session, villageId);
    if (village == null) return;

    final members = await VillageMember.db.find(
      session,
      where: (t) => t.villageId.equals(villageId) & t.isDetached.equals(false),
    );
    if (members.isEmpty) return;

    // Preserve previous sovereigns to detect live coronations!
    String? prevKing;
    String? prevQueen;
    for (final m in members) {
      if (m.royalTitle == 'King') prevKing = m.playerName;
      if (m.royalTitle == 'Queen') prevQueen = m.playerName;
    }

    members.sort((a, b) {
      final scoreA = a.xp * 100000 + a.missionsCompleted * 1000 + a.studyMinutes;
      final scoreB = b.xp * 100000 + b.missionsCompleted * 1000 + b.studyMinutes;
      if (scoreB != scoreA) return scoreB.compareTo(scoreA);
      return (a.id ?? 0).compareTo(b.id ?? 0);
    });

    if (village.mode == 'solo' || village.maxMembers == 1) {
      final solo = members.first;
      String soloTitle = 'Villager';
      if (solo.xp >= 450) {
        soloTitle = solo.gender == 'female' ? 'Queen' : 'King';
      } else if (solo.xp >= 240) {
        soloTitle = 'Minister';
      } else if (solo.xp >= 100) {
        soloTitle = 'Sipahi';
      }
      final prevTitle = solo.royalTitle;
      final updated = solo.copyWith(positionRank: 1, royalTitle: soloTitle);
      await VillageMember.db.updateRow(session, updated);
      if (emitCoronationEvent && soloTitle != prevTitle && soloTitle != 'Villager') {
        await _logEvent(
          session,
          villageId: villageId,
          eventType: 'coronation',
          actorName: solo.playerName,
          headline: '${solo.playerName} ascended to $soloTitle of ${village.name}!',
        );
      }
      return;
    }

    // Multiplayer 10-Position Royal Darbar Assignment
    final assignedTitles = <int, String>{};
    final contributors = members.where((m) => m.xp > 0).toList();

    if (contributors.isNotEmpty) {
      int courtSeatsUsed = 0;
      const maxCourtSeats = 5; // Top 5 = Royal Court & Sipahis; Remaining 5 = Villagers

      // Seat 1: Top overall contributor
      final topOne = contributors.first;
      if (topOne.gender == 'female') {
        assignedTitles[topOne.id!] = 'Queen';
        courtSeatsUsed++;
      } else {
        assignedTitles[topOne.id!] = 'King';
        courtSeatsUsed++;

        // If there is an active female warrior in the group, she can hold the Queen throne!
        VillageMember? topFemale;
        for (final candidate in contributors.skip(1)) {
          if (candidate.gender == 'female') {
            topFemale = candidate;
            break;
          }
        }
        if (topFemale != null && courtSeatsUsed < maxCourtSeats) {
          assignedTitles[topFemale.id!] = 'Queen';
          courtSeatsUsed++;
        }
      }

      // Minister (1 seat — highest remaining contributor)
      for (final candidate in contributors) {
        if (assignedTitles.containsKey(candidate.id!)) continue;
        if (courtSeatsUsed < maxCourtSeats) {
          assignedTitles[candidate.id!] = 'Minister';
          courtSeatsUsed++;
        }
        break;
      }

      // Sipahi (Remaining Top-5 Royal Guard seats: 3 Sipahis normally, or 2 when both King & Queen reign)
      for (final candidate in contributors) {
        if (assignedTitles.containsKey(candidate.id!)) continue;
        if (courtSeatsUsed < maxCourtSeats) {
          assignedTitles[candidate.id!] = 'Sipahi';
          courtSeatsUsed++;
        } else {
          break;
        }
      }
    }

    String? newKing;
    String? newQueen;

    for (var i = 0; i < members.length; i++) {
      final member = members[i];
      final rank = i + 1;
      final title = assignedTitles[member.id!] ?? 'Villager';
      if (title == 'King') newKing = member.playerName;
      if (title == 'Queen') newQueen = member.playerName;

      if (member.positionRank != rank || member.royalTitle != title) {
        await VillageMember.db.updateRow(
          session,
          member.copyWith(positionRank: rank, royalTitle: title),
        );
      }
    }

    if (emitCoronationEvent) {
      if (newKing != null && newKing != prevKing) {
        await _logEvent(
          session,
          villageId: villageId,
          eventType: 'coronation',
          actorName: newKing,
          headline: prevKing == null
              ? '$newKing claimed the Sovereign Throne as KING of ${village.name}!'
              : '$newKing dethroned $prevKing to become the new KING of ${village.name}!',
        );
      }
      if (newQueen != null && newQueen != prevQueen) {
        await _logEvent(
          session,
          villageId: villageId,
          eventType: 'coronation',
          actorName: newQueen,
          headline: prevQueen == null
              ? '$newQueen was crowned QUEEN in the Royal Darbar of ${village.name}!'
              : '$newQueen overtook $prevQueen to reign as QUEEN of ${village.name}!',
        );
      }
    }
  }

  /// Adds a new Individual Mission or Common Village Quest.
  static Future<VillageSnapshot> createMission(
    Session session, {
    required int villageId,
    required int memberId,
    required String title,
    String subjectTag = 'Study',
    int targetMinutes = 30,
    bool isCommonQuest = false,
  }) async {
    final village = await Village.db.findById(session, villageId);
    if (village == null) throw GameException(message: 'Village not found.');
    final member = await VillageMember.db.findById(session, memberId);
    if (member == null || member.villageId != villageId) {
      throw GameException(message: 'Warrior not found in this Village.');
    }
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) {
      throw GameException(message: 'Mission title cannot be empty.');
    }

    final mins = targetMinutes.clamp(5, 240);
    final rewardXp = (mins * 3.6).round() + (isCommonQuest ? 35 : 15);
    final rewardGold = (mins * 2.2).round() + (isCommonQuest ? 25 : 10);
    final bossDamage = (mins * 1.9).round() + (isCommonQuest ? 25 : 10);

    await QuestMission.db.insertRow(
      session,
      QuestMission(
        villageId: villageId,
        memberId: isCommonQuest ? null : member.id,
        ownerName: isCommonQuest ? 'All Darbar Warriors' : member.playerName,
        title: cleanTitle,
        subjectTag: subjectTag.trim().isEmpty ? 'Study' : subjectTag.trim(),
        targetMinutes: mins,
        loggedMinutes: 0,
        rewardXp: rewardXp,
        rewardGold: rewardGold,
        bossDamage: bossDamage,
        isCommonQuest: isCommonQuest,
        isCompleted: false,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await _logEvent(
      session,
      villageId: villageId,
      eventType: 'mission',
      actorName: member.playerName,
      headline: isCommonQuest
          ? '${member.playerName} issued a Common Darbar Abhiyan: "$cleanTitle" (${mins}m).'
          : '${member.playerName} pledged a personal target: "$cleanTitle" (${mins}m).',
    );

    return buildAndBroadcastSnapshot(session, villageId);
  }

  /// Toggles live focus state so squadmates see glowing hearth flames in real time.
  static Future<VillageSnapshot> setFocusPresence(
    Session session, {
    required int villageId,
    required int memberId,
    required bool isFocusing,
    String taskLabel = '',
  }) async {
    final member = await VillageMember.db.findById(session, memberId);
    if (member == null || member.villageId != villageId) {
      throw GameException(message: 'Member not found.');
    }
    await VillageMember.db.updateRow(
      session,
      member.copyWith(
        isFocusingNow: isFocusing,
        currentFocusTask: isFocusing ? taskLabel.trim() : '',
      ),
    );
    return buildAndBroadcastSnapshot(session, villageId);
  }

  /// Completes a mission or logs a focus sprint: grows Village, earns Gold & XP,
  /// damages the Siege Boss, evaluates mild Burnout if breaks were skipped, and updates 10-seat ranks!
  static Future<VillageSnapshot> completeStudyWork(
    Session session, {
    required int villageId,
    required int memberId,
    int? missionId,
    int minutesStudied = 25,
    String customSummary = '',
  }) async {
    var village = await Village.db.findById(session, villageId);
    if (village == null) throw GameException(message: 'Village not found.');
    if (village.status == 'destroyed') {
      throw GameException(
        message: 'This Village was destroyed by ${village.bossName}. Rally & Rebuild it first!',
      );
    }

    var member = await VillageMember.db.findById(session, memberId);
    if (member == null || member.villageId != villageId || member.isDetached) {
      throw GameException(message: 'You are detached or not part of this Village.');
    }

    final now = DateTime.now().toUtc();
    QuestMission? mission;
    if (missionId != null) {
      mission = await QuestMission.db.findById(session, missionId);
      if (mission != null && mission.villageId == villageId && !mission.isCompleted) {
        minutesStudied = max(minutesStudied, mission.targetMinutes);
      }
    }

    final clampedMins = minutesStudied.clamp(1, 240);

    // Evaluate mild Burnout Debuff if studying marathon blocks while skipping scheduled break budget
    final projectedTodayStudy = member.todayStudyMins + clampedMins;
    final skippedBreaks = projectedTodayStudy >= 95 &&
        member.dailyBreakBudgetMins >= 30 &&
        member.todayBreakMins < 10;
    final burnoutActive = skippedBreaks || member.hasBurnoutDebuff;

    // Fair Proportional Scoring: strictly 100 Study Points per full hour (60 mins).
    // Turning the timer on for 2 mins and off only awards ~3 pts, never full 100 pts.
    final baseXp = ((clampedMins * 100) / 60).round();
    final baseGold = mission != null ? mission.rewardGold : (clampedMins * 2.0).round();
    final baseDamage = mission != null ? mission.bossDamage : (clampedMins * 2.0).round();

    double goldMult = 1.0 + (village.treasuryLevel - 1) * 0.15 + (village.darbarLevel - 1) * 0.08;
    double dmgMult = 1.0 + (village.barracksLevel - 1) * 0.18;

    if (member.royalTitle == 'King' || member.royalTitle == 'Queen') {
      goldMult += 0.20;
    } else if (member.royalTitle == 'Sipahi') {
      dmgMult += 0.20;
    }

    final earnedXp = max(1, baseXp);
    final earnedGold = max(2, (baseGold * goldMult).round());
    final dealtDamage = max(2, (baseDamage * dmgMult).round());

    if (mission != null && !mission.isCompleted) {
      await QuestMission.db.updateRow(
        session,
        mission.copyWith(
          isCompleted: true,
          loggedMinutes: clampedMins,
          completedAt: now,
        ),
      );
    }

    final prevTaskDay = DateTime.utc(
      member.lastTaskAt.year,
      member.lastTaskAt.month,
      member.lastTaskAt.day,
    );
    final todayDay = DateTime.utc(now.year, now.month, now.day);
    final dayGap = todayDay.difference(prevTaskDay).inDays;

    int nextStreak = max(1, member.streakDays);
    if (dayGap == 1) {
      nextStreak = member.streakDays + 1;
    } else if (dayGap > 1) {
      nextStreak = 1;
    } else if (member.todayStudyMins < member.dailyTargetMins &&
        projectedTodayStudy >= member.dailyTargetMins) {
      // Hitting 100% of daily study goal extends the active study streak!
      nextStreak = member.streakDays + 1;
    }

    member = member.copyWith(
      xp: member.xp + earnedXp,
      goldContributed: member.goldContributed + earnedGold,
      studyMinutes: member.studyMinutes + clampedMins,
      todayStudyMins: projectedTodayStudy,
      missionsCompleted: member.missionsCompleted + (mission != null ? 1 : 0),
      hasBurnoutDebuff: burnoutActive,
      isFocusingNow: false,
      currentFocusTask: '',
      streakDays: nextStreak,
      lastTaskAt: now,
    );
    await VillageMember.db.updateRow(session, member);

    // Boss Battle & Village Growth calculation
    int nextBossHp = village.bossHp - dealtDamage;
    int nextBossLevel = village.bossLevel;
    int nextBossMaxHp = village.bossMaxHp;
    int bonusSpoilsGold = 0;
    bool bossSlain = false;

    if (nextBossHp <= 0) {
      bossSlain = true;
      bonusSpoilsGold = 200 + village.bossLevel * 75;
      nextBossLevel = village.bossLevel + 1;
      nextBossMaxHp = (village.bossMaxHp * 1.35).round();
      nextBossHp = nextBossMaxHp;
    }

    final newXpTotal = village.xpTotal + earnedXp;
    final computedLevel = max(village.level, 1 + (newXpTotal ~/ 800));
    final healedHp = min(village.maxHp, village.hp + max<int>(1, clampedMins ~/ 4));
    final nextCommonProgress = min(
      village.commonQuestTargetMins,
      village.commonQuestProgressMins + clampedMins,
    );

    village = village.copyWith(
      level: computedLevel,
      gold: village.gold + earnedGold + bonusSpoilsGold,
      xpTotal: newXpTotal,
      hp: healedHp,
      bossLevel: nextBossLevel,
      bossHp: nextBossHp,
      bossMaxHp: nextBossMaxHp,
      commonQuestProgressMins: nextCommonProgress,
      status: 'active',
      lastActivityAt: now,
    );
    await Village.db.updateRow(session, village);

    final taskName = mission != null
        ? mission.title
        : (customSummary.trim().isNotEmpty ? customSummary.trim() : '$clampedMins-min Focus Session');

    await _logEvent(
      session,
      villageId: villageId,
      eventType: 'mission',
      actorName: member.playerName,
      headline:
          '${member.playerName} logged ${clampedMins}m "$taskName" (+$earnedXp Study Pts @ 100/hr, -$dealtDamage Boss HP, ${nextStreak}d Streak)${burnoutActive ? " [Take a short break!]" : ""}.',
    );

    if (bossSlain) {
      await _logEvent(
        session,
        villageId: villageId,
        eventType: 'upgrade',
        actorName: member.playerName,
        headline:
            'VICTORY! ${member.playerName} struck the decisive blow against ${village.bossName} Lv.${nextBossLevel - 1}! Treasury gained +$bonusSpoilsGold Gold spoils!',
      );
    }

    await recalculateRoyalHierarchy(session, villageId, emitCoronationEvent: true);
    return buildAndBroadcastSnapshot(session, villageId);
  }

  /// Updates an individual scholar's profile (Name, Gender/Royal Path, Study Bio Tag, Head Aura Element, and optional Village Name).
  static Future<VillageSnapshot> updateProfile(
    Session session, {
    required int villageId,
    required int memberId,
    required String playerName,
    String? gender,
    String? bioTag,
    String? villageName,
    String? auraElement,
  }) async {
    var village = await Village.db.findById(session, villageId);
    var member = await VillageMember.db.findById(session, memberId);
    if (village == null || member == null || member.villageId != villageId) {
      throw GameException(message: 'Scholar profile or village not found.');
    }

    final cleanName = playerName.trim().isEmpty ? member.playerName : playerName.trim();
    final nextGender = gender == null
        ? member.gender
        : (gender == 'female' ? 'female' : 'male');
    final nextBio = (bioTag == null || bioTag.trim().isEmpty)
        ? member.bioTag
        : bioTag.trim();
    const allowedAuras = {'fire', 'water', 'electricity', 'none'};
    final normalizedAura = auraElement != null && allowedAuras.contains(auraElement.trim().toLowerCase())
        ? auraElement.trim().toLowerCase()
        : member.auraElement;
    final oldName = member.playerName;

    member = await VillageMember.db.updateRow(
      session,
      member.copyWith(
        playerName: cleanName,
        gender: nextGender,
        bioTag: nextBio,
        auraElement: normalizedAura,
      ),
    );

    if (villageName != null &&
        villageName.trim().isNotEmpty &&
        villageName.trim() != village.name) {
      village = await Village.db.updateRow(
        session,
        village.copyWith(name: villageName.trim()),
      );
    }

    await recalculateRoyalHierarchy(session, villageId, emitCoronationEvent: true);

    if (oldName != cleanName) {
      await _logEvent(
        session,
        villageId: villageId,
        eventType: 'profile',
        actorName: cleanName,
        headline: '$oldName updated their scholar profile name to $cleanName ($nextBio).',
      );
    }

    return buildAndBroadcastSnapshot(session, villageId);
  }

  static Future<int?> _resolveAdminMemberId(
    Session session,
    Village village,
  ) async {
    if (village.founderMemberId != null) return village.founderMemberId;
    final earliest = await VillageMember.db.findFirstRow(
      session,
      where: (t) => t.villageId.equals(village.id!),
      orderBy: (t) => t.id.asc(),
    );
    return earliest?.id;
  }

  /// Kicks / removes another member from a multiplayer Squad Village (Village Admin / Founder ONLY).
  static Future<VillageSnapshot> kickMember(
    Session session, {
    required int villageId,
    required int actorMemberId,
    required int targetMemberId,
  }) async {
    final village = await Village.db.findById(session, villageId);
    if (village == null) throw GameException(message: 'Village not found.');
    if (village.mode == 'solo' || village.maxMembers <= 1) {
      throw GameException(message: 'Kick Out is only available in Multiplayer Squad Villages.');
    }
    final adminId = await _resolveAdminMemberId(session, village);
    if (adminId == null || actorMemberId != adminId) {
      throw GameException(
        message: 'Only the Village Admin (Founder) can kick residents out of ${village.name}.',
      );
    }
    if (actorMemberId == targetMemberId) {
      throw GameException(message: 'You cannot kick yourself out of your Village.');
    }

    final actor = await VillageMember.db.findById(session, actorMemberId);
    final target = await VillageMember.db.findById(session, targetMemberId);
    if (actor == null || actor.villageId != villageId || actor.isDetached) {
      throw GameException(message: 'Active Admin session required to manage residents.');
    }
    if (target == null || target.villageId != villageId || target.isDetached) {
      throw GameException(message: 'Resident is already removed from this Village.');
    }

    await VillageMember.db.updateRow(
      session,
      target.copyWith(
        isDetached: true,
        isFocusingNow: false,
        currentFocusTask: '',
        royalTitle: 'Exiled',
      ),
    );

    await recalculateRoyalHierarchy(session, villageId, emitCoronationEvent: true);

    await _logEvent(
      session,
      villageId: villageId,
      eventType: 'kick',
      actorName: actor.playerName,
      headline: 'Admin ${actor.playerName} kicked ${target.playerName} out of ${village.name} — 1 house plot opened!',
    );

    await ChatMessage.db.insertRow(
      session,
      ChatMessage(
        villageId: villageId,
        memberId: actor.id!,
        senderName: actor.playerName,
        senderPost: 'Admin',
        text: 'Admin removed ${target.playerName} from the Village.',
        createdAt: DateTime.now().toUtc(),
      ),
    );

    return buildAndBroadcastSnapshot(session, villageId);
  }

  /// Turns Village Chat ON or OFF (Village Admin / Founder ONLY).
  static Future<VillageSnapshot> setChatEnabled(
    Session session, {
    required int villageId,
    required int actorMemberId,
    required bool enabled,
  }) async {
    final village = await Village.db.findById(session, villageId);
    if (village == null) throw GameException(message: 'Village not found.');
    final adminId = await _resolveAdminMemberId(session, village);
    if (adminId == null || actorMemberId != adminId) {
      throw GameException(
        message: 'Only the Village Admin (Founder) can turn Village Chat ON or OFF.',
      );
    }
    final actor = await VillageMember.db.findById(session, actorMemberId);
    if (actor == null || actor.villageId != villageId) {
      throw GameException(message: 'Admin member not found.');
    }

    await Village.db.updateRow(
      session,
      village.copyWith(chatEnabled: enabled, founderMemberId: adminId),
    );

    await _logEvent(
      session,
      villageId: villageId,
      eventType: 'admin',
      actorName: actor.playerName,
      headline: enabled
          ? 'Admin ${actor.playerName} turned Village Chat ON.'
          : 'Admin ${actor.playerName} turned Village Chat OFF (Focus Lock active).',
    );

    await ChatMessage.db.insertRow(
      session,
      ChatMessage(
        villageId: villageId,
        memberId: actor.id!,
        senderName: actor.playerName,
        senderPost: 'Admin',
        text: enabled
            ? 'Village Chat is now ON — feel free to coordinate your study blocks!'
            : 'Village Chat is now OFF (Focus Mode). Only the Village Admin can post announcements.',
        createdAt: DateTime.now().toUtc(),
      ),
    );

    return buildAndBroadcastSnapshot(session, villageId);
  }

  /// Posts a real-time Village Chat message (text, compressed photo, or voice note)
  /// persisted in PostgreSQL and streamed via SSE/WebSockets.
  static Future<VillageSnapshot> sendChatMessage(
    Session session, {
    required int villageId,
    required int memberId,
    required String text,
    String mediaType = 'none',
    String? mediaData,
  }) async {
    final village = await Village.db.findById(session, villageId);
    final member = await VillageMember.db.findById(session, memberId);
    if (village == null || member == null || member.villageId != villageId) {
      throw GameException(message: 'Village or scholar not found.');
    }
    if (member.isDetached) {
      throw GameException(message: 'Removed or detached scholars cannot post in Village Chat.');
    }

    final adminId = await _resolveAdminMemberId(session, village);
    if (!village.chatEnabled && member.id != adminId) {
      throw GameException(
        message: 'Village Chat is currently turned OFF by the Village Admin.',
      );
    }

    final cleanText = text.trim();
    final normalizedType = (mediaType == 'image' || mediaType == 'audio') ? mediaType : 'none';
    String? cleanMedia;

    if (normalizedType != 'none') {
      final raw = (mediaData ?? '').trim();
      final validPrefix = normalizedType == 'image'
          ? raw.startsWith('data:image/')
          : raw.startsWith('data:audio/');
      if (!validPrefix) {
        throw GameException(message: 'Invalid $normalizedType attachment format.');
      }
      if (raw.length > 380000) {
        throw GameException(
          message: normalizedType == 'image'
              ? 'Photo is too large after compression. Please pick a smaller image.'
              : 'Voice note is too long. Please keep voice messages under 30 seconds.',
        );
      }
      cleanMedia = raw;
    }

    if (cleanText.isEmpty && cleanMedia == null) {
      throw GameException(message: 'Message cannot be empty.');
    }
    final clipped = cleanText.length > 280 ? cleanText.substring(0, 280) : cleanText;

    await ChatMessage.db.insertRow(
      session,
      ChatMessage(
        villageId: villageId,
        memberId: member.id!,
        senderName: member.playerName,
        senderPost: member.id == adminId ? '${member.royalTitle} · Admin' : member.royalTitle,
        text: clipped,
        mediaType: normalizedType,
        mediaData: cleanMedia,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    return buildAndBroadcastSnapshot(session, villageId);
  }

  /// Updates a student's daily study target & daily break hours/minutes budget.
  static Future<VillageSnapshot> updateDailyPlan(
    Session session, {
    required int villageId,
    required int memberId,
    required int dailyTargetMins,
    required int dailyBreakBudgetMins,
  }) async {
    final member = await VillageMember.db.findById(session, memberId);
    if (member == null || member.villageId != villageId) {
      throw GameException(message: 'Member not found.');
    }
    await VillageMember.db.updateRow(
      session,
      member.copyWith(
        dailyTargetMins: dailyTargetMins.clamp(15, 840),
        dailyBreakBudgetMins: dailyBreakBudgetMins.clamp(15, 360),
      ),
    );
    return buildAndBroadcastSnapshot(session, villageId);
  }

  /// Logs a rest/break session:
  /// - Within daily break budget: clears Burnout Debuff cleanly.
  /// - Excess rest beyond daily break budget: gradual Village HP decay (-6 Wall HP),
  ///   matching the "when we rest too long, health gradually decreases" mechanic!
  static Future<VillageSnapshot> logRestBreak(
    Session session, {
    required int villageId,
    required int memberId,
    required int breakMinutes,
  }) async {
    var village = await Village.db.findById(session, villageId);
    var member = await VillageMember.db.findById(session, memberId);
    if (village == null || member == null || member.villageId != villageId) {
      throw GameException(message: 'Village or warrior not found.');
    }

    final mins = breakMinutes.clamp(5, 180);
    final updatedBreakTotal = member.todayBreakMins + mins;
    final overRested = updatedBreakTotal > member.dailyBreakBudgetMins;

    await VillageMember.db.updateRow(
      session,
      member.copyWith(
        todayBreakMins: updatedBreakTotal,
        hasBurnoutDebuff: false,
        isFocusingNow: false,
        currentFocusTask: '',
      ),
    );

    if (overRested) {
      final decayedHp = max(10, village.hp - 8);
      await Village.db.updateRow(session, village.copyWith(hp: decayedHp));
      await _logEvent(
        session,
        villageId: villageId,
        eventType: 'break',
        actorName: member.playerName,
        headline:
            '${member.playerName} rested ${mins}m ($updatedBreakTotal/${member.dailyBreakBudgetMins}m break budget) — excess idle time cost -8 Rampart HP.',
      );
    } else {
      final slightDecay = max(20, village.hp - 2);
      await Village.db.updateRow(session, village.copyWith(hp: slightDecay));
      await _logEvent(
        session,
        villageId: villageId,
        eventType: 'break',
        actorName: member.playerName,
        headline:
            '${member.playerName} took a planned ${mins}m recovery break ($updatedBreakTotal/${member.dailyBreakBudgetMins}m budget). Burnout cleared!',
      );
    }

    return buildAndBroadcastSnapshot(session, villageId);
  }

  /// Upgrades one of the 5 Stronghold Buildings using Village Treasury Gold.
  static Future<VillageSnapshot> upgradeStructure(
    Session session, {
    required int villageId,
    required int memberId,
    required String structureKey,
  }) async {
    var village = await Village.db.findById(session, villageId);
    final member = await VillageMember.db.findById(session, memberId);
    if (village == null || member == null || member.villageId != villageId) {
      throw GameException(message: 'Village or member not found.');
    }
    if (village.status == 'destroyed') {
      throw GameException(message: 'Rebuild the razed stronghold before upgrading structures.');
    }

    int currentLv;
    String label;
    switch (structureKey) {
      case 'darbar':
        currentLv = village.darbarLevel;
        label = 'Raj-Darbar Palace';
        break;
      case 'sanctum':
        currentLv = village.sanctumLevel;
        label = 'Takshashila Study Sanctum';
        break;
      case 'treasury':
        currentLv = village.treasuryLevel;
        label = 'Royal Koshagar (Treasury)';
        break;
      case 'rampart':
        currentLv = village.rampartLevel;
        label = 'Sandstone Prakara Ramparts';
        break;
      case 'barracks':
        currentLv = village.barracksLevel;
        label = 'Sipahi War Barracks';
        break;
      default:
        throw GameException(message: 'Unknown stronghold structure "$structureKey".');
    }

    if (currentLv >= 5) {
      throw GameException(message: '$label has already reached Maximum Tier (Lv.5)!');
    }

    final cost = 110 * currentLv;
    if (village.gold < cost) {
      throw GameException(
        message: 'Need $cost Gold to upgrade $label (Treasury has ${village.gold} Gold). Complete study tasks to earn more!',
      );
    }

    final nextLv = currentLv + 1;
    int nextMaxHp = village.maxHp;
    int nextHp = village.hp;
    if (structureKey == 'rampart') {
      nextMaxHp += 40;
      nextHp = min(nextMaxHp, village.hp + 40);
    }

    final totalBuildingLevels = village.darbarLevel +
        village.sanctumLevel +
        village.treasuryLevel +
        village.rampartLevel +
        village.barracksLevel +
        1;
    final upgradedVillageLevel = max(village.level, 1 + ((totalBuildingLevels - 5) ~/ 2));

    village = village.copyWith(
      gold: village.gold - cost,
      level: upgradedVillageLevel,
      maxHp: nextMaxHp,
      hp: nextHp,
      darbarLevel: structureKey == 'darbar' ? nextLv : village.darbarLevel,
      sanctumLevel: structureKey == 'sanctum' ? nextLv : village.sanctumLevel,
      treasuryLevel: structureKey == 'treasury' ? nextLv : village.treasuryLevel,
      rampartLevel: structureKey == 'rampart' ? nextLv : village.rampartLevel,
      barracksLevel: structureKey == 'barracks' ? nextLv : village.barracksLevel,
    );
    await Village.db.updateRow(session, village);

    await _logEvent(
      session,
      villageId: villageId,
      eventType: 'upgrade',
      actorName: member.playerName,
      headline: '${member.playerName} upgraded $label to Level $nextLv (-$cost Gold)!',
    );

    return buildAndBroadcastSnapshot(session, villageId);
  }

  /// Evaluates real-time 1-Day Siege Warning & 7-Day Inactivity Detach / Village Wipeout.
  /// Called periodically by Serverpod FutureCall AND testable on demand via simulateInactivity!
  static Future<void> evaluateAllVillagesInactivity(Session session) async {
    final villages = await Village.db.find(
      session,
      where: (t) => t.status.notEquals('destroyed'),
    );
    for (final v in villages) {
      await evaluateVillageInactivity(session, v.id!);
    }
  }

  static Future<void> evaluateVillageInactivity(Session session, int villageId) async {
    var village = await Village.db.findById(session, villageId);
    if (village == null || village.status == 'destroyed') return;

    final now = DateTime.now().toUtc();
    final members = await VillageMember.db.find(
      session,
      where: (t) => t.villageId.equals(villageId) & t.isDetached.equals(false),
    );

    int activeRemaining = members.length;
    for (final m in members) {
      final inactiveHours = now.difference(m.lastTaskAt).inHours;
      if (inactiveHours >= 24 * 7) {
        await VillageMember.db.updateRow(
          session,
          m.copyWith(
            isDetached: true,
            isFocusingNow: false,
            royalTitle: 'Detached',
            streakDays: 0,
          ),
        );
        activeRemaining--;
        await _logEvent(
          session,
          villageId: villageId,
          eventType: 'detach',
          actorName: m.playerName,
          headline:
              '${m.playerName} did zero study tasks for 7 days (streak reset to 0) and was detached from ${village.name}!',
        );
      }
    }

    final villageIdleHours = now.difference(village.lastActivityAt).inHours;
    if (villageIdleHours >= 24 * 7 || activeRemaining <= 0) {
      await Village.db.updateRow(
        session,
        village.copyWith(status: 'destroyed', hp: 0),
      );
      await _logEvent(
        session,
        villageId: villageId,
        eventType: 'siege',
        actorName: village.bossName,
        headline:
            'STRONGHOLD FALLEN! After 7 days of total inactivity, ${village.bossName} breached the gates and ended ${village.name}!',
      );
      return;
    }

    if (villageIdleHours >= 24 && village.status != 'under_siege') {
      final batteredHp = max(12, village.hp - 38);
      await Village.db.updateRow(
        session,
        village.copyWith(status: 'under_siege', hp: batteredHp),
      );
      await _logEvent(
        session,
        villageId: villageId,
        eventType: 'siege',
        actorName: village.bossName,
        headline:
            '24-HOUR INACTIVITY SIEGE! ${village.bossName}\'s catapults struck ${village.name} (-38 HP). Complete a task now or face destruction at Day 7!',
      );
    }

    await recalculateRoyalHierarchy(session, villageId, emitCoronationEvent: false);
  }

  /// Judge / Demo Time-Warp Simulator to test 1-Day Siege Assault or 7-Day Detach/Destruction live!
  static Future<VillageSnapshot> simulateTimeSkip(
    Session session, {
    required int villageId,
    required int memberId,
    required String scenario,
  }) async {
    var village = await Village.db.findById(session, villageId);
    if (village == null) throw GameException(message: 'Village not found.');
    final now = DateTime.now().toUtc();

    if (scenario == 'rebuild') {
      final members = await VillageMember.db.find(
        session,
        where: (t) => t.villageId.equals(villageId),
      );
      for (final m in members) {
        await VillageMember.db.updateRow(
          session,
          m.copyWith(
            isDetached: false,
            streakDays: max(1, m.streakDays),
            lastTaskAt: now,
          ),
        );
      }
      await Village.db.updateRow(
        session,
        village.copyWith(
          status: 'active',
          hp: (village.maxHp * 0.75).round(),
          lastActivityAt: now,
        ),
      );
      await recalculateRoyalHierarchy(session, villageId, emitCoronationEvent: false);
      await _logEvent(
        session,
        villageId: villageId,
        eventType: 'upgrade',
        actorName: 'Royal Darbar',
        headline: 'Warriors rallied! Ramparts reconstructed and detached scholars recalled to duty.',
      );
      return buildAndBroadcastSnapshot(session, villageId);
    }

    if (scenario == 'idle_1_day') {
      final past = now.subtract(const Duration(hours: 26));
      await Village.db.updateRow(
        session,
        village.copyWith(lastActivityAt: past, status: 'active'),
      );
      await evaluateVillageInactivity(session, villageId);
      return buildAndBroadcastSnapshot(session, villageId);
    }

    if (scenario == 'detach_member_7_days') {
      // Simulates 1 slacking member going 7 days inactive in a Squad (detaching them), or solo destruction
      final activeMembers = await VillageMember.db.find(
        session,
        where: (t) => t.villageId.equals(villageId) & t.isDetached.equals(false),
        orderBy: (t) => t.positionRank.desc(),
      );
      if (activeMembers.length > 1) {
        final slacker = activeMembers.firstWhere(
          (m) => m.id != memberId,
          orElse: () => activeMembers.first,
        );
        await VillageMember.db.updateRow(
          session,
          slacker.copyWith(lastTaskAt: now.subtract(const Duration(days: 8))),
        );
        await evaluateVillageInactivity(session, villageId);
        return buildAndBroadcastSnapshot(session, villageId);
      }
    }

    // Full 7-day village abandonment -> Boss ends the village!
    final past7d = now.subtract(const Duration(days: 8));
    final members = await VillageMember.db.find(
      session,
      where: (t) => t.villageId.equals(villageId),
    );
    for (final m in members) {
      await VillageMember.db.updateRow(session, m.copyWith(lastTaskAt: past7d));
    }
    await Village.db.updateRow(session, village.copyWith(lastActivityAt: past7d));
    await evaluateVillageInactivity(session, villageId);
    return buildAndBroadcastSnapshot(session, villageId);
  }

  static Future<VillageSnapshot> getSnapshot(Session session, int villageId) async {
    await evaluateVillageInactivity(session, villageId);
    final village = await Village.db.findById(session, villageId);
    if (village == null) {
      throw GameException(message: 'Village #$villageId not found.');
    }

    final members = await VillageMember.db.find(
      session,
      where: (t) => t.villageId.equals(villageId),
      orderByList: (t) => [t.isDetached.asc(), t.positionRank.asc(), t.xp.desc()],
    );

    final missions = await QuestMission.db.find(
      session,
      where: (t) => t.villageId.equals(villageId),
      orderByList: (t) => [t.isCompleted.asc(), t.isCommonQuest.desc(), t.id.desc()],
      limit: 30,
    );

    final events = await ActivityEvent.db.find(
      session,
      where: (t) => t.villageId.equals(villageId),
      orderBy: (t) => t.id.desc(),
      limit: 25,
    );

    final rawChats = await ChatMessage.db.find(
      session,
      where: (t) => t.villageId.equals(villageId),
      orderBy: (t) => t.id.desc(),
      limit: 40,
    );
    final chats = rawChats.reversed.toList();

    return VillageSnapshot(
      village: village,
      members: members,
      missions: missions,
      events: events,
      chats: chats,
      serverTime: DateTime.now().toUtc(),
    );
  }

  static Future<VillageSnapshot> buildAndBroadcastSnapshot(
    Session session,
    int villageId,
  ) async {
    final snapshot = await getSnapshot(session, villageId);
    await session.messages.postMessage(channelForVillage(villageId), snapshot);
    return snapshot;
  }

  static Future<void> _logEvent(
    Session session, {
    required int villageId,
    required String eventType,
    required String actorName,
    required String headline,
  }) async {
    await ActivityEvent.db.insertRow(
      session,
      ActivityEvent(
        villageId: villageId,
        eventType: eventType,
        actorName: actorName,
        headline: headline,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Links a verified Google Account (sub, email, name, avatarUrl) to an existing or new scholar,
  /// restoring their Village, Streak, Study Hours, and Head Aura across any device!
  static Future<({VillageSnapshot snapshot, int memberId, bool restored})>
      signInWithGoogle(
    Session session, {
    required String googleSub,
    required String email,
    required String displayName,
    String? avatarUrl,
    int? currentVillageId,
    int? currentMemberId,
  }) async {
    final cleanSub = googleSub.trim();
    final cleanEmail = email.trim().toLowerCase();
    final cleanName = displayName.trim().isEmpty
        ? cleanEmail.split('@').first
        : displayName.trim();
    final safeName =
        cleanName.length > 32 ? cleanName.substring(0, 32) : cleanName;

    // 1) Check if this Google account already has an active VillageMember in PostgreSQL
    final existing = await VillageMember.db.find(
      session,
      where: (t) => t.googleSub.equals(cleanSub) & t.isDetached.equals(false),
      orderBy: (t) => t.lastTaskAt.desc(),
      limit: 1,
    );

    if (existing.isNotEmpty) {
      var m = existing.first;
      final village = await Village.db.findById(session, m.villageId);
      if (village != null) {
        m = m.copyWith(
          email: cleanEmail,
          avatarUrl: avatarUrl ?? m.avatarUrl,
        );
        await VillageMember.db.updateRow(session, m);
        final snap = await buildAndBroadcastSnapshot(session, m.villageId);
        return (snapshot: snap, memberId: m.id!, restored: true);
      }
    }

    // 2) Otherwise, if user is currently in a guest Village, link that scholar to this Google account!
    if (currentVillageId != null && currentMemberId != null) {
      final guest = await VillageMember.db.findById(session, currentMemberId);
      if (guest != null &&
          guest.villageId == currentVillageId &&
          !guest.isDetached &&
          (guest.googleSub == null || guest.googleSub!.isEmpty)) {
        final nextName =
            guest.playerName == 'Prince' || guest.playerName == 'Scholar'
                ? safeName
                : guest.playerName;
        await VillageMember.db.updateRow(
          session,
          guest.copyWith(
            playerName: nextName,
            googleSub: cleanSub,
            email: cleanEmail,
            avatarUrl: avatarUrl,
          ),
        );
        await _logEvent(
          session,
          villageId: currentVillageId,
          eventType: 'join',
          actorName: nextName,
          headline: '$nextName linked their Google Account ($cleanEmail) — progress synced to cloud!',
        );
        final snap = await buildAndBroadcastSnapshot(session, currentVillageId);
        return (snapshot: snap, memberId: guest.id!, restored: false);
      }
    }

    // 3) Brand-new Google user with no guest village: create a live 10-seat demo village for them!
    final created = await createPopulatedRoyalDemo(
      session,
      playerName: safeName,
      gender: 'male',
    );
    final founder = await VillageMember.db.findById(session, created.memberId);
    if (founder != null) {
      await VillageMember.db.updateRow(
        session,
        founder.copyWith(
          googleSub: cleanSub,
          email: cleanEmail,
          avatarUrl: avatarUrl,
        ),
      );
    }
    final snap = await buildAndBroadcastSnapshot(
      session,
      created.snapshot.village.id!,
    );
    return (snapshot: snap, memberId: created.memberId, restored: false);
  }
}
