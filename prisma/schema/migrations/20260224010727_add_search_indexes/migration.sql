-- Migration: add_search_indexes
-- Adds pg_trgm GIN indexes for ILIKE search optimization on all locale tables and User.
-- Also adds composite B-tree indexes for common sort patterns on Tool tables.
--
-- NOTE: CREATE INDEX CONCURRENTLY cannot run inside a transaction block.
-- Run GIN index statements manually on large production tables if migrations
-- time out, using: CREATE INDEX CONCURRENTLY "..." ON "..." USING gin (...);

-- Enable pg_trgm extension for trigram-based ILIKE indexing
CREATE EXTENSION IF NOT EXISTS pg_trgm;


-- ============================================================
-- GIN TRIGRAM INDEXES — Tool_{locale} (name, slug, description)
-- ============================================================
CREATE INDEX IF NOT EXISTS "Tool_ar_name_trgm_idx"        ON "Tool_ar" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ar_slug_trgm_idx"        ON "Tool_ar" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ar_description_trgm_idx" ON "Tool_ar" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_cs_name_trgm_idx"        ON "Tool_cs" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_cs_slug_trgm_idx"        ON "Tool_cs" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_cs_description_trgm_idx" ON "Tool_cs" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_da_name_trgm_idx"        ON "Tool_da" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_da_slug_trgm_idx"        ON "Tool_da" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_da_description_trgm_idx" ON "Tool_da" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_de_name_trgm_idx"        ON "Tool_de" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_de_slug_trgm_idx"        ON "Tool_de" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_de_description_trgm_idx" ON "Tool_de" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_en_name_trgm_idx"        ON "Tool_en" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_en_slug_trgm_idx"        ON "Tool_en" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_en_description_trgm_idx" ON "Tool_en" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_es_name_trgm_idx"        ON "Tool_es" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_es_slug_trgm_idx"        ON "Tool_es" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_es_description_trgm_idx" ON "Tool_es" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_fi_name_trgm_idx"        ON "Tool_fi" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_fi_slug_trgm_idx"        ON "Tool_fi" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_fi_description_trgm_idx" ON "Tool_fi" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_fil_name_trgm_idx"        ON "Tool_fil" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_fil_slug_trgm_idx"        ON "Tool_fil" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_fil_description_trgm_idx" ON "Tool_fil" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_fr_name_trgm_idx"        ON "Tool_fr" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_fr_slug_trgm_idx"        ON "Tool_fr" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_fr_description_trgm_idx" ON "Tool_fr" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_he_name_trgm_idx"        ON "Tool_he" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_he_slug_trgm_idx"        ON "Tool_he" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_he_description_trgm_idx" ON "Tool_he" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_hi_name_trgm_idx"        ON "Tool_hi" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_hi_slug_trgm_idx"        ON "Tool_hi" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_hi_description_trgm_idx" ON "Tool_hi" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_id_name_trgm_idx"        ON "Tool_id" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_id_slug_trgm_idx"        ON "Tool_id" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_id_description_trgm_idx" ON "Tool_id" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_it_name_trgm_idx"        ON "Tool_it" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_it_slug_trgm_idx"        ON "Tool_it" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_it_description_trgm_idx" ON "Tool_it" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ja_name_trgm_idx"        ON "Tool_ja" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ja_slug_trgm_idx"        ON "Tool_ja" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ja_description_trgm_idx" ON "Tool_ja" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_km_name_trgm_idx"        ON "Tool_km" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_km_slug_trgm_idx"        ON "Tool_km" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_km_description_trgm_idx" ON "Tool_km" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ko_name_trgm_idx"        ON "Tool_ko" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ko_slug_trgm_idx"        ON "Tool_ko" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ko_description_trgm_idx" ON "Tool_ko" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_lo_name_trgm_idx"        ON "Tool_lo" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_lo_slug_trgm_idx"        ON "Tool_lo" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_lo_description_trgm_idx" ON "Tool_lo" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ms_name_trgm_idx"        ON "Tool_ms" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ms_slug_trgm_idx"        ON "Tool_ms" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ms_description_trgm_idx" ON "Tool_ms" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_nl_name_trgm_idx"        ON "Tool_nl" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_nl_slug_trgm_idx"        ON "Tool_nl" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_nl_description_trgm_idx" ON "Tool_nl" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_no_name_trgm_idx"        ON "Tool_no" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_no_slug_trgm_idx"        ON "Tool_no" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_no_description_trgm_idx" ON "Tool_no" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_pl_name_trgm_idx"        ON "Tool_pl" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_pl_slug_trgm_idx"        ON "Tool_pl" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_pl_description_trgm_idx" ON "Tool_pl" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_pt_name_trgm_idx"        ON "Tool_pt" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_pt_slug_trgm_idx"        ON "Tool_pt" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_pt_description_trgm_idx" ON "Tool_pt" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ru_name_trgm_idx"        ON "Tool_ru" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ru_slug_trgm_idx"        ON "Tool_ru" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_ru_description_trgm_idx" ON "Tool_ru" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_sv_name_trgm_idx"        ON "Tool_sv" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_sv_slug_trgm_idx"        ON "Tool_sv" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_sv_description_trgm_idx" ON "Tool_sv" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_th_name_trgm_idx"        ON "Tool_th" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_th_slug_trgm_idx"        ON "Tool_th" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_th_description_trgm_idx" ON "Tool_th" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_tr_name_trgm_idx"        ON "Tool_tr" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_tr_slug_trgm_idx"        ON "Tool_tr" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_tr_description_trgm_idx" ON "Tool_tr" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_vi_name_trgm_idx"        ON "Tool_vi" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_vi_slug_trgm_idx"        ON "Tool_vi" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_vi_description_trgm_idx" ON "Tool_vi" USING gin (description gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_zh_name_trgm_idx"        ON "Tool_zh" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_zh_slug_trgm_idx"        ON "Tool_zh" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tool_zh_description_trgm_idx" ON "Tool_zh" USING gin (description gin_trgm_ops);

-- ============================================================
-- GIN TRIGRAM INDEXES — Category_{locale} (name, handle)
-- ============================================================
CREATE INDEX IF NOT EXISTS "Category_ar_name_trgm_idx"   ON "Category_ar" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_ar_handle_trgm_idx" ON "Category_ar" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_cs_name_trgm_idx"   ON "Category_cs" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_cs_handle_trgm_idx" ON "Category_cs" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_da_name_trgm_idx"   ON "Category_da" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_da_handle_trgm_idx" ON "Category_da" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_de_name_trgm_idx"   ON "Category_de" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_de_handle_trgm_idx" ON "Category_de" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_en_name_trgm_idx"   ON "Category_en" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_en_handle_trgm_idx" ON "Category_en" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_es_name_trgm_idx"   ON "Category_es" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_es_handle_trgm_idx" ON "Category_es" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_fi_name_trgm_idx"   ON "Category_fi" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_fi_handle_trgm_idx" ON "Category_fi" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_fil_name_trgm_idx"   ON "Category_fil" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_fil_handle_trgm_idx" ON "Category_fil" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_fr_name_trgm_idx"   ON "Category_fr" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_fr_handle_trgm_idx" ON "Category_fr" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_he_name_trgm_idx"   ON "Category_he" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_he_handle_trgm_idx" ON "Category_he" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_hi_name_trgm_idx"   ON "Category_hi" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_hi_handle_trgm_idx" ON "Category_hi" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_id_name_trgm_idx"   ON "Category_id" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_id_handle_trgm_idx" ON "Category_id" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_it_name_trgm_idx"   ON "Category_it" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_it_handle_trgm_idx" ON "Category_it" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_ja_name_trgm_idx"   ON "Category_ja" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_ja_handle_trgm_idx" ON "Category_ja" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_km_name_trgm_idx"   ON "Category_km" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_km_handle_trgm_idx" ON "Category_km" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_ko_name_trgm_idx"   ON "Category_ko" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_ko_handle_trgm_idx" ON "Category_ko" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_lo_name_trgm_idx"   ON "Category_lo" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_lo_handle_trgm_idx" ON "Category_lo" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_ms_name_trgm_idx"   ON "Category_ms" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_ms_handle_trgm_idx" ON "Category_ms" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_nl_name_trgm_idx"   ON "Category_nl" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_nl_handle_trgm_idx" ON "Category_nl" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_no_name_trgm_idx"   ON "Category_no" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_no_handle_trgm_idx" ON "Category_no" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_pl_name_trgm_idx"   ON "Category_pl" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_pl_handle_trgm_idx" ON "Category_pl" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_pt_name_trgm_idx"   ON "Category_pt" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_pt_handle_trgm_idx" ON "Category_pt" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_ru_name_trgm_idx"   ON "Category_ru" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_ru_handle_trgm_idx" ON "Category_ru" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_sv_name_trgm_idx"   ON "Category_sv" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_sv_handle_trgm_idx" ON "Category_sv" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_th_name_trgm_idx"   ON "Category_th" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_th_handle_trgm_idx" ON "Category_th" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_tr_name_trgm_idx"   ON "Category_tr" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_tr_handle_trgm_idx" ON "Category_tr" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_vi_name_trgm_idx"   ON "Category_vi" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_vi_handle_trgm_idx" ON "Category_vi" USING gin (handle gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_zh_name_trgm_idx"   ON "Category_zh" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Category_zh_handle_trgm_idx" ON "Category_zh" USING gin (handle gin_trgm_ops);

-- ============================================================
-- GIN TRIGRAM INDEXES — Tag_{locale} (name, slug)
-- ============================================================
CREATE INDEX IF NOT EXISTS "Tag_ar_name_trgm_idx" ON "Tag_ar" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_ar_slug_trgm_idx" ON "Tag_ar" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_cs_name_trgm_idx" ON "Tag_cs" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_cs_slug_trgm_idx" ON "Tag_cs" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_da_name_trgm_idx" ON "Tag_da" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_da_slug_trgm_idx" ON "Tag_da" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_de_name_trgm_idx" ON "Tag_de" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_de_slug_trgm_idx" ON "Tag_de" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_en_name_trgm_idx" ON "Tag_en" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_en_slug_trgm_idx" ON "Tag_en" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_es_name_trgm_idx" ON "Tag_es" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_es_slug_trgm_idx" ON "Tag_es" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_fi_name_trgm_idx" ON "Tag_fi" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_fi_slug_trgm_idx" ON "Tag_fi" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_fil_name_trgm_idx" ON "Tag_fil" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_fil_slug_trgm_idx" ON "Tag_fil" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_fr_name_trgm_idx" ON "Tag_fr" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_fr_slug_trgm_idx" ON "Tag_fr" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_he_name_trgm_idx" ON "Tag_he" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_he_slug_trgm_idx" ON "Tag_he" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_hi_name_trgm_idx" ON "Tag_hi" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_hi_slug_trgm_idx" ON "Tag_hi" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_id_name_trgm_idx" ON "Tag_id" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_id_slug_trgm_idx" ON "Tag_id" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_it_name_trgm_idx" ON "Tag_it" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_it_slug_trgm_idx" ON "Tag_it" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_ja_name_trgm_idx" ON "Tag_ja" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_ja_slug_trgm_idx" ON "Tag_ja" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_km_name_trgm_idx" ON "Tag_km" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_km_slug_trgm_idx" ON "Tag_km" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_ko_name_trgm_idx" ON "Tag_ko" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_ko_slug_trgm_idx" ON "Tag_ko" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_lo_name_trgm_idx" ON "Tag_lo" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_lo_slug_trgm_idx" ON "Tag_lo" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_ms_name_trgm_idx" ON "Tag_ms" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_ms_slug_trgm_idx" ON "Tag_ms" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_nl_name_trgm_idx" ON "Tag_nl" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_nl_slug_trgm_idx" ON "Tag_nl" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_no_name_trgm_idx" ON "Tag_no" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_no_slug_trgm_idx" ON "Tag_no" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_pl_name_trgm_idx" ON "Tag_pl" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_pl_slug_trgm_idx" ON "Tag_pl" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_pt_name_trgm_idx" ON "Tag_pt" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_pt_slug_trgm_idx" ON "Tag_pt" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_ru_name_trgm_idx" ON "Tag_ru" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_ru_slug_trgm_idx" ON "Tag_ru" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_sv_name_trgm_idx" ON "Tag_sv" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_sv_slug_trgm_idx" ON "Tag_sv" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_th_name_trgm_idx" ON "Tag_th" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_th_slug_trgm_idx" ON "Tag_th" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_tr_name_trgm_idx" ON "Tag_tr" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_tr_slug_trgm_idx" ON "Tag_tr" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_vi_name_trgm_idx" ON "Tag_vi" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_vi_slug_trgm_idx" ON "Tag_vi" USING gin (slug gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_zh_name_trgm_idx" ON "Tag_zh" USING gin (name gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "Tag_zh_slug_trgm_idx" ON "Tag_zh" USING gin (slug gin_trgm_ops);

-- ============================================================
-- GIN TRIGRAM INDEXES — User (email, name)
-- ============================================================
CREATE INDEX IF NOT EXISTS "User_email_trgm_idx" ON "User" USING gin (email gin_trgm_ops);
CREATE INDEX IF NOT EXISTS "User_name_trgm_idx"  ON "User" USING gin (name gin_trgm_ops);

-- ============================================================
-- COMPOSITE B-TREE INDEXES — Tool_{locale} (sort patterns)
-- popular:   status + monthlyVisits DESC + upvoteCount DESC
-- featured:  status + isFeatured DESC + monthlyVisits DESC
-- newest:    status + created_at_db DESC
-- ============================================================
CREATE INDEX IF NOT EXISTS "Tool_ar_status_visits_idx"   ON "Tool_ar" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ar_status_featured_idx" ON "Tool_ar" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ar_status_created_idx"  ON "Tool_ar" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_cs_status_visits_idx"   ON "Tool_cs" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_cs_status_featured_idx" ON "Tool_cs" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_cs_status_created_idx"  ON "Tool_cs" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_da_status_visits_idx"   ON "Tool_da" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_da_status_featured_idx" ON "Tool_da" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_da_status_created_idx"  ON "Tool_da" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_de_status_visits_idx"   ON "Tool_de" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_de_status_featured_idx" ON "Tool_de" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_de_status_created_idx"  ON "Tool_de" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_en_status_visits_idx"   ON "Tool_en" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_en_status_featured_idx" ON "Tool_en" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_en_status_created_idx"  ON "Tool_en" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_es_status_visits_idx"   ON "Tool_es" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_es_status_featured_idx" ON "Tool_es" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_es_status_created_idx"  ON "Tool_es" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_fi_status_visits_idx"   ON "Tool_fi" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_fi_status_featured_idx" ON "Tool_fi" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_fi_status_created_idx"  ON "Tool_fi" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_fil_status_visits_idx"   ON "Tool_fil" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_fil_status_featured_idx" ON "Tool_fil" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_fil_status_created_idx"  ON "Tool_fil" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_fr_status_visits_idx"   ON "Tool_fr" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_fr_status_featured_idx" ON "Tool_fr" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_fr_status_created_idx"  ON "Tool_fr" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_he_status_visits_idx"   ON "Tool_he" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_he_status_featured_idx" ON "Tool_he" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_he_status_created_idx"  ON "Tool_he" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_hi_status_visits_idx"   ON "Tool_hi" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_hi_status_featured_idx" ON "Tool_hi" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_hi_status_created_idx"  ON "Tool_hi" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_id_status_visits_idx"   ON "Tool_id" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_id_status_featured_idx" ON "Tool_id" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_id_status_created_idx"  ON "Tool_id" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_it_status_visits_idx"   ON "Tool_it" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_it_status_featured_idx" ON "Tool_it" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_it_status_created_idx"  ON "Tool_it" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ja_status_visits_idx"   ON "Tool_ja" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ja_status_featured_idx" ON "Tool_ja" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ja_status_created_idx"  ON "Tool_ja" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_km_status_visits_idx"   ON "Tool_km" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_km_status_featured_idx" ON "Tool_km" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_km_status_created_idx"  ON "Tool_km" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ko_status_visits_idx"   ON "Tool_ko" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ko_status_featured_idx" ON "Tool_ko" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ko_status_created_idx"  ON "Tool_ko" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_lo_status_visits_idx"   ON "Tool_lo" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_lo_status_featured_idx" ON "Tool_lo" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_lo_status_created_idx"  ON "Tool_lo" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ms_status_visits_idx"   ON "Tool_ms" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ms_status_featured_idx" ON "Tool_ms" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ms_status_created_idx"  ON "Tool_ms" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_nl_status_visits_idx"   ON "Tool_nl" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_nl_status_featured_idx" ON "Tool_nl" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_nl_status_created_idx"  ON "Tool_nl" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_no_status_visits_idx"   ON "Tool_no" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_no_status_featured_idx" ON "Tool_no" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_no_status_created_idx"  ON "Tool_no" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_pl_status_visits_idx"   ON "Tool_pl" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_pl_status_featured_idx" ON "Tool_pl" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_pl_status_created_idx"  ON "Tool_pl" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_pt_status_visits_idx"   ON "Tool_pt" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_pt_status_featured_idx" ON "Tool_pt" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_pt_status_created_idx"  ON "Tool_pt" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ru_status_visits_idx"   ON "Tool_ru" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ru_status_featured_idx" ON "Tool_ru" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_ru_status_created_idx"  ON "Tool_ru" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_sv_status_visits_idx"   ON "Tool_sv" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_sv_status_featured_idx" ON "Tool_sv" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_sv_status_created_idx"  ON "Tool_sv" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_th_status_visits_idx"   ON "Tool_th" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_th_status_featured_idx" ON "Tool_th" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_th_status_created_idx"  ON "Tool_th" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_tr_status_visits_idx"   ON "Tool_tr" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_tr_status_featured_idx" ON "Tool_tr" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_tr_status_created_idx"  ON "Tool_tr" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_vi_status_visits_idx"   ON "Tool_vi" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_vi_status_featured_idx" ON "Tool_vi" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_vi_status_created_idx"  ON "Tool_vi" (status, "created_at_db" DESC);
CREATE INDEX IF NOT EXISTS "Tool_zh_status_visits_idx"   ON "Tool_zh" (status, "monthlyVisits" DESC, "upvoteCount" DESC);
CREATE INDEX IF NOT EXISTS "Tool_zh_status_featured_idx" ON "Tool_zh" (status, "isFeatured" DESC, "monthlyVisits" DESC);
CREATE INDEX IF NOT EXISTS "Tool_zh_status_created_idx"  ON "Tool_zh" (status, "created_at_db" DESC);

-- ============================================================
-- COMPOSITE B-TREE INDEX — User (role + createdAt)
-- ============================================================
CREATE INDEX IF NOT EXISTS "User_role_createdAt_idx" ON "User" (role, "createdAt" DESC);
