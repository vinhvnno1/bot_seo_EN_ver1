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

-- CreateIndex
CREATE INDEX "ResearchReportTranslation_locale_idx" ON "ResearchReportTranslation"("locale");

-- CreateIndex
CREATE UNIQUE INDEX "ResearchReportTranslation_reportId_locale_key" ON "ResearchReportTranslation"("reportId", "locale");

-- AddForeignKey
ALTER TABLE "ResearchReportTranslation" ADD CONSTRAINT "ResearchReportTranslation_reportId_fkey" FOREIGN KEY ("reportId") REFERENCES "ResearchReport"("id") ON DELETE CASCADE ON UPDATE CASCADE;
