BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "destination_edge" (
    "id" bigserial PRIMARY KEY,
    "fromId" bigint NOT NULL,
    "toId" bigint NOT NULL,
    "distanceKm" double precision NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "destination_edge_unique_from_to" ON "destination_edge" USING btree ("fromId", "toId");
CREATE INDEX "destination_edge_from_idx" ON "destination_edge" USING btree ("fromId");


--
-- MIGRATION VERSION FOR minahasago
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('minahasago', '20260119154111060', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260119154111060', "timestamp" = now();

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
