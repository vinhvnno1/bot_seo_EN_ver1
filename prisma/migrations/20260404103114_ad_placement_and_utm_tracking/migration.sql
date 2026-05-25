-- AlterTable
ALTER TABLE "AdClickLog" ADD COLUMN     "utmCampaign" TEXT,
ADD COLUMN     "utmContent" TEXT,
ADD COLUMN     "utmTerm" TEXT;

-- AlterTable
ALTER TABLE "Campaign" ADD COLUMN     "dailyQuota" INTEGER,
ADD COLUMN     "priorityBid" DOUBLE PRECISION NOT NULL DEFAULT 1;
