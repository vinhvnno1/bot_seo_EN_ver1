/*
  Warnings:

  - You are about to drop the column `adLink` on the `Campaign` table. All the data in the column will be lost.
  - You are about to drop the column `stats` on the `Campaign` table. All the data in the column will be lost.

*/
-- Alter Campaign table columns to TEXT to remove enums
ALTER TABLE "Campaign" ALTER COLUMN "status" DROP DEFAULT;
ALTER TABLE "Campaign" ALTER COLUMN "status" TYPE TEXT USING "status"::text;
ALTER TABLE "Campaign" ALTER COLUMN "type" DROP DEFAULT;
ALTER TABLE "Campaign" ALTER COLUMN "type" TYPE TEXT USING "type"::text;
DROP TYPE IF EXISTS "CampaignStatus" CASCADE;
DROP TYPE IF EXISTS "CampaignType" CASCADE;


-- CreateTable (no new enum values used as defaults here - safe to do in same txn)
CREATE TABLE "AdvertisePlan" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "price" DOUBLE PRECISION NOT NULL,
    "currency" TEXT NOT NULL DEFAULT 'USD',
    "clickTarget" INTEGER,
    "description" TEXT,
    "features" JSONB,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "sortOrder" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AdvertisePlan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CampaignEvent" (
    "id" TEXT NOT NULL,
    "campaignId" TEXT NOT NULL,
    "eventType" TEXT NOT NULL,
    "placement" TEXT NOT NULL,
    "sessionId" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CampaignEvent_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "AdvertisePlan_isActive_idx" ON "AdvertisePlan"("isActive");

-- CreateIndex
CREATE INDEX "AdvertisePlan_sortOrder_idx" ON "AdvertisePlan"("sortOrder");

-- CreateIndex
CREATE INDEX "CampaignEvent_campaignId_idx" ON "CampaignEvent"("campaignId");

-- CreateIndex
CREATE INDEX "CampaignEvent_eventType_idx" ON "CampaignEvent"("eventType");

-- CreateIndex
CREATE INDEX "CampaignEvent_placement_idx" ON "CampaignEvent"("placement");

-- CreateIndex
CREATE INDEX "CampaignEvent_createdAt_idx" ON "CampaignEvent"("createdAt");

-- AddForeignKey
ALTER TABLE "CampaignEvent" ADD CONSTRAINT "CampaignEvent_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "Campaign"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AlterTable (Campaign): drop old cols, add new cols
-- NOTE: SET DEFAULT 'PENDING' is in a separate statement AFTER enum values are committed above
ALTER TABLE "Campaign" DROP COLUMN IF EXISTS "adLink",
DROP COLUMN IF EXISTS "stats",
ADD COLUMN IF NOT EXISTS "clicks" INTEGER NOT NULL DEFAULT 0,
ADD COLUMN IF NOT EXISTS "impressions" INTEGER NOT NULL DEFAULT 0,
ADD COLUMN IF NOT EXISTS "landingUrl" TEXT,
ADD COLUMN IF NOT EXISTS "locale" TEXT NOT NULL DEFAULT 'en',
ADD COLUMN IF NOT EXISTS "maxClicks" INTEGER,
ADD COLUMN IF NOT EXISTS "planId" TEXT,
ADD COLUMN IF NOT EXISTS "rejectionReason" TEXT,
ADD COLUMN IF NOT EXISTS "submissionId" TEXT,
ADD COLUMN IF NOT EXISTS "toolSlug" TEXT;

-- Make toolId optional
ALTER TABLE "Campaign" ALTER COLUMN "toolId" DROP NOT NULL;

-- Set PENDING as the new default (safe after enum values committed above)
ALTER TABLE "Campaign" ALTER COLUMN "status" SET DEFAULT 'PENDING';

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Campaign_toolSlug_idx" ON "Campaign"("toolSlug");

-- CreateIndex
CREATE INDEX IF NOT EXISTS "Campaign_status_startDate_endDate_toolSlug_idx" ON "Campaign"("status", "startDate", "endDate", "toolSlug");
