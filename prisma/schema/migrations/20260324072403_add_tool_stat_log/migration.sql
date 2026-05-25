-- CreateTable
CREATE TABLE "ToolStatLog" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "date" TEXT NOT NULL,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "ToolStatLog_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "ToolStatLog_toolId_idx" ON "ToolStatLog"("toolId");

-- CreateIndex
CREATE INDEX "ToolStatLog_date_idx" ON "ToolStatLog"("date");

-- CreateIndex
CREATE UNIQUE INDEX "ToolStatLog_toolId_date_key" ON "ToolStatLog"("toolId", "date");
