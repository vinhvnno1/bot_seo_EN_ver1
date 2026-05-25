-- CreateTable
CREATE TABLE "PageStatLog" (
    "id" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "date" TEXT NOT NULL,
    "views" INTEGER NOT NULL DEFAULT 0,
    "totalTimeSpent" INTEGER NOT NULL DEFAULT 0,
    "localeStats" JSONB DEFAULT '{}',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "PageStatLog_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "PageStatLog_type_slug_date_key" ON "PageStatLog"("type", "slug", "date");

-- CreateIndex
CREATE INDEX "PageStatLog_type_date_idx" ON "PageStatLog"("type", "date");

-- CreateIndex
CREATE INDEX "PageStatLog_date_idx" ON "PageStatLog"("date");
