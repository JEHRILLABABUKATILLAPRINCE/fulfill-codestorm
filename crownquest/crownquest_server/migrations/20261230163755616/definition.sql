BEGIN;

--
-- Class ActivityEvent as table activity_event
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
-- Class ChatMessage as table chat_message
--
CREATE TABLE "chat_message" (
    "id" bigserial PRIMARY KEY,
    "villageId" bigint NOT NULL,
    "memberId" bigint NOT NULL,
    "senderName" text NOT NULL,
    "senderPost" text NOT NULL DEFAULT 'Villager'::text,
    "text" text NOT NULL,
    "mediaType" text NOT NULL DEFAULT 'none'::text,
    "mediaData" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "chat_message_village_idx" ON "chat_message" USING btree ("villageId");

--
-- Class QuestMission as table quest_mission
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
-- Class Village as table village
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
    "founderMemberId" bigint,
    "chatEnabled" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastActivityAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "village__inviteCode__unique_idx" ON "village" USING btree ("inviteCode");

--
-- Class VillageMember as table village_member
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
    "streakDays" bigint NOT NULL DEFAULT 1,
    "bioTag" text NOT NULL DEFAULT 'PCMB Scholar'::text,
    "auraElement" text NOT NULL DEFAULT 'fire'::text,
    "googleSub" text,
    "email" text,
    "avatarUrl" text,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastTaskAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "village_member_village_idx" ON "village_member" USING btree ("villageId");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Foreign relations for "activity_event" table
--
ALTER TABLE ONLY "activity_event"
    ADD CONSTRAINT "activity_event_fk_0"
    FOREIGN KEY("villageId")
    REFERENCES "village"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "chat_message" table
--
ALTER TABLE ONLY "chat_message"
    ADD CONSTRAINT "chat_message_fk_0"
    FOREIGN KEY("villageId")
    REFERENCES "village"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "quest_mission" table
--
ALTER TABLE ONLY "quest_mission"
    ADD CONSTRAINT "quest_mission_fk_0"
    FOREIGN KEY("villageId")
    REFERENCES "village"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "village_member" table
--
ALTER TABLE ONLY "village_member"
    ADD CONSTRAINT "village_member_fk_0"
    FOREIGN KEY("villageId")
    REFERENCES "village"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR crownquest
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('crownquest', '20261230163755616', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261230163755616', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
