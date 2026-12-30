BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "village_member" ADD COLUMN "googleSub" text;
ALTER TABLE "village_member" ADD COLUMN "email" text;
ALTER TABLE "village_member" ADD COLUMN "avatarUrl" text;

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
