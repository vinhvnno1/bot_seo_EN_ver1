-- AlterTable
ALTER TABLE "ResearchReport" ADD COLUMN "content" TEXT, ADD COLUMN "sections" JSONB;

-- CreateTable
CREATE TABLE "UserReportAccess" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "reportId" TEXT NOT NULL,
    "cost" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "UserReportAccess_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "UserReportAccess_userId_idx" ON "UserReportAccess"("userId");

-- CreateIndex
CREATE INDEX "UserReportAccess_reportId_idx" ON "UserReportAccess"("reportId");

-- CreateIndex
CREATE UNIQUE INDEX "UserReportAccess_userId_reportId_key" ON "UserReportAccess"("userId", "reportId");

-- CreateIndex
CREATE UNIQUE INDEX "WebsiteInsightHistory_toolSlug_snapshotDate_key" ON "WebsiteInsightHistory"("toolSlug", "snapshotDate");

-- AddForeignKey
ALTER TABLE "UserReportAccess" ADD CONSTRAINT "UserReportAccess_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
