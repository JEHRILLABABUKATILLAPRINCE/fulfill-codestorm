BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "chat_message" (
    "id" bigserial PRIMARY KEY,
    "villageId" bigint NOT NULL,
    "memberId" bigint NOT NULL,
    "senderName" text NOT NULL,
    "senderPost" text NOT NULL DEFAULT 'Villager'::text,
    "text" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "chat_message_village_idx" ON "chat_message" USING btree ("villageId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "village_member" ADD COLUMN "streakDays" bigint NOT NULL DEFAULT 1;
ALTER TABLE "village_member" ADD COLUMN "bioTag" text NOT NULL DEFAULT 'PCMB Scholar'::text;
--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "chat_message"
    ADD CONSTRAINT "chat_message_fk_0"
    FOREIGN KEY("villageId")
    REFERENCES "village"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR crownquest
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('crownquest', '20261229141958821', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261229141958821', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
