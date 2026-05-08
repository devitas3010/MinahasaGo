BEGIN;

--
-- ACTION DROP TABLE
--
DROP TABLE "tour_group_member" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "group_member" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "userIdentifier" text NOT NULL,
    "role" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL,
    "leftAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "group_member_group_user_unique" ON "group_member" USING btree ("groupId", "userIdentifier");
CREATE INDEX "group_member_group_idx" ON "group_member" USING btree ("groupId");

--
-- ACTION DROP TABLE
--
DROP TABLE "tour_group" CASCADE;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tour_group" (
    "id" bigserial PRIMARY KEY,
    "name" text,
    "joinCode" text NOT NULL,
    "ownerUserIdentifier" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "tour_group_join_code_unique" ON "tour_group" USING btree ("joinCode");


--
-- MIGRATION VERSION FOR minahasago
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('minahasago', '20260125225701350', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260125225701350', "timestamp" = now();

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
