-- Missing Migration Auto-Generated

CREATE TYPE "ToolImportStatus" AS ENUM ('PENDING', 'VALIDATING', 'VALIDATED', 'IMPORTING', 'DONE', 'ERROR');

CREATE TABLE "ToolImportFile" (
    "id" TEXT NOT NULL,
    "filename" TEXT NOT NULL,
    "storedPath" TEXT NOT NULL,
    "uploadedBy" TEXT NOT NULL,
    "status" "ToolImportStatus" NOT NULL DEFAULT 'PENDING',
    "totalRows" INTEGER,
    "validRows" INTEGER,
    "invalidRows" INTEGER,
    "importedCount" INTEGER,
    "failedCount" INTEGER,
    "validationErrors" JSONB,
    "importErrors" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "ToolImportFile_pkey" PRIMARY KEY ("id")
);

CREATE INDEX "ToolImportFile_uploadedBy_idx" ON "ToolImportFile"("uploadedBy");

CREATE INDEX "ToolImportFile_status_idx" ON "ToolImportFile"("status");

CREATE INDEX "ToolImportFile_createdAt_idx" ON "ToolImportFile"("createdAt");