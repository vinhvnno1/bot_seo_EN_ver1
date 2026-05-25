-- AlterTable
ALTER TABLE "tool_social_feeds" ADD COLUMN     "collects" BIGINT;

-- AlterTable
ALTER TABLE "tool_social_stats" ADD COLUMN     "tiktok_total_collects" BIGINT,
ADD COLUMN     "twitter_total_quotes" BIGINT;
