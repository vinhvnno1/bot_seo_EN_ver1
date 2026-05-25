-- CreateMigration
-- This migration catches up the database with the schema changes for the modernized ad campaign workflow.
-- It uses DO blocks to ensure safety if columns already exist (manual sync).

DO $$ 
BEGIN
    -- AdPlan Table
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='AdPlan' AND column_name='cpcPrice') THEN
        ALTER TABLE "AdPlan" ADD COLUMN "cpcPrice" DOUBLE PRECISION NOT NULL DEFAULT 0;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='AdPlan' AND column_name='cpmPrice') THEN
        ALTER TABLE "AdPlan" ADD COLUMN "cpmPrice" DOUBLE PRECISION NOT NULL DEFAULT 0;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='AdPlan' AND column_name='cpvPrice') THEN
        ALTER TABLE "AdPlan" ADD COLUMN "cpvPrice" DOUBLE PRECISION NOT NULL DEFAULT 0;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='AdPlan' AND column_name='placements') THEN
        ALTER TABLE "AdPlan" ADD COLUMN "placements" TEXT[] DEFAULT ARRAY[]::TEXT[];
    END IF;

    -- Campaign Table
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='Campaign' AND column_name='dailyWeight') THEN
        ALTER TABLE "Campaign" ADD COLUMN "dailyWeight" INTEGER NOT NULL DEFAULT 0;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='Campaign' AND column_name='pacingType') THEN
        ALTER TABLE "Campaign" ADD COLUMN "pacingType" TEXT NOT NULL DEFAULT 'EVEN';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='Campaign' AND column_name='adPlan') THEN
        ALTER TABLE "Campaign" ADD COLUMN "adPlan" JSONB;
    END IF;

    -- Remove legacy snapshot columns if they exist
    IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='Campaign' AND column_name='basePriceSnapshot') THEN
        ALTER TABLE "Campaign" DROP COLUMN "basePriceSnapshot";
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='Campaign' AND column_name='metricType') THEN
        ALTER TABLE "Campaign" DROP COLUMN "metricType";
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='Campaign' AND column_name='weightMultiplierSnapshot') THEN
        ALTER TABLE "Campaign" DROP COLUMN "weightMultiplierSnapshot";
    END IF;

    -- AdPlan legacy cleanup
    IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='AdPlan' AND column_name='metricType') THEN
        ALTER TABLE "AdPlan" DROP COLUMN "metricType";
    END IF;

    IF EXISTS (SELECT 1 FROM information_schema.columns WHERE table_name='AdPlan' AND column_name='weightMultiplier') THEN
        ALTER TABLE "AdPlan" DROP COLUMN "weightMultiplier";
    END IF;

END $$;
