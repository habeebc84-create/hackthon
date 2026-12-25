BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "answer_record" (
    "id" bigserial PRIMARY KEY,
    "roomCode" text NOT NULL,
    "nickname" text NOT NULL,
    "questionIndex" bigint NOT NULL,
    "choiceIndex" bigint NOT NULL,
    "correct" boolean NOT NULL,
    "points" bigint NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quiz_player" (
    "id" bigserial PRIMARY KEY,
    "roomCode" text NOT NULL,
    "nickname" text NOT NULL,
    "score" bigint NOT NULL,
    "isHost" boolean NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "quiz_room" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "hostName" text NOT NULL,
    "status" text NOT NULL,
    "currentQuestion" bigint NOT NULL,
    "questionStartedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR livequiz
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('livequiz', '20261224170841848', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224170841848', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
