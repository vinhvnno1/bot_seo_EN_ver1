-- AlterTable
ALTER TABLE "Tool_en" ADD COLUMN     "adPriority" INTEGER NOT NULL DEFAULT 0;

-- CreateIndex
CREATE INDEX "Tool_en_adPriority_idx" ON "Tool_en"("adPriority");
