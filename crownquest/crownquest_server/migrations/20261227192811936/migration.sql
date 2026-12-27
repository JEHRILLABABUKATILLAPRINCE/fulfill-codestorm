BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "activity_event" (
    "id" bigserial PRIMARY KEY,
    "villageId" bigint NOT NULL,
    "eventType" text NOT NULL,
    "actorName" text NOT NULL,
    "headline" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "activity_event_village_idx" ON "activity_event" USING btree ("villageId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quest_mission" (
    "id" bigserial PRIMARY KEY,
    "villageId" bigint NOT NULL,
    "memberId" bigint,
    "ownerName" text NOT NULL DEFAULT ''::text,
    "title" text NOT NULL,
    "subjectTag" text NOT NULL DEFAULT 'Core Study'::text,
    "targetMinutes" bigint NOT NULL DEFAULT 30,
    "loggedMinutes" bigint NOT NULL DEFAULT 0,
    "rewardXp" bigint NOT NULL DEFAULT 100,
    "rewardGold" bigint NOT NULL DEFAULT 65,
    "bossDamage" bigint NOT NULL DEFAULT 55,
    "isCommonQuest" boolean NOT NULL DEFAULT false,
    "isCompleted" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "quest_mission_village_idx" ON "quest_mission" USING btree ("villageId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "village" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "inviteCode" text NOT NULL,
    "mode" text NOT NULL DEFAULT 'squad'::text,
    "maxMembers" bigint NOT NULL DEFAULT 10,
    "level" bigint NOT NULL DEFAULT 1,
    "gold" bigint NOT NULL DEFAULT 150,
    "xpTotal" bigint NOT NULL DEFAULT 0,
    "hp" bigint NOT NULL DEFAULT 100,
    "maxHp" bigint NOT NULL DEFAULT 100,
    "bossName" text NOT NULL DEFAULT 'Kaal-Senapati'::text,
    "bossLevel" bigint NOT NULL DEFAULT 1,
    "bossHp" bigint NOT NULL DEFAULT 500,
    "bossMaxHp" bigint NOT NULL DEFAULT 500,
    "darbarLevel" bigint NOT NULL DEFAULT 1,
    "sanctumLevel" bigint NOT NULL DEFAULT 1,
    "treasuryLevel" bigint NOT NULL DEFAULT 1,
    "rampartLevel" bigint NOT NULL DEFAULT 1,
    "barracksLevel" bigint NOT NULL DEFAULT 1,
    "commonQuestTitle" text NOT NULL DEFAULT 'Fortify the Highland Prakara & Repel Kaal-Senapati'::text,
    "commonQuestTargetMins" bigint NOT NULL DEFAULT 300,
    "commonQuestProgressMins" bigint NOT NULL DEFAULT 0,
    "status" text NOT NULL DEFAULT 'active'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastActivityAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "village__inviteCode__unique_idx" ON "village" USING btree ("inviteCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "village_member" (
    "id" bigserial PRIMARY KEY,
    "villageId" bigint NOT NULL,
    "playerName" text NOT NULL,
    "gender" text NOT NULL DEFAULT 'male'::text,
    "avatarCrest" text NOT NULL DEFAULT 'lion'::text,
    "positionRank" bigint NOT NULL DEFAULT 10,
    "royalTitle" text NOT NULL DEFAULT 'Villager'::text,
    "xp" bigint NOT NULL DEFAULT 0,
    "goldContributed" bigint NOT NULL DEFAULT 0,
    "studyMinutes" bigint NOT NULL DEFAULT 0,
    "missionsCompleted" bigint NOT NULL DEFAULT 0,
    "dailyTargetMins" bigint NOT NULL DEFAULT 90,
    "todayStudyMins" bigint NOT NULL DEFAULT 0,
    "dailyBreakBudgetMins" bigint NOT NULL DEFAULT 60,
    "todayBreakMins" bigint NOT NULL DEFAULT 0,
    "hasBurnoutDebuff" boolean NOT NULL DEFAULT false,
    "isFocusingNow" boolean NOT NULL DEFAULT false,
    "currentFocusTask" text NOT NULL DEFAULT ''::text,
    "isDetached" boolean NOT NULL DEFAULT false,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastTaskAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "village_member_village_idx" ON "village_member" USING btree ("villageId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "activity_event"
    ADD CONSTRAINT "activity_event_fk_0"
    FOREIGN KEY("villageId")
    REFERENCES "village"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "quest_mission"
    ADD CONSTRAINT "quest_mission_fk_0"
    FOREIGN KEY("villageId")
    REFERENCES "village"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "village_member"
    ADD CONSTRAINT "village_member_fk_0"
    FOREIGN KEY("villageId")
    REFERENCES "village"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR crownquest
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('crownquest', '20261227192811936', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261227192811936', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
