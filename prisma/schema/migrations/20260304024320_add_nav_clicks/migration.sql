-- CreateTable
CREATE TABLE "NavClick" (
    "id" TEXT NOT NULL,
    "source" TEXT NOT NULL,
    "path" TEXT NOT NULL,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "sessionId" TEXT,
    "userAgent" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "NavClick_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "NavClick_source_idx" ON "NavClick"("source");

-- CreateIndex
CREATE INDEX "NavClick_createdAt_idx" ON "NavClick"("createdAt");

-- CreateIndex
CREATE INDEX "NavClick_path_idx" ON "NavClick"("path");
