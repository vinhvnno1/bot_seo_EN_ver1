-- Sync migration: These columns already exist in the database.
-- This migration is created to synchronize the migration history with the actual DB state.
-- No destructive changes.

-- AlterTable (already applied manually)
ALTER TABLE "tool_social_feeds" ADD COLUMN IF NOT EXISTS "interactions" JSONB;
ALTER TABLE "tool_social_feeds" ADD COLUMN IF NOT EXISTS "metatags" JSONB;
