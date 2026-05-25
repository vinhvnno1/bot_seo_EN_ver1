/*
  Warnings:

  - The `status` column on the `Campaign` table would be dropped and recreated. This will lead to data loss if there is data in the column.
  - The `status` column on the `ContactSubmission` table would be dropped and recreated. This will lead to data loss if there is data in the column.

*/
-- AlterEnum
ALTER TYPE "SubmissionType" ADD VALUE IF NOT EXISTS 'BUSINESS';
ALTER TYPE "Status" ADD VALUE IF NOT EXISTS 'ACTIVE';
ALTER TYPE "Status" ADD VALUE IF NOT EXISTS 'PAUSED';
ALTER TYPE "Status" ADD VALUE IF NOT EXISTS 'COMPLETED';

-- AlterTable
ALTER TABLE "Campaign" ALTER COLUMN "status" DROP DEFAULT;
ALTER TABLE "Campaign" ALTER COLUMN "status" TYPE "Status" USING UPPER("status"::text)::"Status";
ALTER TABLE "Campaign" ALTER COLUMN "status" SET DEFAULT 'PENDING';
ALTER TABLE "Campaign" ALTER COLUMN "status" SET NOT NULL;

-- AlterTable
ALTER TABLE "ContactSubmission" ALTER COLUMN "status" DROP DEFAULT;
ALTER TABLE "ContactSubmission" ALTER COLUMN "status" TYPE "Status" USING UPPER("status"::text)::"Status";
ALTER TABLE "ContactSubmission" ALTER COLUMN "status" SET DEFAULT 'PENDING';
ALTER TABLE "ContactSubmission" ALTER COLUMN "status" SET NOT NULL;

-- AlterTable
ALTER TABLE "Submission" ADD COLUMN IF NOT EXISTS "businessDetails" JSONB;

-- AlterTable
ALTER TABLE "tool_social_feeds" ADD COLUMN IF NOT EXISTS "metatags" JSONB;

