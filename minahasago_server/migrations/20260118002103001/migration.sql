BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "destination" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "description" text,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "district" text,
    "category" text,
    "source" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "destination_location_idx" ON "destination" USING btree ("latitude", "longitude");


--
-- MIGRATION VERSION FOR minahasago
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('minahasago', '20260118002103001', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260118002103001', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20251208110333922-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110333922-v3-0-0', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20260109031533194', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260109031533194', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20251208110412389-v3-0-0', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20251208110412389-v3-0-0', "timestamp" = now();


COMMIT;
