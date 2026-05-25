-- Migration: add_campaign_alert_and_fraud_limit
-- Adds two new Campaign fields:
--   notifyOnLowBudget   BOOLEAN NOT NULL DEFAULT true
--     → controls per-campaign email alerts when spend ≥ 80% budget
--   fraudClickDailyLimit INTEGER
--     → per-campaign override for max clicks per IP per day (NULL = global config default)

-- AlterTable
ALTER TABLE "Campaign"
  ADD COLUMN "notifyOnLowBudget"    BOOLEAN NOT NULL DEFAULT true,
  ADD COLUMN "fraudClickDailyLimit" INTEGER;
