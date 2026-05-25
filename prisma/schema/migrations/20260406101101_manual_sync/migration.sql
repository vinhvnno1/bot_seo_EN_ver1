/*
  Warnings:

  - You are about to drop the column `userId` on the `WebsiteInsight` table. All the data in the column will be lost.
  - You are about to drop the `LeaderboardSnapshot_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `LeaderboardSnapshot_zh` table. If the table is not empty, all the data it contains will be lost.
  - A unique constraint covering the columns `[domain]` on the table `WebsiteInsight` will be added. If there are existing duplicate values, this will fail.

*/
-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_ar" DROP CONSTRAINT "LeaderboardSnapshot_ar_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_cs" DROP CONSTRAINT "LeaderboardSnapshot_cs_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_da" DROP CONSTRAINT "LeaderboardSnapshot_da_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_de" DROP CONSTRAINT "LeaderboardSnapshot_de_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_en" DROP CONSTRAINT "LeaderboardSnapshot_en_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_es" DROP CONSTRAINT "LeaderboardSnapshot_es_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_fi" DROP CONSTRAINT "LeaderboardSnapshot_fi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_fil" DROP CONSTRAINT "LeaderboardSnapshot_fil_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_fr" DROP CONSTRAINT "LeaderboardSnapshot_fr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_he" DROP CONSTRAINT "LeaderboardSnapshot_he_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_hi" DROP CONSTRAINT "LeaderboardSnapshot_hi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_id" DROP CONSTRAINT "LeaderboardSnapshot_id_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_it" DROP CONSTRAINT "LeaderboardSnapshot_it_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_ja" DROP CONSTRAINT "LeaderboardSnapshot_ja_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_km" DROP CONSTRAINT "LeaderboardSnapshot_km_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_ko" DROP CONSTRAINT "LeaderboardSnapshot_ko_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_lo" DROP CONSTRAINT "LeaderboardSnapshot_lo_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_ms" DROP CONSTRAINT "LeaderboardSnapshot_ms_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_nl" DROP CONSTRAINT "LeaderboardSnapshot_nl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_no" DROP CONSTRAINT "LeaderboardSnapshot_no_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_pl" DROP CONSTRAINT "LeaderboardSnapshot_pl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_pt" DROP CONSTRAINT "LeaderboardSnapshot_pt_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_ru" DROP CONSTRAINT "LeaderboardSnapshot_ru_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_sv" DROP CONSTRAINT "LeaderboardSnapshot_sv_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_th" DROP CONSTRAINT "LeaderboardSnapshot_th_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_tr" DROP CONSTRAINT "LeaderboardSnapshot_tr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_vi" DROP CONSTRAINT "LeaderboardSnapshot_vi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "LeaderboardSnapshot_zh" DROP CONSTRAINT "LeaderboardSnapshot_zh_toolId_fkey";

-- DropForeignKey
ALTER TABLE "WebsiteInsight" DROP CONSTRAINT "WebsiteInsight_userId_fkey";

-- DropIndex
DROP INDEX "WebsiteInsight_userId_idx";

-- AlterTable
ALTER TABLE "AdClickLog" ADD COLUMN     "utmCampaign" TEXT,
ADD COLUMN     "utmContent" TEXT,
ADD COLUMN     "utmTerm" TEXT;

-- AlterTable
ALTER TABLE "Campaign" ADD COLUMN     "budgetAlertSent" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN     "dailyQuota" INTEGER,
ADD COLUMN     "fraudClickDailyLimit" INTEGER,
ADD COLUMN     "notifyOnLowBudget" BOOLEAN NOT NULL DEFAULT true,
ADD COLUMN     "priorityBid" DOUBLE PRECISION NOT NULL DEFAULT 1.0;

-- AlterTable
ALTER TABLE "WebsiteInsight" DROP COLUMN "userId",
ADD COLUMN     "toolSlug" TEXT;

-- DropTable
DROP TABLE "LeaderboardSnapshot_ar";

-- DropTable
DROP TABLE "LeaderboardSnapshot_cs";

-- DropTable
DROP TABLE "LeaderboardSnapshot_da";

-- DropTable
DROP TABLE "LeaderboardSnapshot_de";

-- DropTable
DROP TABLE "LeaderboardSnapshot_en";

-- DropTable
DROP TABLE "LeaderboardSnapshot_es";

-- DropTable
DROP TABLE "LeaderboardSnapshot_fi";

-- DropTable
DROP TABLE "LeaderboardSnapshot_fil";

-- DropTable
DROP TABLE "LeaderboardSnapshot_fr";

-- DropTable
DROP TABLE "LeaderboardSnapshot_he";

-- DropTable
DROP TABLE "LeaderboardSnapshot_hi";

-- DropTable
DROP TABLE "LeaderboardSnapshot_id";

-- DropTable
DROP TABLE "LeaderboardSnapshot_it";

-- DropTable
DROP TABLE "LeaderboardSnapshot_ja";

-- DropTable
DROP TABLE "LeaderboardSnapshot_km";

-- DropTable
DROP TABLE "LeaderboardSnapshot_ko";

-- DropTable
DROP TABLE "LeaderboardSnapshot_lo";

-- DropTable
DROP TABLE "LeaderboardSnapshot_ms";

-- DropTable
DROP TABLE "LeaderboardSnapshot_nl";

-- DropTable
DROP TABLE "LeaderboardSnapshot_no";

-- DropTable
DROP TABLE "LeaderboardSnapshot_pl";

-- DropTable
DROP TABLE "LeaderboardSnapshot_pt";

-- DropTable
DROP TABLE "LeaderboardSnapshot_ru";

-- DropTable
DROP TABLE "LeaderboardSnapshot_sv";

-- DropTable
DROP TABLE "LeaderboardSnapshot_th";

-- DropTable
DROP TABLE "LeaderboardSnapshot_tr";

-- DropTable
DROP TABLE "LeaderboardSnapshot_vi";

-- DropTable
DROP TABLE "LeaderboardSnapshot_zh";

-- CreateTable
CREATE TABLE "CampaignStatLog" (
    "id" TEXT NOT NULL,
    "campaignId" TEXT NOT NULL,
    "date" DATE NOT NULL,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicks" INTEGER NOT NULL DEFAULT 0,
    "spent" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CampaignStatLog_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "WebsiteInsightHistory" (
    "id" TEXT NOT NULL,
    "insightId" TEXT,
    "toolSlug" TEXT,
    "rank" INTEGER,
    "monthlyTraffic" INTEGER,
    "upvoteCount" INTEGER DEFAULT 0,
    "viewCount" INTEGER DEFAULT 0,
    "bounceRate" DOUBLE PRECISION,
    "avgDuration" INTEGER,
    "snapshotDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "WebsiteInsightHistory_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "CampaignStatLog_date_idx" ON "CampaignStatLog"("date");

-- CreateIndex
CREATE UNIQUE INDEX "CampaignStatLog_campaignId_date_key" ON "CampaignStatLog"("campaignId", "date");

-- CreateIndex
CREATE INDEX "WebsiteInsightHistory_insightId_idx" ON "WebsiteInsightHistory"("insightId");

-- CreateIndex
CREATE INDEX "WebsiteInsightHistory_toolSlug_idx" ON "WebsiteInsightHistory"("toolSlug");

-- CreateIndex
CREATE INDEX "WebsiteInsightHistory_snapshotDate_idx" ON "WebsiteInsightHistory"("snapshotDate");

-- CreateIndex
CREATE UNIQUE INDEX "WebsiteInsight_domain_key" ON "WebsiteInsight"("domain");

-- CreateIndex
CREATE INDEX "WebsiteInsight_toolSlug_idx" ON "WebsiteInsight"("toolSlug");

-- AddForeignKey
ALTER TABLE "CampaignStatLog" ADD CONSTRAINT "CampaignStatLog_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "Campaign"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "WebsiteInsightHistory" ADD CONSTRAINT "WebsiteInsightHistory_insightId_fkey" FOREIGN KEY ("insightId") REFERENCES "WebsiteInsight"("id") ON DELETE CASCADE ON UPDATE CASCADE;
