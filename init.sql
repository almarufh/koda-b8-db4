-- Table USERS
CREATE TABLE "users" (
    "id" VARCHAR(13) NOT NULL UNIQUE PRIMARY KEY,
    "email" VARCHAR(40) NOT NULL UNIQUE,
    "password" VARCHAR(60) NOT NULL,
    "pin" VARCHAR(6),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    "deleted_at" TIMESTAMP WITH TIME ZONE DEFAULT NULL
);

-- Table USERS_PROFILES
CREATE TABLE "users_profiles" (
    "id" bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "first_name" VARCHAR(20) NOT NULL,
    "last_name" VARCHAR(20) NOT NULL,
    "date_of_birth" DATE NOT NULL,
    "address" TEXT,
    "mother" VARCHAR(40),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Table CHANGE_USERS
CREATE TABLE "change_users" (
    "id" bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "code" VARCHAR(6) NOT NULL,
    "used" BOOLEAN DEFAULT FALSE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    "expired_at" TIMESTAMP WITH TIME ZONE DEFAULT (NOW() + INTERVAL '5 minutes') NOT NULL
);

-- Table CHANGE_LOGS
CREATE TABLE "changes_logs" (
    "id" bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    "id_user" VARCHAR(13) REFERENCES "users"("id") ON DELETE RESTRICT,
    "id_otp" bigint REFERENCES "otp"("id") ON DELETE RESTRICT,
    "change_type" VARCHAR(20) NOT NULL,
    "old_value" TEXT,
    "new_value" TEXT NOT NULL,
    "ip_address" VARCHAR(45),
    "user_agent" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);