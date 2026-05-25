-- AlterEnum
ALTER TYPE "OrderType" ADD VALUE 'ADVERTISE';

-- AlterTable
ALTER TABLE "AdPlan" ALTER COLUMN "basePrice" SET DEFAULT 0;

-- AlterTable
ALTER TABLE "Campaign" ADD COLUMN "remaining" INTEGER NOT NULL DEFAULT 0;

-- CreateIndex
CREATE UNIQUE INDEX "Order_stripeId_key" ON "Order"("stripeId");

-- AlterTable
ALTER TABLE "ToolStatLog" ADD COLUMN "localeStats" JSONB DEFAULT '{}',
ADD COLUMN "totalTimeSpent" INTEGER NOT NULL DEFAULT 0;
