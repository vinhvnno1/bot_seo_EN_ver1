/*
  Warnings:

  - The `status` column on the `AINews` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Campaign` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `ContactSubmission` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Review` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Submission` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_ar` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_cs` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_da` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_de` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_en` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_es` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_fi` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_fil` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_fr` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_he` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_hi` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_id` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_it` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_ja` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_km` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_ko` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_lo` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_ms` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_nl` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_no` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_pl` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_pt` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_ru` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_sv` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_th` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_tr` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_vi` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `Tool_zh` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - You are about to drop the column `cost` on the `UserReportAccess` table. All the data in the column will be lost.

*/
-- DropForeignKey
ALTER TABLE "UserReportAccess" DROP CONSTRAINT "UserReportAccess_userId_fkey";

-- AlterTable
ALTER TABLE "AINews" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Campaign" ADD COLUMN     "adPlanId" TEXT,
ADD COLUMN     "basePriceSnapshot" DOUBLE PRECISION NOT NULL DEFAULT 0,
ADD COLUMN     "dailyWeight" INTEGER NOT NULL DEFAULT 0,
ADD COLUMN     "metricType" TEXT NOT NULL DEFAULT 'CPC',
ADD COLUMN     "pacingType" TEXT NOT NULL DEFAULT 'EVEN',
ADD COLUMN     "weightMultiplierSnapshot" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "ContactSubmission" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Review" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'APPROVED';

-- AlterTable
ALTER TABLE "Submission" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_ar" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_cs" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_da" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_de" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_en" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_es" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_fi" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_fil" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_fr" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_he" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_hi" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_id" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_it" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_ja" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_km" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_ko" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_lo" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_ms" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_nl" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_no" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_pl" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_pt" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_ru" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_sv" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_th" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_tr" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_vi" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "Tool_zh" DROP COLUMN "status",
ADD COLUMN     "status" TEXT NOT NULL DEFAULT 'PENDING';

-- AlterTable
ALTER TABLE "UserReportAccess" DROP COLUMN "cost";

-- DropEnum
DROP TYPE "Status";

-- CreateTable
CREATE TABLE "ResearchReportTranslation" (
    "id" TEXT NOT NULL,
    "reportId" TEXT NOT NULL,
    "locale" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "category" TEXT NOT NULL,
    "content" TEXT,
    "isManualOverride" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ResearchReportTranslation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AdPlan" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "metricType" TEXT NOT NULL,
    "basePrice" DOUBLE PRECISION NOT NULL,
    "weightMultiplier" DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AdPlan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AdPlanHistory" (
    "id" TEXT NOT NULL,
    "adPlanId" TEXT NOT NULL,
    "oldData" JSONB NOT NULL,
    "newData" JSONB NOT NULL,
    "updatedBy" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AdPlanHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CampaignDailyStat" (
    "id" TEXT NOT NULL,
    "campaignId" TEXT NOT NULL,
    "date" DATE NOT NULL,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicks" INTEGER NOT NULL DEFAULT 0,
    "spamClicks" INTEGER NOT NULL DEFAULT 0,
    "spent" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "weight" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CampaignDailyStat_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "ResearchReportTranslation_locale_idx" ON "ResearchReportTranslation"("locale");

-- CreateIndex
CREATE UNIQUE INDEX "ResearchReportTranslation_reportId_locale_key" ON "ResearchReportTranslation"("reportId", "locale");

-- CreateIndex
CREATE INDEX "AdPlanHistory_adPlanId_idx" ON "AdPlanHistory"("adPlanId");

-- CreateIndex
CREATE INDEX "CampaignDailyStat_date_idx" ON "CampaignDailyStat"("date");

-- CreateIndex
CREATE UNIQUE INDEX "CampaignDailyStat_campaignId_date_key" ON "CampaignDailyStat"("campaignId", "date");

-- CreateIndex
CREATE INDEX "AINews_status_locale_idx" ON "AINews"("status", "locale");

-- CreateIndex
CREATE INDEX "Campaign_status_idx" ON "Campaign"("status");

-- CreateIndex
CREATE INDEX "Campaign_status_startDate_endDate_toolSlug_idx" ON "Campaign"("status", "startDate", "endDate", "toolSlug");

-- CreateIndex
CREATE INDEX "Review_status_idx" ON "Review"("status");

-- CreateIndex
CREATE INDEX "Submission_status_idx" ON "Submission"("status");

-- CreateIndex
CREATE INDEX "Tool_status_idx" ON "Tool"("status");

-- CreateIndex
CREATE INDEX "Tool_ar_status_averageRating_idx" ON "Tool_ar"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_ar_status_created_at_db_idx" ON "Tool_ar"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_ar_status_idx" ON "Tool_ar"("status");

-- CreateIndex
CREATE INDEX "Tool_ar_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_ar"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_ar_status_monthlyVisits_idx" ON "Tool_ar"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_ar_status_viewCount_idx" ON "Tool_ar"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_cs_status_averageRating_idx" ON "Tool_cs"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_cs_status_created_at_db_idx" ON "Tool_cs"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_cs_status_idx" ON "Tool_cs"("status");

-- CreateIndex
CREATE INDEX "Tool_cs_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_cs"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_cs_status_monthlyVisits_idx" ON "Tool_cs"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_cs_status_viewCount_idx" ON "Tool_cs"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_da_status_averageRating_idx" ON "Tool_da"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_da_status_created_at_db_idx" ON "Tool_da"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_da_status_idx" ON "Tool_da"("status");

-- CreateIndex
CREATE INDEX "Tool_da_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_da"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_da_status_monthlyVisits_idx" ON "Tool_da"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_da_status_viewCount_idx" ON "Tool_da"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_de_status_averageRating_idx" ON "Tool_de"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_de_status_created_at_db_idx" ON "Tool_de"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_de_status_idx" ON "Tool_de"("status");

-- CreateIndex
CREATE INDEX "Tool_de_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_de"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_de_status_monthlyVisits_idx" ON "Tool_de"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_de_status_viewCount_idx" ON "Tool_de"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_en_status_averageRating_idx" ON "Tool_en"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_en_status_created_at_db_idx" ON "Tool_en"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_en_status_idx" ON "Tool_en"("status");

-- CreateIndex
CREATE INDEX "Tool_en_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_en"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_en_status_monthlyVisits_idx" ON "Tool_en"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_en_status_viewCount_idx" ON "Tool_en"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_es_status_averageRating_idx" ON "Tool_es"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_es_status_created_at_db_idx" ON "Tool_es"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_es_status_idx" ON "Tool_es"("status");

-- CreateIndex
CREATE INDEX "Tool_es_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_es"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_es_status_monthlyVisits_idx" ON "Tool_es"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_es_status_viewCount_idx" ON "Tool_es"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_fi_status_averageRating_idx" ON "Tool_fi"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_fi_status_created_at_db_idx" ON "Tool_fi"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_fi_status_idx" ON "Tool_fi"("status");

-- CreateIndex
CREATE INDEX "Tool_fi_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_fi"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_fi_status_monthlyVisits_idx" ON "Tool_fi"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_fi_status_viewCount_idx" ON "Tool_fi"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_fil_status_averageRating_idx" ON "Tool_fil"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_fil_status_created_at_db_idx" ON "Tool_fil"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_fil_status_idx" ON "Tool_fil"("status");

-- CreateIndex
CREATE INDEX "Tool_fil_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_fil"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_fil_status_monthlyVisits_idx" ON "Tool_fil"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_fil_status_viewCount_idx" ON "Tool_fil"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_fr_status_averageRating_idx" ON "Tool_fr"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_fr_status_created_at_db_idx" ON "Tool_fr"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_fr_status_idx" ON "Tool_fr"("status");

-- CreateIndex
CREATE INDEX "Tool_fr_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_fr"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_fr_status_monthlyVisits_idx" ON "Tool_fr"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_fr_status_viewCount_idx" ON "Tool_fr"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_he_status_averageRating_idx" ON "Tool_he"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_he_status_created_at_db_idx" ON "Tool_he"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_he_status_idx" ON "Tool_he"("status");

-- CreateIndex
CREATE INDEX "Tool_he_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_he"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_he_status_monthlyVisits_idx" ON "Tool_he"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_he_status_viewCount_idx" ON "Tool_he"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_hi_status_averageRating_idx" ON "Tool_hi"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_hi_status_created_at_db_idx" ON "Tool_hi"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_hi_status_idx" ON "Tool_hi"("status");

-- CreateIndex
CREATE INDEX "Tool_hi_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_hi"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_hi_status_monthlyVisits_idx" ON "Tool_hi"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_hi_status_viewCount_idx" ON "Tool_hi"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_id_status_averageRating_idx" ON "Tool_id"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_id_status_created_at_db_idx" ON "Tool_id"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_id_status_idx" ON "Tool_id"("status");

-- CreateIndex
CREATE INDEX "Tool_id_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_id"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_id_status_monthlyVisits_idx" ON "Tool_id"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_id_status_viewCount_idx" ON "Tool_id"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_it_status_averageRating_idx" ON "Tool_it"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_it_status_created_at_db_idx" ON "Tool_it"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_it_status_idx" ON "Tool_it"("status");

-- CreateIndex
CREATE INDEX "Tool_it_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_it"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_it_status_monthlyVisits_idx" ON "Tool_it"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_it_status_viewCount_idx" ON "Tool_it"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_ja_status_averageRating_idx" ON "Tool_ja"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_ja_status_created_at_db_idx" ON "Tool_ja"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_ja_status_idx" ON "Tool_ja"("status");

-- CreateIndex
CREATE INDEX "Tool_ja_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_ja"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_ja_status_monthlyVisits_idx" ON "Tool_ja"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_ja_status_viewCount_idx" ON "Tool_ja"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_km_status_averageRating_idx" ON "Tool_km"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_km_status_created_at_db_idx" ON "Tool_km"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_km_status_idx" ON "Tool_km"("status");

-- CreateIndex
CREATE INDEX "Tool_km_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_km"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_km_status_monthlyVisits_idx" ON "Tool_km"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_km_status_viewCount_idx" ON "Tool_km"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_ko_status_averageRating_idx" ON "Tool_ko"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_ko_status_created_at_db_idx" ON "Tool_ko"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_ko_status_idx" ON "Tool_ko"("status");

-- CreateIndex
CREATE INDEX "Tool_ko_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_ko"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_ko_status_monthlyVisits_idx" ON "Tool_ko"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_ko_status_viewCount_idx" ON "Tool_ko"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_lo_status_averageRating_idx" ON "Tool_lo"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_lo_status_created_at_db_idx" ON "Tool_lo"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_lo_status_idx" ON "Tool_lo"("status");

-- CreateIndex
CREATE INDEX "Tool_lo_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_lo"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_lo_status_monthlyVisits_idx" ON "Tool_lo"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_lo_status_viewCount_idx" ON "Tool_lo"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_ms_status_averageRating_idx" ON "Tool_ms"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_ms_status_created_at_db_idx" ON "Tool_ms"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_ms_status_idx" ON "Tool_ms"("status");

-- CreateIndex
CREATE INDEX "Tool_ms_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_ms"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_ms_status_monthlyVisits_idx" ON "Tool_ms"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_ms_status_viewCount_idx" ON "Tool_ms"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_nl_status_averageRating_idx" ON "Tool_nl"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_nl_status_created_at_db_idx" ON "Tool_nl"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_nl_status_idx" ON "Tool_nl"("status");

-- CreateIndex
CREATE INDEX "Tool_nl_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_nl"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_nl_status_monthlyVisits_idx" ON "Tool_nl"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_nl_status_viewCount_idx" ON "Tool_nl"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_no_status_averageRating_idx" ON "Tool_no"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_no_status_created_at_db_idx" ON "Tool_no"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_no_status_idx" ON "Tool_no"("status");

-- CreateIndex
CREATE INDEX "Tool_no_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_no"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_no_status_monthlyVisits_idx" ON "Tool_no"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_no_status_viewCount_idx" ON "Tool_no"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_pl_status_averageRating_idx" ON "Tool_pl"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_pl_status_created_at_db_idx" ON "Tool_pl"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_pl_status_idx" ON "Tool_pl"("status");

-- CreateIndex
CREATE INDEX "Tool_pl_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_pl"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_pl_status_monthlyVisits_idx" ON "Tool_pl"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_pl_status_viewCount_idx" ON "Tool_pl"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_pt_status_averageRating_idx" ON "Tool_pt"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_pt_status_created_at_db_idx" ON "Tool_pt"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_pt_status_idx" ON "Tool_pt"("status");

-- CreateIndex
CREATE INDEX "Tool_pt_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_pt"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_pt_status_monthlyVisits_idx" ON "Tool_pt"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_pt_status_viewCount_idx" ON "Tool_pt"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_ru_status_averageRating_idx" ON "Tool_ru"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_ru_status_created_at_db_idx" ON "Tool_ru"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_ru_status_idx" ON "Tool_ru"("status");

-- CreateIndex
CREATE INDEX "Tool_ru_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_ru"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_ru_status_monthlyVisits_idx" ON "Tool_ru"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_ru_status_viewCount_idx" ON "Tool_ru"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_sv_status_averageRating_idx" ON "Tool_sv"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_sv_status_created_at_db_idx" ON "Tool_sv"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_sv_status_idx" ON "Tool_sv"("status");

-- CreateIndex
CREATE INDEX "Tool_sv_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_sv"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_sv_status_monthlyVisits_idx" ON "Tool_sv"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_sv_status_viewCount_idx" ON "Tool_sv"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_th_status_averageRating_idx" ON "Tool_th"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_th_status_created_at_db_idx" ON "Tool_th"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_th_status_idx" ON "Tool_th"("status");

-- CreateIndex
CREATE INDEX "Tool_th_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_th"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_th_status_monthlyVisits_idx" ON "Tool_th"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_th_status_viewCount_idx" ON "Tool_th"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_tr_status_averageRating_idx" ON "Tool_tr"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_tr_status_created_at_db_idx" ON "Tool_tr"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_tr_status_idx" ON "Tool_tr"("status");

-- CreateIndex
CREATE INDEX "Tool_tr_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_tr"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_tr_status_monthlyVisits_idx" ON "Tool_tr"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_tr_status_viewCount_idx" ON "Tool_tr"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_vi_status_averageRating_idx" ON "Tool_vi"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_vi_status_created_at_db_idx" ON "Tool_vi"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_vi_status_idx" ON "Tool_vi"("status");

-- CreateIndex
CREATE INDEX "Tool_vi_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_vi"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_vi_status_monthlyVisits_idx" ON "Tool_vi"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_vi_status_viewCount_idx" ON "Tool_vi"("status", "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_zh_status_averageRating_idx" ON "Tool_zh"("status", "averageRating" DESC);

-- CreateIndex
CREATE INDEX "Tool_zh_status_created_at_db_idx" ON "Tool_zh"("status", "created_at_db" DESC);

-- CreateIndex
CREATE INDEX "Tool_zh_status_idx" ON "Tool_zh"("status");

-- CreateIndex
CREATE INDEX "Tool_zh_status_isAd_adPriority_isFeatured_viewCount_idx" ON "Tool_zh"("status", "isAd" DESC, "adPriority" DESC, "isFeatured" DESC, "viewCount" DESC);

-- CreateIndex
CREATE INDEX "Tool_zh_status_monthlyVisits_idx" ON "Tool_zh"("status", "monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "Tool_zh_status_viewCount_idx" ON "Tool_zh"("status", "viewCount" DESC);

-- AddForeignKey
ALTER TABLE "ResearchReportTranslation" ADD CONSTRAINT "ResearchReportTranslation_reportId_fkey" FOREIGN KEY ("reportId") REFERENCES "ResearchReport"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AdPlanHistory" ADD CONSTRAINT "AdPlanHistory_adPlanId_fkey" FOREIGN KEY ("adPlanId") REFERENCES "AdPlan"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "CampaignDailyStat" ADD CONSTRAINT "CampaignDailyStat_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "Campaign"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "UserReportAccess" ADD CONSTRAINT "UserReportAccess_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
