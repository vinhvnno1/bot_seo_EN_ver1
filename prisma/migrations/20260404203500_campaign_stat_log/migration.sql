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

-- CreateIndex
CREATE INDEX "CampaignStatLog_date_idx" ON "CampaignStatLog"("date");

-- CreateIndex
CREATE UNIQUE INDEX "CampaignStatLog_campaignId_date_key" ON "CampaignStatLog"("campaignId", "date");

-- AddForeignKey
ALTER TABLE "CampaignStatLog" ADD CONSTRAINT "CampaignStatLog_campaignId_fkey" FOREIGN KEY ("campaignId") REFERENCES "Campaign"("id") ON DELETE CASCADE ON UPDATE CASCADE;
