-- Migration: add_user_favorite_slug
-- Adds a locale-agnostic UserFavorite table keyed by (userId, toolSlug).
-- Replaces the old locale-specific _UserFavorites_<locale> junction tables
-- (which were already dropped in a previous migration).

CREATE TABLE IF NOT EXISTS "UserFavorite" (
    "id"        TEXT NOT NULL,
    "userId"    TEXT NOT NULL,
    "toolSlug"  TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "UserFavorite_pkey" PRIMARY KEY ("id")
);

-- Unique constraint: one favorite row per user+slug (locale-agnostic)
CREATE UNIQUE INDEX IF NOT EXISTS "UserFavorite_userId_toolSlug_key"
    ON "UserFavorite"("userId", "toolSlug");

-- Index for fast per-user lookups
CREATE INDEX IF NOT EXISTS "UserFavorite_userId_idx"
    ON "UserFavorite"("userId");

-- Index for per-tool lookup (e.g. count favorites per tool)
CREATE INDEX IF NOT EXISTS "UserFavorite_toolSlug_idx"
    ON "UserFavorite"("toolSlug");

-- Foreign key: cascade delete when the user is deleted
ALTER TABLE "UserFavorite"
    ADD CONSTRAINT "UserFavorite_userId_fkey"
    FOREIGN KEY ("userId")
    REFERENCES "User"("id")
    ON DELETE CASCADE
    ON UPDATE CASCADE;
