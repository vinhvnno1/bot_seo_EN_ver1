-- CreateTable
CREATE TABLE "AdminSettingsHistory" (
    "id" TEXT NOT NULL,
    "adminId" TEXT,
    "action" TEXT NOT NULL DEFAULT 'UPDATE',
    "changes" JSONB,
    "snapshot" JSONB,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AdminSettingsHistory_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "AdminSettingsHistory_createdAt_idx" ON "AdminSettingsHistory"("createdAt");

-- CreateIndex
CREATE INDEX "AdminSettingsHistory_adminId_idx" ON "AdminSettingsHistory"("adminId");
