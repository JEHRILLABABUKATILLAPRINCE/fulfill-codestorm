BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "village" ADD COLUMN "founderMemberId" bigint;
ALTER TABLE "village" ADD COLUMN "chatEnabled" boolean NOT NULL DEFAULT true;

--
-- MIGRATION VERSION FOR crownquest
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('crownquest', '20261229144847496', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261229144847496', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
