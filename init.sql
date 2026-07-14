CREATE TABLE "users" (
    "id" bigint GENERATED ALWAYS AS IDENTITY,
    "first_name" VARCHAR(40) NOT NULL,
    "last_name" VARCHAR(40) NOT NULL,
    "age" integer
);

ALTER TABLE  users ADD COLUMN "createdAT" TIMESTAMP DEFAULT NOW();

INSERT INTO "users" ("first_name", "last_name", "age") VALUES
('Bildan', 'Jauhary', 18);

INSERT INTO "users" ("first_name", "last_name") VALUES
('almaruf', 'hidayat');

SELECT * FROM "users";

CREATE TABLE "auth_users" (
    "id" bigint GENERATED ALWAYS AS IDENTITY,
    "id_user" bigint NOT NULL,
    "hp" int NOT NULL,
    "email" VARCHAR(40) NOT NULL,
    "password" VARCHAR(70) NOT NULL
);

CREATE TABLE "change_users" (
    "id" bigint GENERATED ALWAYS AS IDENTITY,
    "id_users" bigint NOT NULL,
    "otp" integer NOT NULL,
    "expired" boolean DEFAULT false,
    "used" boolean DEFAULT false,
    "createdAT" TIMESTAMP DEFAULT NOW()
);

CREATE TABLE "change_logs" (
    "id" bigint GENERATED ALWAYS AS IDENTITY,
    "id_users" bigint NOT NULL,
    "id_change" bigint NOT NULL,
    "type"  varchar(40) NOT NULL,
    "before"  varchar(40) NOT NULL,
    "after"  varchar(40) NOT NULL,
    "succes" boolean DEFAULT false,
    "createdAT" TIMESTAMP DEFAULT NOW()
);