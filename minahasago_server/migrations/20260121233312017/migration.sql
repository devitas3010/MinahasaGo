BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "member_location" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "lat" double precision NOT NULL,
    "lon" double precision NOT NULL,
    "accuracy" double precision,
    "heading" double precision,
    "speed" double precision,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "member_location_group_user_unique_idx" ON "member_location" USING btree ("groupId", "userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tour_group" (
    "id" bigserial PRIMARY KEY,
    "joinCode" text NOT NULL,
    "name" text NOT NULL,
    "leaderUserId" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "tour_group_join_code_unique_idx" ON "tour_group" USING btree ("joinCode");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tour_group_member" (
    "id" bigserial PRIMARY KEY,
    "groupId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "displayName" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL,
    "lastSeenAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "tour_group_member_group_user_unique_idx" ON "tour_group_member" USING btree ("groupId", "userId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "member_location"
    ADD CONSTRAINT "member_location_fk_0"
    FOREIGN KEY("groupId")
    REFERENCES "tour_group"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "tour_group_member"
    ADD CONSTRAINT "tour_group_member_fk_0"
    FOREIGN KEY("groupId")
    REFERENCES "tour_group"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR minahasago
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('minahasago', '20260121233312017', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260121233312017', "timestamp" = now();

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
