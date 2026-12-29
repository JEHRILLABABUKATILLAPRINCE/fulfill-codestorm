BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "chat_message" ADD COLUMN "mediaType" text NOT NULL DEFAULT 'none'::text;
ALTER TABLE "chat_message" ADD COLUMN "mediaData" text;

--
-- MIGRATION VERSION FOR crownquest
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('crownquest', '20261229143856213', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261229143856213', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
