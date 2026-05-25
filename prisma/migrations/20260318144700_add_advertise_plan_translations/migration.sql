-- AddColumn translations to AdvertisePlan
ALTER TABLE "AdvertisePlan" ADD COLUMN IF NOT EXISTS "translations" JSONB;
