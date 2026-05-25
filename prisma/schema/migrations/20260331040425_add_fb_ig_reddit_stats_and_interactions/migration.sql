-- AlterTable
ALTER TABLE "AdminSettings" ADD COLUMN     "pricingBusiness" DOUBLE PRECISION NOT NULL DEFAULT 0,
ADD COLUMN     "pricingSubmitGPT" DOUBLE PRECISION NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE "tool_social_feeds" ADD COLUMN     "interactions" JSONB;

-- AlterTable
ALTER TABLE "tool_social_stats" ADD COLUMN     "facebook_avg_views" DOUBLE PRECISION,
ADD COLUMN     "facebook_post_count" BIGINT,
ADD COLUMN     "facebook_total_comments" BIGINT,
ADD COLUMN     "facebook_total_likes" BIGINT,
ADD COLUMN     "facebook_total_views" BIGINT,
ADD COLUMN     "instagram_avg_views" DOUBLE PRECISION,
ADD COLUMN     "instagram_post_count" BIGINT,
ADD COLUMN     "instagram_total_comments" BIGINT,
ADD COLUMN     "instagram_total_likes" BIGINT,
ADD COLUMN     "instagram_total_views" BIGINT,
ADD COLUMN     "reddit_avg_views" DOUBLE PRECISION,
ADD COLUMN     "reddit_post_count" BIGINT,
ADD COLUMN     "reddit_total_comments" BIGINT,
ADD COLUMN     "reddit_total_likes" BIGINT,
ADD COLUMN     "reddit_total_views" BIGINT;
