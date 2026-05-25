/*
  Warnings:

  - You are about to drop the column `adPlanId` on the `Campaign` table. All the data in the column will be lost.

*/
-- AlterTable
ALTER TABLE "Campaign" DROP COLUMN "adPlanId",
ADD COLUMN     "adPlan" JSONB;

-- CreateTable
CREATE TABLE "CampaignAuditLog" (
    "id" TEXT NOT NULL,
    "campaignId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "fromValue" TEXT,
    "toValue" TEXT,
    "metadata" JSONB,
    "note" TEXT,
    "actorId" TEXT,
    "actorRole" TEXT DEFAULT 'SYSTEM',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CampaignAuditLog_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "CampaignAuditLog_campaignId_idx" ON "CampaignAuditLog"("campaignId");

-- CreateIndex
CREATE INDEX "CampaignAuditLog_createdAt_idx" ON "CampaignAuditLog"("createdAt");

-- CreateIndex
CREATE INDEX "CampaignAuditLog_type_idx" ON "CampaignAuditLog"("type");

-- AddForeignKey
ALTER TABLE "CampaignAuditLog" ADD CONSTRAINT "CampaignAuditLog_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "Campaign"("id") ON DELETE CASCADE ON UPDATE CASCADE;
