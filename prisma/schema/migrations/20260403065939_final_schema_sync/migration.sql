/*
  Warnings:

  - You are about to drop the column `guestPostContent` on the `Submission` table. All the data in the column will be lost.
  - You are about to drop the column `guestPostTitle` on the `Submission` table. All the data in the column will be lost.
  - You are about to drop the `GPT` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `GuestPost` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE "GPT" DROP CONSTRAINT "GPT_userId_fkey";

-- DropForeignKey
ALTER TABLE "GuestPost" DROP CONSTRAINT "GuestPost_userId_fkey";

-- AlterTable
ALTER TABLE "Submission" DROP COLUMN "guestPostContent",
DROP COLUMN "guestPostTitle",
ADD COLUMN     "gptDetails" JSONB;

-- DropTable
DROP TABLE "GPT";

-- DropTable
DROP TABLE "GuestPost";

-- CreateTable
CREATE TABLE "CreditPackage" (
    "id" TEXT NOT NULL,
    "packageType" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "credits" INTEGER NOT NULL,
    "price" DOUBLE PRECISION NOT NULL,
    "stripePriceId" TEXT NOT NULL,
    "isPopular" BOOLEAN NOT NULL DEFAULT false,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CreditPackage_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "CreditPackage_packageType_idx" ON "CreditPackage"("packageType");

-- CreateIndex
CREATE INDEX "CreditPackage_isActive_idx" ON "CreditPackage"("isActive");
