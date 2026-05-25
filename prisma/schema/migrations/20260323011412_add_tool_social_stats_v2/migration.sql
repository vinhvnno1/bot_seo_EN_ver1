-- DropIndex
DROP INDEX "Tool_ar_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_cs_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_da_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_de_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_en_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_es_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_fi_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_fil_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_fr_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_he_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_hi_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_id_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_it_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_ja_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_km_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_ko_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_lo_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_ms_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_nl_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_no_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_pl_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_pt_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_ru_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_sv_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_th_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_tr_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_vi_status_isAd_adPriority_idx";

-- DropIndex
DROP INDEX "Tool_zh_status_isAd_adPriority_idx";

-- CreateTable
CREATE TABLE "tool_social_stats" (
    "id" TEXT NOT NULL,
    "tool_slug" TEXT NOT NULL,
    "domain" TEXT NOT NULL,
    "tool_name" TEXT,
    "tool_handle" TEXT,
    "website" TEXT,
    "website_logo" TEXT,
    "what_is_summary" TEXT,
    "data_count" INTEGER NOT NULL DEFAULT 0,
    "related_influencer_count" BIGINT NOT NULL DEFAULT 0,
    "related_video_count" BIGINT NOT NULL DEFAULT 0,
    "average_views" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "average_engagement" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "total_views" BIGINT NOT NULL DEFAULT 0,
    "total_engagement" BIGINT NOT NULL DEFAULT 0,
    "month_visited_count" BIGINT,
    "tiktok_video_count" BIGINT,
    "tiktok_total_views" BIGINT,
    "tiktok_avg_views" DOUBLE PRECISION,
    "tiktok_total_likes" BIGINT,
    "tiktok_total_comments" BIGINT,
    "tiktok_total_shares" BIGINT,
    "youtube_video_count" BIGINT,
    "youtube_total_views" BIGINT,
    "youtube_avg_views" DOUBLE PRECISION,
    "youtube_total_likes" BIGINT,
    "youtube_total_comments" BIGINT,
    "twitter_tweet_count" BIGINT,
    "twitter_total_views" BIGINT,
    "twitter_avg_views" DOUBLE PRECISION,
    "twitter_total_likes" BIGINT,
    "twitter_total_replies" BIGINT,
    "twitter_total_reposts" BIGINT,
    "growth_absolute" BIGINT,
    "growth_rate" DOUBLE PRECISION,
    "avg_visit_duration" INTEGER,
    "pages_per_visit" DOUBLE PRECISION,
    "bounce_rate" DOUBLE PRECISION,
    "top_regions" JSONB,
    "new_videos_last_week" INTEGER,
    "rank" INTEGER,
    "last_synced_at" TIMESTAMP(3),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tool_social_stats_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_social_feeds" (
    "id" TEXT NOT NULL,
    "stat_id" TEXT NOT NULL,
    "platform" TEXT NOT NULL,
    "source_id" TEXT NOT NULL,
    "title" TEXT,
    "description" TEXT,
    "thumbnail_url" TEXT,
    "video_url" TEXT NOT NULL,
    "duration" INTEGER,
    "creator_name" TEXT,
    "creator_handle" TEXT,
    "published_at" TIMESTAMP(3),
    "views" BIGINT NOT NULL DEFAULT 0,
    "likes" BIGINT NOT NULL DEFAULT 0,
    "comments" BIGINT NOT NULL DEFAULT 0,
    "shares" BIGINT NOT NULL DEFAULT 0,
    "quotes" BIGINT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "tool_social_feeds_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "tool_social_stats_tool_slug_key" ON "tool_social_stats"("tool_slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_social_stats_domain_key" ON "tool_social_stats"("domain");

-- CreateIndex
CREATE INDEX "tool_social_stats_total_views_idx" ON "tool_social_stats"("total_views" DESC);

-- CreateIndex
CREATE INDEX "tool_social_stats_total_engagement_idx" ON "tool_social_stats"("total_engagement" DESC);

-- CreateIndex
CREATE INDEX "tool_social_stats_related_video_count_idx" ON "tool_social_stats"("related_video_count" DESC);

-- CreateIndex
CREATE INDEX "tool_social_stats_domain_idx" ON "tool_social_stats"("domain");

-- CreateIndex
CREATE INDEX "tool_social_stats_tool_handle_idx" ON "tool_social_stats"("tool_handle");

-- CreateIndex
CREATE INDEX "tool_social_feeds_platform_idx" ON "tool_social_feeds"("platform");

-- CreateIndex
CREATE INDEX "tool_social_feeds_published_at_idx" ON "tool_social_feeds"("published_at");

-- CreateIndex
CREATE INDEX "tool_social_feeds_views_idx" ON "tool_social_feeds"("views");

-- CreateIndex
CREATE UNIQUE INDEX "tool_social_feeds_stat_id_platform_source_id_key" ON "tool_social_feeds"("stat_id", "platform", "source_id");

-- AddForeignKey
ALTER TABLE "tool_social_feeds" ADD CONSTRAINT "tool_social_feeds_stat_id_fkey" FOREIGN KEY ("stat_id") REFERENCES "tool_social_stats"("id") ON DELETE CASCADE ON UPDATE CASCADE;
