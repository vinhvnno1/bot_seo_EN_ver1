-- AlterTable
ALTER TABLE "ToolAnalyticsData" ADD COLUMN     "desktopVsMobile" JSONB,
ADD COLUMN     "growthMetrics" JSONB,
ADD COLUMN     "similarSites" JSONB,
ADD COLUMN     "yearFounded" TEXT;
