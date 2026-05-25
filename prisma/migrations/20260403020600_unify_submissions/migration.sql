-- AlterTable
ALTER TABLE "Submission" ADD COLUMN     "gptDetails" JSONB;

-- DropForeignKey
ALTER TABLE "GPT" DROP CONSTRAINT "GPT_userId_fkey";

-- DropForeignKey
ALTER TABLE "GuestPost" DROP CONSTRAINT "GuestPost_userId_fkey";

-- DropTable
DROP TABLE "GPT";

-- DropTable
DROP TABLE "GuestPost";
