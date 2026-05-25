-- Migration: add_campaign_budget_fields
-- Adds missing financial tracking fields dynamically

ALTER TABLE "Campaign"
  ADD COLUMN "budget" DOUBLE PRECISION,
  ADD COLUMN "spent" DOUBLE PRECISION NOT NULL DEFAULT 0,
  ADD COLUMN "budgetAlertSent" BOOLEAN NOT NULL DEFAULT false;
