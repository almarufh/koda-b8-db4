CREATE TABLE "users" (
    "id" bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "first_name" VARCHAR(40) NOT NULL,
    "last_name" VARCHAR(40) NOT NULL,
    "age" integer
    "createdAT" TIMESTAMP DEFAULT NOW();
);

SELECT * FROM "users";

INSERT INTO "users" ("first_name", "last_name", "age") VALUES
('Bildan', 'Jauhary', 18);

INSERT INTO "users" ("first_name", "last_name") VALUES
('almaruf', 'hidayat');


CREATE TABLE "auth_users" (
    "id" bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "id_user" bigint REFERENCES "users"("id"),
    "hp" int NOT NULL,
    "email" VARCHAR(40) NOT NULL,
    "password" VARCHAR(70) NOT NULL
);

INSERT INTO "auth_users" ("id_user", "hp", )

CREATE TABLE "change_users" (
    "id" bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "id_users" bigint  REFERENCES "users"("id"),
    "otp" integer NOT NULL,
    "expired" boolean DEFAULT false,
    "used" boolean DEFAULT false,
    "createdAT" TIMESTAMP DEFAULT NOW()
);

CREATE TABLE "change_logs" (
    "id" bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "id_users" bigint REFERENCES "users"("id"),
    "id_change" bigint REFERENCES "change_users"("id"),
    "type"  varchar(40) NOT NULL,
    "before"  varchar(40) NOT NULL,
    "after"  varchar(40) NOT NULL,
    "succes" boolean DEFAULT false,
    "createdAT" TIMESTAMP DEFAULT NOW()
);


-- DROP TABLE users;
-- DROP TABLE auth_users;
-- DROP TABLE change_logs;
-- DROP TABLE change_users;