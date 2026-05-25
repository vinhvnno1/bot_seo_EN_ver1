/*
  Warnings:

  - You are about to drop the `Category` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Collection` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Faq` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Feature` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `PricingPlan` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Review` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Tag` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Tool` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `Upvote` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_CategoryFeatured` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_ToolAlternatives` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_ToolToCategory` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_ToolToCollection` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_ToolToTag` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `_UserFavorites_zh` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `category_zh` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `faq_zh` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `feature_zh` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `pricing_plan_zh` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `review_zh` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tag_zh` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `tool_zh` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_ar` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_cs` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_da` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_de` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_en` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_es` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_fi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_fil` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_fr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_he` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_hi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_id` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_it` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_ja` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_km` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_ko` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_lo` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_ms` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_nl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_no` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_pl` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_pt` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_ru` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_sv` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_th` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_tr` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_vi` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `upvote_zh` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE "Campaign" DROP CONSTRAINT "Campaign_toolId_fkey";

-- DropForeignKey
ALTER TABLE "Category" DROP CONSTRAINT "Category_parentId_fkey";

-- DropForeignKey
ALTER TABLE "Faq" DROP CONSTRAINT "Faq_toolId_fkey";

-- DropForeignKey
ALTER TABLE "Feature" DROP CONSTRAINT "Feature_toolId_fkey";

-- DropForeignKey
ALTER TABLE "PricingPlan" DROP CONSTRAINT "PricingPlan_toolId_fkey";

-- DropForeignKey
ALTER TABLE "Review" DROP CONSTRAINT "Review_toolId_fkey";

-- DropForeignKey
ALTER TABLE "Review" DROP CONSTRAINT "Review_userId_fkey";

-- DropForeignKey
ALTER TABLE "Sponsorship" DROP CONSTRAINT "Sponsorship_toolId_fkey";

-- DropForeignKey
ALTER TABLE "Tool" DROP CONSTRAINT "Tool_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "Upvote" DROP CONSTRAINT "Upvote_toolId_fkey";

-- DropForeignKey
ALTER TABLE "Upvote" DROP CONSTRAINT "Upvote_userId_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured" DROP CONSTRAINT "_CategoryFeatured_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured" DROP CONSTRAINT "_CategoryFeatured_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ar" DROP CONSTRAINT "_CategoryFeatured_ar_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ar" DROP CONSTRAINT "_CategoryFeatured_ar_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_cs" DROP CONSTRAINT "_CategoryFeatured_cs_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_cs" DROP CONSTRAINT "_CategoryFeatured_cs_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_da" DROP CONSTRAINT "_CategoryFeatured_da_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_da" DROP CONSTRAINT "_CategoryFeatured_da_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_de" DROP CONSTRAINT "_CategoryFeatured_de_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_de" DROP CONSTRAINT "_CategoryFeatured_de_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_en" DROP CONSTRAINT "_CategoryFeatured_en_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_en" DROP CONSTRAINT "_CategoryFeatured_en_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_es" DROP CONSTRAINT "_CategoryFeatured_es_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_es" DROP CONSTRAINT "_CategoryFeatured_es_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_fi" DROP CONSTRAINT "_CategoryFeatured_fi_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_fi" DROP CONSTRAINT "_CategoryFeatured_fi_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_fil" DROP CONSTRAINT "_CategoryFeatured_fil_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_fil" DROP CONSTRAINT "_CategoryFeatured_fil_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_fr" DROP CONSTRAINT "_CategoryFeatured_fr_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_fr" DROP CONSTRAINT "_CategoryFeatured_fr_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_he" DROP CONSTRAINT "_CategoryFeatured_he_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_he" DROP CONSTRAINT "_CategoryFeatured_he_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_hi" DROP CONSTRAINT "_CategoryFeatured_hi_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_hi" DROP CONSTRAINT "_CategoryFeatured_hi_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_id" DROP CONSTRAINT "_CategoryFeatured_id_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_id" DROP CONSTRAINT "_CategoryFeatured_id_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_it" DROP CONSTRAINT "_CategoryFeatured_it_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_it" DROP CONSTRAINT "_CategoryFeatured_it_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ja" DROP CONSTRAINT "_CategoryFeatured_ja_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ja" DROP CONSTRAINT "_CategoryFeatured_ja_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_km" DROP CONSTRAINT "_CategoryFeatured_km_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_km" DROP CONSTRAINT "_CategoryFeatured_km_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ko" DROP CONSTRAINT "_CategoryFeatured_ko_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ko" DROP CONSTRAINT "_CategoryFeatured_ko_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_lo" DROP CONSTRAINT "_CategoryFeatured_lo_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_lo" DROP CONSTRAINT "_CategoryFeatured_lo_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ms" DROP CONSTRAINT "_CategoryFeatured_ms_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ms" DROP CONSTRAINT "_CategoryFeatured_ms_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_nl" DROP CONSTRAINT "_CategoryFeatured_nl_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_nl" DROP CONSTRAINT "_CategoryFeatured_nl_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_no" DROP CONSTRAINT "_CategoryFeatured_no_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_no" DROP CONSTRAINT "_CategoryFeatured_no_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_pl" DROP CONSTRAINT "_CategoryFeatured_pl_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_pl" DROP CONSTRAINT "_CategoryFeatured_pl_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_pt" DROP CONSTRAINT "_CategoryFeatured_pt_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_pt" DROP CONSTRAINT "_CategoryFeatured_pt_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ru" DROP CONSTRAINT "_CategoryFeatured_ru_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_ru" DROP CONSTRAINT "_CategoryFeatured_ru_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_sv" DROP CONSTRAINT "_CategoryFeatured_sv_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_sv" DROP CONSTRAINT "_CategoryFeatured_sv_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_th" DROP CONSTRAINT "_CategoryFeatured_th_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_th" DROP CONSTRAINT "_CategoryFeatured_th_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_tr" DROP CONSTRAINT "_CategoryFeatured_tr_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_tr" DROP CONSTRAINT "_CategoryFeatured_tr_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_vi" DROP CONSTRAINT "_CategoryFeatured_vi_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_vi" DROP CONSTRAINT "_CategoryFeatured_vi_B_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_zh" DROP CONSTRAINT "_CategoryFeatured_zh_A_fkey";

-- DropForeignKey
ALTER TABLE "_CategoryFeatured_zh" DROP CONSTRAINT "_CategoryFeatured_zh_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolAlternatives" DROP CONSTRAINT "_ToolAlternatives_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolAlternatives" DROP CONSTRAINT "_ToolAlternatives_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory" DROP CONSTRAINT "_ToolToCategory_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory" DROP CONSTRAINT "_ToolToCategory_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ar" DROP CONSTRAINT "_ToolToCategory_ar_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ar" DROP CONSTRAINT "_ToolToCategory_ar_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_cs" DROP CONSTRAINT "_ToolToCategory_cs_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_cs" DROP CONSTRAINT "_ToolToCategory_cs_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_da" DROP CONSTRAINT "_ToolToCategory_da_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_da" DROP CONSTRAINT "_ToolToCategory_da_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_de" DROP CONSTRAINT "_ToolToCategory_de_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_de" DROP CONSTRAINT "_ToolToCategory_de_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_en" DROP CONSTRAINT "_ToolToCategory_en_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_en" DROP CONSTRAINT "_ToolToCategory_en_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_es" DROP CONSTRAINT "_ToolToCategory_es_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_es" DROP CONSTRAINT "_ToolToCategory_es_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_fi" DROP CONSTRAINT "_ToolToCategory_fi_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_fi" DROP CONSTRAINT "_ToolToCategory_fi_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_fil" DROP CONSTRAINT "_ToolToCategory_fil_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_fil" DROP CONSTRAINT "_ToolToCategory_fil_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_fr" DROP CONSTRAINT "_ToolToCategory_fr_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_fr" DROP CONSTRAINT "_ToolToCategory_fr_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_he" DROP CONSTRAINT "_ToolToCategory_he_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_he" DROP CONSTRAINT "_ToolToCategory_he_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_hi" DROP CONSTRAINT "_ToolToCategory_hi_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_hi" DROP CONSTRAINT "_ToolToCategory_hi_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_id" DROP CONSTRAINT "_ToolToCategory_id_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_id" DROP CONSTRAINT "_ToolToCategory_id_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_it" DROP CONSTRAINT "_ToolToCategory_it_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_it" DROP CONSTRAINT "_ToolToCategory_it_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ja" DROP CONSTRAINT "_ToolToCategory_ja_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ja" DROP CONSTRAINT "_ToolToCategory_ja_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_km" DROP CONSTRAINT "_ToolToCategory_km_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_km" DROP CONSTRAINT "_ToolToCategory_km_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ko" DROP CONSTRAINT "_ToolToCategory_ko_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ko" DROP CONSTRAINT "_ToolToCategory_ko_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_lo" DROP CONSTRAINT "_ToolToCategory_lo_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_lo" DROP CONSTRAINT "_ToolToCategory_lo_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ms" DROP CONSTRAINT "_ToolToCategory_ms_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ms" DROP CONSTRAINT "_ToolToCategory_ms_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_nl" DROP CONSTRAINT "_ToolToCategory_nl_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_nl" DROP CONSTRAINT "_ToolToCategory_nl_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_no" DROP CONSTRAINT "_ToolToCategory_no_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_no" DROP CONSTRAINT "_ToolToCategory_no_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_pl" DROP CONSTRAINT "_ToolToCategory_pl_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_pl" DROP CONSTRAINT "_ToolToCategory_pl_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_pt" DROP CONSTRAINT "_ToolToCategory_pt_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_pt" DROP CONSTRAINT "_ToolToCategory_pt_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ru" DROP CONSTRAINT "_ToolToCategory_ru_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_ru" DROP CONSTRAINT "_ToolToCategory_ru_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_sv" DROP CONSTRAINT "_ToolToCategory_sv_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_sv" DROP CONSTRAINT "_ToolToCategory_sv_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_th" DROP CONSTRAINT "_ToolToCategory_th_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_th" DROP CONSTRAINT "_ToolToCategory_th_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_tr" DROP CONSTRAINT "_ToolToCategory_tr_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_tr" DROP CONSTRAINT "_ToolToCategory_tr_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_vi" DROP CONSTRAINT "_ToolToCategory_vi_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_vi" DROP CONSTRAINT "_ToolToCategory_vi_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_zh" DROP CONSTRAINT "_ToolToCategory_zh_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCategory_zh" DROP CONSTRAINT "_ToolToCategory_zh_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCollection" DROP CONSTRAINT "_ToolToCollection_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToCollection" DROP CONSTRAINT "_ToolToCollection_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag" DROP CONSTRAINT "_ToolToTag_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag" DROP CONSTRAINT "_ToolToTag_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ar" DROP CONSTRAINT "_ToolToTag_ar_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ar" DROP CONSTRAINT "_ToolToTag_ar_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_cs" DROP CONSTRAINT "_ToolToTag_cs_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_cs" DROP CONSTRAINT "_ToolToTag_cs_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_da" DROP CONSTRAINT "_ToolToTag_da_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_da" DROP CONSTRAINT "_ToolToTag_da_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_de" DROP CONSTRAINT "_ToolToTag_de_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_de" DROP CONSTRAINT "_ToolToTag_de_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_en" DROP CONSTRAINT "_ToolToTag_en_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_en" DROP CONSTRAINT "_ToolToTag_en_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_es" DROP CONSTRAINT "_ToolToTag_es_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_es" DROP CONSTRAINT "_ToolToTag_es_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_fi" DROP CONSTRAINT "_ToolToTag_fi_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_fi" DROP CONSTRAINT "_ToolToTag_fi_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_fil" DROP CONSTRAINT "_ToolToTag_fil_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_fil" DROP CONSTRAINT "_ToolToTag_fil_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_fr" DROP CONSTRAINT "_ToolToTag_fr_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_fr" DROP CONSTRAINT "_ToolToTag_fr_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_he" DROP CONSTRAINT "_ToolToTag_he_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_he" DROP CONSTRAINT "_ToolToTag_he_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_hi" DROP CONSTRAINT "_ToolToTag_hi_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_hi" DROP CONSTRAINT "_ToolToTag_hi_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_id" DROP CONSTRAINT "_ToolToTag_id_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_id" DROP CONSTRAINT "_ToolToTag_id_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_it" DROP CONSTRAINT "_ToolToTag_it_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_it" DROP CONSTRAINT "_ToolToTag_it_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ja" DROP CONSTRAINT "_ToolToTag_ja_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ja" DROP CONSTRAINT "_ToolToTag_ja_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_km" DROP CONSTRAINT "_ToolToTag_km_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_km" DROP CONSTRAINT "_ToolToTag_km_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ko" DROP CONSTRAINT "_ToolToTag_ko_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ko" DROP CONSTRAINT "_ToolToTag_ko_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_lo" DROP CONSTRAINT "_ToolToTag_lo_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_lo" DROP CONSTRAINT "_ToolToTag_lo_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ms" DROP CONSTRAINT "_ToolToTag_ms_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ms" DROP CONSTRAINT "_ToolToTag_ms_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_nl" DROP CONSTRAINT "_ToolToTag_nl_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_nl" DROP CONSTRAINT "_ToolToTag_nl_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_no" DROP CONSTRAINT "_ToolToTag_no_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_no" DROP CONSTRAINT "_ToolToTag_no_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_pl" DROP CONSTRAINT "_ToolToTag_pl_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_pl" DROP CONSTRAINT "_ToolToTag_pl_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_pt" DROP CONSTRAINT "_ToolToTag_pt_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_pt" DROP CONSTRAINT "_ToolToTag_pt_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ru" DROP CONSTRAINT "_ToolToTag_ru_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_ru" DROP CONSTRAINT "_ToolToTag_ru_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_sv" DROP CONSTRAINT "_ToolToTag_sv_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_sv" DROP CONSTRAINT "_ToolToTag_sv_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_th" DROP CONSTRAINT "_ToolToTag_th_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_th" DROP CONSTRAINT "_ToolToTag_th_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_tr" DROP CONSTRAINT "_ToolToTag_tr_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_tr" DROP CONSTRAINT "_ToolToTag_tr_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_vi" DROP CONSTRAINT "_ToolToTag_vi_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_vi" DROP CONSTRAINT "_ToolToTag_vi_B_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_zh" DROP CONSTRAINT "_ToolToTag_zh_A_fkey";

-- DropForeignKey
ALTER TABLE "_ToolToTag_zh" DROP CONSTRAINT "_ToolToTag_zh_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites" DROP CONSTRAINT "_UserFavorites_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites" DROP CONSTRAINT "_UserFavorites_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ar" DROP CONSTRAINT "_UserFavorites_ar_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ar" DROP CONSTRAINT "_UserFavorites_ar_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_cs" DROP CONSTRAINT "_UserFavorites_cs_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_cs" DROP CONSTRAINT "_UserFavorites_cs_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_da" DROP CONSTRAINT "_UserFavorites_da_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_da" DROP CONSTRAINT "_UserFavorites_da_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_de" DROP CONSTRAINT "_UserFavorites_de_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_de" DROP CONSTRAINT "_UserFavorites_de_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_en" DROP CONSTRAINT "_UserFavorites_en_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_en" DROP CONSTRAINT "_UserFavorites_en_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_es" DROP CONSTRAINT "_UserFavorites_es_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_es" DROP CONSTRAINT "_UserFavorites_es_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_fi" DROP CONSTRAINT "_UserFavorites_fi_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_fi" DROP CONSTRAINT "_UserFavorites_fi_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_fil" DROP CONSTRAINT "_UserFavorites_fil_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_fil" DROP CONSTRAINT "_UserFavorites_fil_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_fr" DROP CONSTRAINT "_UserFavorites_fr_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_fr" DROP CONSTRAINT "_UserFavorites_fr_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_he" DROP CONSTRAINT "_UserFavorites_he_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_he" DROP CONSTRAINT "_UserFavorites_he_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_hi" DROP CONSTRAINT "_UserFavorites_hi_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_hi" DROP CONSTRAINT "_UserFavorites_hi_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_id" DROP CONSTRAINT "_UserFavorites_id_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_id" DROP CONSTRAINT "_UserFavorites_id_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_it" DROP CONSTRAINT "_UserFavorites_it_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_it" DROP CONSTRAINT "_UserFavorites_it_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ja" DROP CONSTRAINT "_UserFavorites_ja_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ja" DROP CONSTRAINT "_UserFavorites_ja_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_km" DROP CONSTRAINT "_UserFavorites_km_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_km" DROP CONSTRAINT "_UserFavorites_km_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ko" DROP CONSTRAINT "_UserFavorites_ko_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ko" DROP CONSTRAINT "_UserFavorites_ko_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_lo" DROP CONSTRAINT "_UserFavorites_lo_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_lo" DROP CONSTRAINT "_UserFavorites_lo_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ms" DROP CONSTRAINT "_UserFavorites_ms_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ms" DROP CONSTRAINT "_UserFavorites_ms_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_nl" DROP CONSTRAINT "_UserFavorites_nl_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_nl" DROP CONSTRAINT "_UserFavorites_nl_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_no" DROP CONSTRAINT "_UserFavorites_no_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_no" DROP CONSTRAINT "_UserFavorites_no_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_pl" DROP CONSTRAINT "_UserFavorites_pl_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_pl" DROP CONSTRAINT "_UserFavorites_pl_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_pt" DROP CONSTRAINT "_UserFavorites_pt_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_pt" DROP CONSTRAINT "_UserFavorites_pt_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ru" DROP CONSTRAINT "_UserFavorites_ru_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_ru" DROP CONSTRAINT "_UserFavorites_ru_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_sv" DROP CONSTRAINT "_UserFavorites_sv_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_sv" DROP CONSTRAINT "_UserFavorites_sv_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_th" DROP CONSTRAINT "_UserFavorites_th_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_th" DROP CONSTRAINT "_UserFavorites_th_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_tr" DROP CONSTRAINT "_UserFavorites_tr_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_tr" DROP CONSTRAINT "_UserFavorites_tr_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_vi" DROP CONSTRAINT "_UserFavorites_vi_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_vi" DROP CONSTRAINT "_UserFavorites_vi_B_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_zh" DROP CONSTRAINT "_UserFavorites_zh_A_fkey";

-- DropForeignKey
ALTER TABLE "_UserFavorites_zh" DROP CONSTRAINT "_UserFavorites_zh_B_fkey";

-- DropForeignKey
ALTER TABLE "category_ar" DROP CONSTRAINT "category_ar_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_cs" DROP CONSTRAINT "category_cs_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_da" DROP CONSTRAINT "category_da_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_de" DROP CONSTRAINT "category_de_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_en" DROP CONSTRAINT "category_en_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_es" DROP CONSTRAINT "category_es_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_fi" DROP CONSTRAINT "category_fi_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_fil" DROP CONSTRAINT "category_fil_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_fr" DROP CONSTRAINT "category_fr_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_he" DROP CONSTRAINT "category_he_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_hi" DROP CONSTRAINT "category_hi_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_id" DROP CONSTRAINT "category_id_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_it" DROP CONSTRAINT "category_it_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_ja" DROP CONSTRAINT "category_ja_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_km" DROP CONSTRAINT "category_km_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_ko" DROP CONSTRAINT "category_ko_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_lo" DROP CONSTRAINT "category_lo_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_ms" DROP CONSTRAINT "category_ms_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_nl" DROP CONSTRAINT "category_nl_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_no" DROP CONSTRAINT "category_no_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_pl" DROP CONSTRAINT "category_pl_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_pt" DROP CONSTRAINT "category_pt_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_ru" DROP CONSTRAINT "category_ru_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_sv" DROP CONSTRAINT "category_sv_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_th" DROP CONSTRAINT "category_th_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_tr" DROP CONSTRAINT "category_tr_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_vi" DROP CONSTRAINT "category_vi_parentId_fkey";

-- DropForeignKey
ALTER TABLE "category_zh" DROP CONSTRAINT "category_zh_parentId_fkey";

-- DropForeignKey
ALTER TABLE "faq_ar" DROP CONSTRAINT "faq_ar_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_cs" DROP CONSTRAINT "faq_cs_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_da" DROP CONSTRAINT "faq_da_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_de" DROP CONSTRAINT "faq_de_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_en" DROP CONSTRAINT "faq_en_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_es" DROP CONSTRAINT "faq_es_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_fi" DROP CONSTRAINT "faq_fi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_fil" DROP CONSTRAINT "faq_fil_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_fr" DROP CONSTRAINT "faq_fr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_he" DROP CONSTRAINT "faq_he_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_hi" DROP CONSTRAINT "faq_hi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_id" DROP CONSTRAINT "faq_id_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_it" DROP CONSTRAINT "faq_it_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_ja" DROP CONSTRAINT "faq_ja_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_km" DROP CONSTRAINT "faq_km_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_ko" DROP CONSTRAINT "faq_ko_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_lo" DROP CONSTRAINT "faq_lo_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_ms" DROP CONSTRAINT "faq_ms_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_nl" DROP CONSTRAINT "faq_nl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_no" DROP CONSTRAINT "faq_no_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_pl" DROP CONSTRAINT "faq_pl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_pt" DROP CONSTRAINT "faq_pt_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_ru" DROP CONSTRAINT "faq_ru_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_sv" DROP CONSTRAINT "faq_sv_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_th" DROP CONSTRAINT "faq_th_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_tr" DROP CONSTRAINT "faq_tr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_vi" DROP CONSTRAINT "faq_vi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "faq_zh" DROP CONSTRAINT "faq_zh_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_ar" DROP CONSTRAINT "feature_ar_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_cs" DROP CONSTRAINT "feature_cs_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_da" DROP CONSTRAINT "feature_da_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_de" DROP CONSTRAINT "feature_de_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_en" DROP CONSTRAINT "feature_en_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_es" DROP CONSTRAINT "feature_es_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_fi" DROP CONSTRAINT "feature_fi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_fil" DROP CONSTRAINT "feature_fil_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_fr" DROP CONSTRAINT "feature_fr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_he" DROP CONSTRAINT "feature_he_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_hi" DROP CONSTRAINT "feature_hi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_id" DROP CONSTRAINT "feature_id_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_it" DROP CONSTRAINT "feature_it_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_ja" DROP CONSTRAINT "feature_ja_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_km" DROP CONSTRAINT "feature_km_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_ko" DROP CONSTRAINT "feature_ko_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_lo" DROP CONSTRAINT "feature_lo_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_ms" DROP CONSTRAINT "feature_ms_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_nl" DROP CONSTRAINT "feature_nl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_no" DROP CONSTRAINT "feature_no_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_pl" DROP CONSTRAINT "feature_pl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_pt" DROP CONSTRAINT "feature_pt_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_ru" DROP CONSTRAINT "feature_ru_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_sv" DROP CONSTRAINT "feature_sv_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_th" DROP CONSTRAINT "feature_th_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_tr" DROP CONSTRAINT "feature_tr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_vi" DROP CONSTRAINT "feature_vi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "feature_zh" DROP CONSTRAINT "feature_zh_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_ar" DROP CONSTRAINT "pricing_plan_ar_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_cs" DROP CONSTRAINT "pricing_plan_cs_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_da" DROP CONSTRAINT "pricing_plan_da_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_de" DROP CONSTRAINT "pricing_plan_de_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_en" DROP CONSTRAINT "pricing_plan_en_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_es" DROP CONSTRAINT "pricing_plan_es_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_fi" DROP CONSTRAINT "pricing_plan_fi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_fil" DROP CONSTRAINT "pricing_plan_fil_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_fr" DROP CONSTRAINT "pricing_plan_fr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_he" DROP CONSTRAINT "pricing_plan_he_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_hi" DROP CONSTRAINT "pricing_plan_hi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_id" DROP CONSTRAINT "pricing_plan_id_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_it" DROP CONSTRAINT "pricing_plan_it_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_ja" DROP CONSTRAINT "pricing_plan_ja_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_km" DROP CONSTRAINT "pricing_plan_km_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_ko" DROP CONSTRAINT "pricing_plan_ko_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_lo" DROP CONSTRAINT "pricing_plan_lo_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_ms" DROP CONSTRAINT "pricing_plan_ms_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_nl" DROP CONSTRAINT "pricing_plan_nl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_no" DROP CONSTRAINT "pricing_plan_no_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_pl" DROP CONSTRAINT "pricing_plan_pl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_pt" DROP CONSTRAINT "pricing_plan_pt_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_ru" DROP CONSTRAINT "pricing_plan_ru_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_sv" DROP CONSTRAINT "pricing_plan_sv_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_th" DROP CONSTRAINT "pricing_plan_th_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_tr" DROP CONSTRAINT "pricing_plan_tr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_vi" DROP CONSTRAINT "pricing_plan_vi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "pricing_plan_zh" DROP CONSTRAINT "pricing_plan_zh_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_ar" DROP CONSTRAINT "review_ar_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_ar" DROP CONSTRAINT "review_ar_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_cs" DROP CONSTRAINT "review_cs_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_cs" DROP CONSTRAINT "review_cs_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_da" DROP CONSTRAINT "review_da_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_da" DROP CONSTRAINT "review_da_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_de" DROP CONSTRAINT "review_de_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_de" DROP CONSTRAINT "review_de_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_en" DROP CONSTRAINT "review_en_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_en" DROP CONSTRAINT "review_en_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_es" DROP CONSTRAINT "review_es_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_es" DROP CONSTRAINT "review_es_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_fi" DROP CONSTRAINT "review_fi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_fi" DROP CONSTRAINT "review_fi_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_fil" DROP CONSTRAINT "review_fil_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_fil" DROP CONSTRAINT "review_fil_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_fr" DROP CONSTRAINT "review_fr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_fr" DROP CONSTRAINT "review_fr_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_he" DROP CONSTRAINT "review_he_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_he" DROP CONSTRAINT "review_he_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_hi" DROP CONSTRAINT "review_hi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_hi" DROP CONSTRAINT "review_hi_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_id" DROP CONSTRAINT "review_id_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_id" DROP CONSTRAINT "review_id_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_it" DROP CONSTRAINT "review_it_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_it" DROP CONSTRAINT "review_it_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_ja" DROP CONSTRAINT "review_ja_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_ja" DROP CONSTRAINT "review_ja_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_km" DROP CONSTRAINT "review_km_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_km" DROP CONSTRAINT "review_km_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_ko" DROP CONSTRAINT "review_ko_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_ko" DROP CONSTRAINT "review_ko_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_lo" DROP CONSTRAINT "review_lo_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_lo" DROP CONSTRAINT "review_lo_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_ms" DROP CONSTRAINT "review_ms_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_ms" DROP CONSTRAINT "review_ms_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_nl" DROP CONSTRAINT "review_nl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_nl" DROP CONSTRAINT "review_nl_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_no" DROP CONSTRAINT "review_no_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_no" DROP CONSTRAINT "review_no_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_pl" DROP CONSTRAINT "review_pl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_pl" DROP CONSTRAINT "review_pl_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_pt" DROP CONSTRAINT "review_pt_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_pt" DROP CONSTRAINT "review_pt_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_ru" DROP CONSTRAINT "review_ru_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_ru" DROP CONSTRAINT "review_ru_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_sv" DROP CONSTRAINT "review_sv_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_sv" DROP CONSTRAINT "review_sv_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_th" DROP CONSTRAINT "review_th_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_th" DROP CONSTRAINT "review_th_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_tr" DROP CONSTRAINT "review_tr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_tr" DROP CONSTRAINT "review_tr_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_vi" DROP CONSTRAINT "review_vi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_vi" DROP CONSTRAINT "review_vi_userId_fkey";

-- DropForeignKey
ALTER TABLE "review_zh" DROP CONSTRAINT "review_zh_toolId_fkey";

-- DropForeignKey
ALTER TABLE "review_zh" DROP CONSTRAINT "review_zh_userId_fkey";

-- DropForeignKey
ALTER TABLE "tool_ar" DROP CONSTRAINT "tool_ar_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_cs" DROP CONSTRAINT "tool_cs_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_da" DROP CONSTRAINT "tool_da_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_de" DROP CONSTRAINT "tool_de_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_en" DROP CONSTRAINT "tool_en_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_es" DROP CONSTRAINT "tool_es_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_fi" DROP CONSTRAINT "tool_fi_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_fil" DROP CONSTRAINT "tool_fil_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_fr" DROP CONSTRAINT "tool_fr_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_he" DROP CONSTRAINT "tool_he_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_hi" DROP CONSTRAINT "tool_hi_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_id" DROP CONSTRAINT "tool_id_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_it" DROP CONSTRAINT "tool_it_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_ja" DROP CONSTRAINT "tool_ja_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_km" DROP CONSTRAINT "tool_km_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_ko" DROP CONSTRAINT "tool_ko_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_lo" DROP CONSTRAINT "tool_lo_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_ms" DROP CONSTRAINT "tool_ms_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_nl" DROP CONSTRAINT "tool_nl_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_no" DROP CONSTRAINT "tool_no_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_pl" DROP CONSTRAINT "tool_pl_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_pt" DROP CONSTRAINT "tool_pt_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_ru" DROP CONSTRAINT "tool_ru_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_sv" DROP CONSTRAINT "tool_sv_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_th" DROP CONSTRAINT "tool_th_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_tr" DROP CONSTRAINT "tool_tr_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_vi" DROP CONSTRAINT "tool_vi_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "tool_zh" DROP CONSTRAINT "tool_zh_ownerId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ar" DROP CONSTRAINT "upvote_ar_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ar" DROP CONSTRAINT "upvote_ar_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_cs" DROP CONSTRAINT "upvote_cs_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_cs" DROP CONSTRAINT "upvote_cs_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_da" DROP CONSTRAINT "upvote_da_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_da" DROP CONSTRAINT "upvote_da_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_de" DROP CONSTRAINT "upvote_de_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_de" DROP CONSTRAINT "upvote_de_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_en" DROP CONSTRAINT "upvote_en_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_en" DROP CONSTRAINT "upvote_en_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_es" DROP CONSTRAINT "upvote_es_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_es" DROP CONSTRAINT "upvote_es_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_fi" DROP CONSTRAINT "upvote_fi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_fi" DROP CONSTRAINT "upvote_fi_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_fil" DROP CONSTRAINT "upvote_fil_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_fil" DROP CONSTRAINT "upvote_fil_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_fr" DROP CONSTRAINT "upvote_fr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_fr" DROP CONSTRAINT "upvote_fr_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_he" DROP CONSTRAINT "upvote_he_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_he" DROP CONSTRAINT "upvote_he_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_hi" DROP CONSTRAINT "upvote_hi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_hi" DROP CONSTRAINT "upvote_hi_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_id" DROP CONSTRAINT "upvote_id_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_id" DROP CONSTRAINT "upvote_id_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_it" DROP CONSTRAINT "upvote_it_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_it" DROP CONSTRAINT "upvote_it_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ja" DROP CONSTRAINT "upvote_ja_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ja" DROP CONSTRAINT "upvote_ja_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_km" DROP CONSTRAINT "upvote_km_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_km" DROP CONSTRAINT "upvote_km_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ko" DROP CONSTRAINT "upvote_ko_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ko" DROP CONSTRAINT "upvote_ko_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_lo" DROP CONSTRAINT "upvote_lo_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_lo" DROP CONSTRAINT "upvote_lo_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ms" DROP CONSTRAINT "upvote_ms_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ms" DROP CONSTRAINT "upvote_ms_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_nl" DROP CONSTRAINT "upvote_nl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_nl" DROP CONSTRAINT "upvote_nl_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_no" DROP CONSTRAINT "upvote_no_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_no" DROP CONSTRAINT "upvote_no_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_pl" DROP CONSTRAINT "upvote_pl_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_pl" DROP CONSTRAINT "upvote_pl_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_pt" DROP CONSTRAINT "upvote_pt_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_pt" DROP CONSTRAINT "upvote_pt_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ru" DROP CONSTRAINT "upvote_ru_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_ru" DROP CONSTRAINT "upvote_ru_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_sv" DROP CONSTRAINT "upvote_sv_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_sv" DROP CONSTRAINT "upvote_sv_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_th" DROP CONSTRAINT "upvote_th_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_th" DROP CONSTRAINT "upvote_th_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_tr" DROP CONSTRAINT "upvote_tr_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_tr" DROP CONSTRAINT "upvote_tr_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_vi" DROP CONSTRAINT "upvote_vi_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_vi" DROP CONSTRAINT "upvote_vi_userId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_zh" DROP CONSTRAINT "upvote_zh_toolId_fkey";

-- DropForeignKey
ALTER TABLE "upvote_zh" DROP CONSTRAINT "upvote_zh_userId_fkey";

-- DropTable
DROP TABLE "Category";

-- DropTable
DROP TABLE "Collection";

-- DropTable
DROP TABLE "Faq";

-- DropTable
DROP TABLE "Feature";

-- DropTable
DROP TABLE "PricingPlan";

-- DropTable
DROP TABLE "Review";

-- DropTable
DROP TABLE "Tag";

-- DropTable
DROP TABLE "Tool";

-- DropTable
DROP TABLE "Upvote";

-- DropTable
DROP TABLE "_CategoryFeatured";

-- DropTable
DROP TABLE "_ToolAlternatives";

-- DropTable
DROP TABLE "_ToolToCategory";

-- DropTable
DROP TABLE "_ToolToCollection";

-- DropTable
DROP TABLE "_ToolToTag";

-- DropTable
DROP TABLE "_UserFavorites";

-- DropTable
DROP TABLE "_UserFavorites_ar";

-- DropTable
DROP TABLE "_UserFavorites_cs";

-- DropTable
DROP TABLE "_UserFavorites_da";

-- DropTable
DROP TABLE "_UserFavorites_de";

-- DropTable
DROP TABLE "_UserFavorites_en";

-- DropTable
DROP TABLE "_UserFavorites_es";

-- DropTable
DROP TABLE "_UserFavorites_fi";

-- DropTable
DROP TABLE "_UserFavorites_fil";

-- DropTable
DROP TABLE "_UserFavorites_fr";

-- DropTable
DROP TABLE "_UserFavorites_he";

-- DropTable
DROP TABLE "_UserFavorites_hi";

-- DropTable
DROP TABLE "_UserFavorites_id";

-- DropTable
DROP TABLE "_UserFavorites_it";

-- DropTable
DROP TABLE "_UserFavorites_ja";

-- DropTable
DROP TABLE "_UserFavorites_km";

-- DropTable
DROP TABLE "_UserFavorites_ko";

-- DropTable
DROP TABLE "_UserFavorites_lo";

-- DropTable
DROP TABLE "_UserFavorites_ms";

-- DropTable
DROP TABLE "_UserFavorites_nl";

-- DropTable
DROP TABLE "_UserFavorites_no";

-- DropTable
DROP TABLE "_UserFavorites_pl";

-- DropTable
DROP TABLE "_UserFavorites_pt";

-- DropTable
DROP TABLE "_UserFavorites_ru";

-- DropTable
DROP TABLE "_UserFavorites_sv";

-- DropTable
DROP TABLE "_UserFavorites_th";

-- DropTable
DROP TABLE "_UserFavorites_tr";

-- DropTable
DROP TABLE "_UserFavorites_vi";

-- DropTable
DROP TABLE "_UserFavorites_zh";

-- DropTable
DROP TABLE "category_ar";

-- DropTable
DROP TABLE "category_cs";

-- DropTable
DROP TABLE "category_da";

-- DropTable
DROP TABLE "category_de";

-- DropTable
DROP TABLE "category_en";

-- DropTable
DROP TABLE "category_es";

-- DropTable
DROP TABLE "category_fi";

-- DropTable
DROP TABLE "category_fil";

-- DropTable
DROP TABLE "category_fr";

-- DropTable
DROP TABLE "category_he";

-- DropTable
DROP TABLE "category_hi";

-- DropTable
DROP TABLE "category_id";

-- DropTable
DROP TABLE "category_it";

-- DropTable
DROP TABLE "category_ja";

-- DropTable
DROP TABLE "category_km";

-- DropTable
DROP TABLE "category_ko";

-- DropTable
DROP TABLE "category_lo";

-- DropTable
DROP TABLE "category_ms";

-- DropTable
DROP TABLE "category_nl";

-- DropTable
DROP TABLE "category_no";

-- DropTable
DROP TABLE "category_pl";

-- DropTable
DROP TABLE "category_pt";

-- DropTable
DROP TABLE "category_ru";

-- DropTable
DROP TABLE "category_sv";

-- DropTable
DROP TABLE "category_th";

-- DropTable
DROP TABLE "category_tr";

-- DropTable
DROP TABLE "category_vi";

-- DropTable
DROP TABLE "category_zh";

-- DropTable
DROP TABLE "faq_ar";

-- DropTable
DROP TABLE "faq_cs";

-- DropTable
DROP TABLE "faq_da";

-- DropTable
DROP TABLE "faq_de";

-- DropTable
DROP TABLE "faq_en";

-- DropTable
DROP TABLE "faq_es";

-- DropTable
DROP TABLE "faq_fi";

-- DropTable
DROP TABLE "faq_fil";

-- DropTable
DROP TABLE "faq_fr";

-- DropTable
DROP TABLE "faq_he";

-- DropTable
DROP TABLE "faq_hi";

-- DropTable
DROP TABLE "faq_id";

-- DropTable
DROP TABLE "faq_it";

-- DropTable
DROP TABLE "faq_ja";

-- DropTable
DROP TABLE "faq_km";

-- DropTable
DROP TABLE "faq_ko";

-- DropTable
DROP TABLE "faq_lo";

-- DropTable
DROP TABLE "faq_ms";

-- DropTable
DROP TABLE "faq_nl";

-- DropTable
DROP TABLE "faq_no";

-- DropTable
DROP TABLE "faq_pl";

-- DropTable
DROP TABLE "faq_pt";

-- DropTable
DROP TABLE "faq_ru";

-- DropTable
DROP TABLE "faq_sv";

-- DropTable
DROP TABLE "faq_th";

-- DropTable
DROP TABLE "faq_tr";

-- DropTable
DROP TABLE "faq_vi";

-- DropTable
DROP TABLE "faq_zh";

-- DropTable
DROP TABLE "feature_ar";

-- DropTable
DROP TABLE "feature_cs";

-- DropTable
DROP TABLE "feature_da";

-- DropTable
DROP TABLE "feature_de";

-- DropTable
DROP TABLE "feature_en";

-- DropTable
DROP TABLE "feature_es";

-- DropTable
DROP TABLE "feature_fi";

-- DropTable
DROP TABLE "feature_fil";

-- DropTable
DROP TABLE "feature_fr";

-- DropTable
DROP TABLE "feature_he";

-- DropTable
DROP TABLE "feature_hi";

-- DropTable
DROP TABLE "feature_id";

-- DropTable
DROP TABLE "feature_it";

-- DropTable
DROP TABLE "feature_ja";

-- DropTable
DROP TABLE "feature_km";

-- DropTable
DROP TABLE "feature_ko";

-- DropTable
DROP TABLE "feature_lo";

-- DropTable
DROP TABLE "feature_ms";

-- DropTable
DROP TABLE "feature_nl";

-- DropTable
DROP TABLE "feature_no";

-- DropTable
DROP TABLE "feature_pl";

-- DropTable
DROP TABLE "feature_pt";

-- DropTable
DROP TABLE "feature_ru";

-- DropTable
DROP TABLE "feature_sv";

-- DropTable
DROP TABLE "feature_th";

-- DropTable
DROP TABLE "feature_tr";

-- DropTable
DROP TABLE "feature_vi";

-- DropTable
DROP TABLE "feature_zh";

-- DropTable
DROP TABLE "pricing_plan_ar";

-- DropTable
DROP TABLE "pricing_plan_cs";

-- DropTable
DROP TABLE "pricing_plan_da";

-- DropTable
DROP TABLE "pricing_plan_de";

-- DropTable
DROP TABLE "pricing_plan_en";

-- DropTable
DROP TABLE "pricing_plan_es";

-- DropTable
DROP TABLE "pricing_plan_fi";

-- DropTable
DROP TABLE "pricing_plan_fil";

-- DropTable
DROP TABLE "pricing_plan_fr";

-- DropTable
DROP TABLE "pricing_plan_he";

-- DropTable
DROP TABLE "pricing_plan_hi";

-- DropTable
DROP TABLE "pricing_plan_id";

-- DropTable
DROP TABLE "pricing_plan_it";

-- DropTable
DROP TABLE "pricing_plan_ja";

-- DropTable
DROP TABLE "pricing_plan_km";

-- DropTable
DROP TABLE "pricing_plan_ko";

-- DropTable
DROP TABLE "pricing_plan_lo";

-- DropTable
DROP TABLE "pricing_plan_ms";

-- DropTable
DROP TABLE "pricing_plan_nl";

-- DropTable
DROP TABLE "pricing_plan_no";

-- DropTable
DROP TABLE "pricing_plan_pl";

-- DropTable
DROP TABLE "pricing_plan_pt";

-- DropTable
DROP TABLE "pricing_plan_ru";

-- DropTable
DROP TABLE "pricing_plan_sv";

-- DropTable
DROP TABLE "pricing_plan_th";

-- DropTable
DROP TABLE "pricing_plan_tr";

-- DropTable
DROP TABLE "pricing_plan_vi";

-- DropTable
DROP TABLE "pricing_plan_zh";

-- DropTable
DROP TABLE "review_ar";

-- DropTable
DROP TABLE "review_cs";

-- DropTable
DROP TABLE "review_da";

-- DropTable
DROP TABLE "review_de";

-- DropTable
DROP TABLE "review_en";

-- DropTable
DROP TABLE "review_es";

-- DropTable
DROP TABLE "review_fi";

-- DropTable
DROP TABLE "review_fil";

-- DropTable
DROP TABLE "review_fr";

-- DropTable
DROP TABLE "review_he";

-- DropTable
DROP TABLE "review_hi";

-- DropTable
DROP TABLE "review_id";

-- DropTable
DROP TABLE "review_it";

-- DropTable
DROP TABLE "review_ja";

-- DropTable
DROP TABLE "review_km";

-- DropTable
DROP TABLE "review_ko";

-- DropTable
DROP TABLE "review_lo";

-- DropTable
DROP TABLE "review_ms";

-- DropTable
DROP TABLE "review_nl";

-- DropTable
DROP TABLE "review_no";

-- DropTable
DROP TABLE "review_pl";

-- DropTable
DROP TABLE "review_pt";

-- DropTable
DROP TABLE "review_ru";

-- DropTable
DROP TABLE "review_sv";

-- DropTable
DROP TABLE "review_th";

-- DropTable
DROP TABLE "review_tr";

-- DropTable
DROP TABLE "review_vi";

-- DropTable
DROP TABLE "review_zh";

-- DropTable
DROP TABLE "tag_ar";

-- DropTable
DROP TABLE "tag_cs";

-- DropTable
DROP TABLE "tag_da";

-- DropTable
DROP TABLE "tag_de";

-- DropTable
DROP TABLE "tag_en";

-- DropTable
DROP TABLE "tag_es";

-- DropTable
DROP TABLE "tag_fi";

-- DropTable
DROP TABLE "tag_fil";

-- DropTable
DROP TABLE "tag_fr";

-- DropTable
DROP TABLE "tag_he";

-- DropTable
DROP TABLE "tag_hi";

-- DropTable
DROP TABLE "tag_id";

-- DropTable
DROP TABLE "tag_it";

-- DropTable
DROP TABLE "tag_ja";

-- DropTable
DROP TABLE "tag_km";

-- DropTable
DROP TABLE "tag_ko";

-- DropTable
DROP TABLE "tag_lo";

-- DropTable
DROP TABLE "tag_ms";

-- DropTable
DROP TABLE "tag_nl";

-- DropTable
DROP TABLE "tag_no";

-- DropTable
DROP TABLE "tag_pl";

-- DropTable
DROP TABLE "tag_pt";

-- DropTable
DROP TABLE "tag_ru";

-- DropTable
DROP TABLE "tag_sv";

-- DropTable
DROP TABLE "tag_th";

-- DropTable
DROP TABLE "tag_tr";

-- DropTable
DROP TABLE "tag_vi";

-- DropTable
DROP TABLE "tag_zh";

-- DropTable
DROP TABLE "tool_ar";

-- DropTable
DROP TABLE "tool_cs";

-- DropTable
DROP TABLE "tool_da";

-- DropTable
DROP TABLE "tool_de";

-- DropTable
DROP TABLE "tool_en";

-- DropTable
DROP TABLE "tool_es";

-- DropTable
DROP TABLE "tool_fi";

-- DropTable
DROP TABLE "tool_fil";

-- DropTable
DROP TABLE "tool_fr";

-- DropTable
DROP TABLE "tool_he";

-- DropTable
DROP TABLE "tool_hi";

-- DropTable
DROP TABLE "tool_id";

-- DropTable
DROP TABLE "tool_it";

-- DropTable
DROP TABLE "tool_ja";

-- DropTable
DROP TABLE "tool_km";

-- DropTable
DROP TABLE "tool_ko";

-- DropTable
DROP TABLE "tool_lo";

-- DropTable
DROP TABLE "tool_ms";

-- DropTable
DROP TABLE "tool_nl";

-- DropTable
DROP TABLE "tool_no";

-- DropTable
DROP TABLE "tool_pl";

-- DropTable
DROP TABLE "tool_pt";

-- DropTable
DROP TABLE "tool_ru";

-- DropTable
DROP TABLE "tool_sv";

-- DropTable
DROP TABLE "tool_th";

-- DropTable
DROP TABLE "tool_tr";

-- DropTable
DROP TABLE "tool_vi";

-- DropTable
DROP TABLE "tool_zh";

-- DropTable
DROP TABLE "upvote_ar";

-- DropTable
DROP TABLE "upvote_cs";

-- DropTable
DROP TABLE "upvote_da";

-- DropTable
DROP TABLE "upvote_de";

-- DropTable
DROP TABLE "upvote_en";

-- DropTable
DROP TABLE "upvote_es";

-- DropTable
DROP TABLE "upvote_fi";

-- DropTable
DROP TABLE "upvote_fil";

-- DropTable
DROP TABLE "upvote_fr";

-- DropTable
DROP TABLE "upvote_he";

-- DropTable
DROP TABLE "upvote_hi";

-- DropTable
DROP TABLE "upvote_id";

-- DropTable
DROP TABLE "upvote_it";

-- DropTable
DROP TABLE "upvote_ja";

-- DropTable
DROP TABLE "upvote_km";

-- DropTable
DROP TABLE "upvote_ko";

-- DropTable
DROP TABLE "upvote_lo";

-- DropTable
DROP TABLE "upvote_ms";

-- DropTable
DROP TABLE "upvote_nl";

-- DropTable
DROP TABLE "upvote_no";

-- DropTable
DROP TABLE "upvote_pl";

-- DropTable
DROP TABLE "upvote_pt";

-- DropTable
DROP TABLE "upvote_ru";

-- DropTable
DROP TABLE "upvote_sv";

-- DropTable
DROP TABLE "upvote_th";

-- DropTable
DROP TABLE "upvote_tr";

-- DropTable
DROP TABLE "upvote_vi";

-- DropTable
DROP TABLE "upvote_zh";

-- CreateTable
CREATE TABLE "Category_ar" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_ar" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_ar" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_ar" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_ar" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_ar" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_ar" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_ar" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_ar" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_cs" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_cs" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_cs" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_cs" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_cs" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_cs" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_cs" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_cs" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_cs" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_da" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_da" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_da" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_da" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_da" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_da" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_da" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_da" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_da" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_de" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_de" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_de" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_de" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_de" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_de" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_de" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_de" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_de" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_en" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_en" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_en" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_en" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_en" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_en" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_en" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_en" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_en" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_es" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_es" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_es" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_es" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_es" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_es" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_es" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_es" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_es" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_fi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_fi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_fi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_fi" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_fi" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_fi" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_fi" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_fi" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_fi" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_fil" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_fil" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_fil" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_fil" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_fil" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_fil" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_fil" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_fil" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_fil" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_fr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_fr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_fr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_fr" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_fr" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_fr" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_fr" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_fr" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_fr" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_he" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_he" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_he" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_he" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_he" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_he" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_he" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_he" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_he" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_hi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_hi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_hi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_hi" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_hi" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_hi" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_hi" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_hi" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_hi" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_id" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_id" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_id" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_id" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_id" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_id" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_id" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_id" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_id" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_it" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_it" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_it" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_it" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_it" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_it" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_it" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_it" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_it" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_ja" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_ja" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_ja" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_ja" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_ja" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_ja" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_ja" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_ja" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_ja" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_km" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_km" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_km" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_km" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_km" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_km" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_km" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_km" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_km" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_ko" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_ko" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_ko" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_ko" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_ko" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_ko" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_ko" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_ko" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_ko" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_lo" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_lo" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_lo" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_lo" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_lo" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_lo" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_lo" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_lo" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_lo" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_ms" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_ms" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_ms" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_ms" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_ms" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_ms" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_ms" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_ms" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_ms" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_nl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_nl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_nl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_nl" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_nl" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_nl" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_nl" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_nl" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_nl" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_no" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_no" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_no" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_no" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_no" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_no" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_no" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_no" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_no" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_pl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_pl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_pl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_pl" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_pl" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_pl" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_pl" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_pl" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_pl" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_pt" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_pt" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_pt" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_pt" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_pt" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_pt" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_pt" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_pt" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_pt" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_ru" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_ru" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_ru" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_ru" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_ru" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_ru" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_ru" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_ru" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_ru" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_sv" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_sv" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_sv" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_sv" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_sv" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_sv" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_sv" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_sv" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_sv" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_th" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_th" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_th" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_th" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_th" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_th" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_th" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_th" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_th" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_tr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_tr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_tr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_tr" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_tr" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_tr" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_tr" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_tr" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_tr" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_vi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_vi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_vi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_vi" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_vi" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_vi" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_vi" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_vi" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_vi" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Category_zh" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Category_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tag_zh" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "Tag_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Tool_zh" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "locale" TEXT NOT NULL DEFAULT 'en',
    "timestamp" TEXT,
    "shortDesc" TEXT,
    "description" TEXT,
    "whatIs" TEXT,
    "howToUse" TEXT,
    "icon" TEXT,
    "logoUrl" TEXT,
    "screenshotUrl" TEXT,
    "videoUrl" TEXT,
    "images" JSONB,
    "affiliateUrl" TEXT,
    "couponCode" TEXT,
    "pricingType" "PricingType",
    "website" TEXT,
    "toolifyUrl" TEXT,
    "twitterUrl" TEXT,
    "discordUrl" TEXT,
    "productHuntUrl" TEXT,
    "socialLinks" JSONB,
    "status" "Status" NOT NULL DEFAULT 'PENDING',
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "isJustLaunched" BOOLEAN NOT NULL DEFAULT false,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "isAd" BOOLEAN NOT NULL DEFAULT false,
    "rejectionReason" TEXT,
    "monthlyTraffic" TEXT,
    "monthlyVisits" INTEGER NOT NULL DEFAULT 0,
    "collectionCount" INTEGER DEFAULT 0,
    "impressions" INTEGER NOT NULL DEFAULT 0,
    "clicksOrganic" INTEGER NOT NULL DEFAULT 0,
    "clicksPaid" INTEGER NOT NULL DEFAULT 0,
    "domainAuthority" INTEGER,
    "viewCount" INTEGER NOT NULL DEFAULT 0,
    "clickCount" INTEGER NOT NULL DEFAULT 0,
    "averageRating" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "reviewCount" INTEGER NOT NULL DEFAULT 0,
    "reviewScore" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "ratingCount" INTEGER NOT NULL DEFAULT 0,
    "upvoteCount" INTEGER NOT NULL DEFAULT 0,
    "trafficRank" INTEGER,
    "last6MonthGrowth" DOUBLE PRECISION,
    "last3MonthGrowth" DOUBLE PRECISION,
    "last1MonthGrowth" DOUBLE PRECISION,
    "trafficAnalytics" JSONB,
    "socialStats" JSONB,
    "nuxtTraffic" JSONB,
    "trafficChartData" JSONB,
    "topCountries" JSONB,
    "engagementMetrics" JSONB,
    "trafficSourcesDetailed" JSONB,
    "topKeywordsDetailed" JSONB,
    "companyInfo" JSONB,
    "coreFeatures" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "useCases" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "attributes" JSONB,
    "step1" BOOLEAN,
    "step2" BOOLEAN,
    "ownerId" TEXT,
    "createdAt" TEXT,
    "created_at_db" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Tool_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PricingPlan_zh" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "PricingPlan_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Feature_zh" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Feature_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Faq_zh" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "Faq_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Upvote_zh" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Upvote_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review_zh" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Review_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Collection_zh" (
    "id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "description" TEXT,
    "coverImage" TEXT,
    "isFeatured" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Collection_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_ar" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_ar_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_ar" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_ar_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_cs" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_cs_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_cs" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_cs_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_da" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_da_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_da" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_da_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_de" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_de_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_de" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_de_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_en" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_en_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_en" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_en_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_es" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_es_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_es" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_es_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_fi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_fi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_fi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_fi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_fil" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_fil_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_fil" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_fil_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_fr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_fr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_fr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_fr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_he" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_he_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_he" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_he_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_hi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_hi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_hi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_hi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_id" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_id_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_id" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_id_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_it" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_it_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_it" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_it_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_ja" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_ja_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_ja" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_ja_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_km" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_km_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_km" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_km_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_ko" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_ko_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_ko" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_ko_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_lo" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_lo_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_lo" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_lo_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_ms" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_ms_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_ms" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_ms_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_nl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_nl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_nl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_nl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_no" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_no_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_no" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_no_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_pl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_pl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_pl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_pl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_pt" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_pt_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_pt" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_pt_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_ru" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_ru_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_ru" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_ru_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_sv" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_sv_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_sv" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_sv_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_th" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_th_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_th" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_th_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_tr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_tr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_tr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_tr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_vi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_vi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_vi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_vi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolAlternatives_zh" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolAlternatives_zh_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCollection_zh" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCollection_zh_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE INDEX "Category_ar_handle_idx" ON "Category_ar"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_ar_handle_key" ON "Category_ar"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_ar_slug_key" ON "Tag_ar"("slug");

-- CreateIndex
CREATE INDEX "Tool_ar_slug_idx" ON "Tool_ar"("slug");

-- CreateIndex
CREATE INDEX "Tool_ar_url_idx" ON "Tool_ar"("url");

-- CreateIndex
CREATE INDEX "Tool_ar_isFeatured_idx" ON "Tool_ar"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_ar_isJustLaunched_idx" ON "Tool_ar"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_ar_isAd_idx" ON "Tool_ar"("isAd");

-- CreateIndex
CREATE INDEX "Tool_ar_trafficRank_idx" ON "Tool_ar"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_ar_ownerId_idx" ON "Tool_ar"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_ar_status_idx" ON "Tool_ar"("status");

-- CreateIndex
CREATE INDEX "Tool_ar_monthlyVisits_idx" ON "Tool_ar"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_ar_upvoteCount_idx" ON "Tool_ar"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_ar_slug_key" ON "Tool_ar"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_ar_userId_toolId_key" ON "Upvote_ar"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_ar_toolId_idx" ON "Review_ar"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_ar_userId_toolId_key" ON "Review_ar"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_ar_slug_key" ON "Collection_ar"("slug");

-- CreateIndex
CREATE INDEX "Category_cs_handle_idx" ON "Category_cs"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_cs_handle_key" ON "Category_cs"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_cs_slug_key" ON "Tag_cs"("slug");

-- CreateIndex
CREATE INDEX "Tool_cs_slug_idx" ON "Tool_cs"("slug");

-- CreateIndex
CREATE INDEX "Tool_cs_url_idx" ON "Tool_cs"("url");

-- CreateIndex
CREATE INDEX "Tool_cs_isFeatured_idx" ON "Tool_cs"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_cs_isJustLaunched_idx" ON "Tool_cs"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_cs_isAd_idx" ON "Tool_cs"("isAd");

-- CreateIndex
CREATE INDEX "Tool_cs_trafficRank_idx" ON "Tool_cs"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_cs_ownerId_idx" ON "Tool_cs"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_cs_status_idx" ON "Tool_cs"("status");

-- CreateIndex
CREATE INDEX "Tool_cs_monthlyVisits_idx" ON "Tool_cs"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_cs_upvoteCount_idx" ON "Tool_cs"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_cs_slug_key" ON "Tool_cs"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_cs_userId_toolId_key" ON "Upvote_cs"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_cs_toolId_idx" ON "Review_cs"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_cs_userId_toolId_key" ON "Review_cs"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_cs_slug_key" ON "Collection_cs"("slug");

-- CreateIndex
CREATE INDEX "Category_da_handle_idx" ON "Category_da"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_da_handle_key" ON "Category_da"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_da_slug_key" ON "Tag_da"("slug");

-- CreateIndex
CREATE INDEX "Tool_da_slug_idx" ON "Tool_da"("slug");

-- CreateIndex
CREATE INDEX "Tool_da_url_idx" ON "Tool_da"("url");

-- CreateIndex
CREATE INDEX "Tool_da_isFeatured_idx" ON "Tool_da"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_da_isJustLaunched_idx" ON "Tool_da"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_da_isAd_idx" ON "Tool_da"("isAd");

-- CreateIndex
CREATE INDEX "Tool_da_trafficRank_idx" ON "Tool_da"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_da_ownerId_idx" ON "Tool_da"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_da_status_idx" ON "Tool_da"("status");

-- CreateIndex
CREATE INDEX "Tool_da_monthlyVisits_idx" ON "Tool_da"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_da_upvoteCount_idx" ON "Tool_da"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_da_slug_key" ON "Tool_da"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_da_userId_toolId_key" ON "Upvote_da"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_da_toolId_idx" ON "Review_da"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_da_userId_toolId_key" ON "Review_da"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_da_slug_key" ON "Collection_da"("slug");

-- CreateIndex
CREATE INDEX "Category_de_handle_idx" ON "Category_de"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_de_handle_key" ON "Category_de"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_de_slug_key" ON "Tag_de"("slug");

-- CreateIndex
CREATE INDEX "Tool_de_slug_idx" ON "Tool_de"("slug");

-- CreateIndex
CREATE INDEX "Tool_de_url_idx" ON "Tool_de"("url");

-- CreateIndex
CREATE INDEX "Tool_de_isFeatured_idx" ON "Tool_de"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_de_isJustLaunched_idx" ON "Tool_de"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_de_isAd_idx" ON "Tool_de"("isAd");

-- CreateIndex
CREATE INDEX "Tool_de_trafficRank_idx" ON "Tool_de"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_de_ownerId_idx" ON "Tool_de"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_de_status_idx" ON "Tool_de"("status");

-- CreateIndex
CREATE INDEX "Tool_de_monthlyVisits_idx" ON "Tool_de"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_de_upvoteCount_idx" ON "Tool_de"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_de_slug_key" ON "Tool_de"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_de_userId_toolId_key" ON "Upvote_de"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_de_toolId_idx" ON "Review_de"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_de_userId_toolId_key" ON "Review_de"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_de_slug_key" ON "Collection_de"("slug");

-- CreateIndex
CREATE INDEX "Category_en_handle_idx" ON "Category_en"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_en_handle_key" ON "Category_en"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_en_slug_key" ON "Tag_en"("slug");

-- CreateIndex
CREATE INDEX "Tool_en_slug_idx" ON "Tool_en"("slug");

-- CreateIndex
CREATE INDEX "Tool_en_url_idx" ON "Tool_en"("url");

-- CreateIndex
CREATE INDEX "Tool_en_isFeatured_idx" ON "Tool_en"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_en_isJustLaunched_idx" ON "Tool_en"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_en_isAd_idx" ON "Tool_en"("isAd");

-- CreateIndex
CREATE INDEX "Tool_en_trafficRank_idx" ON "Tool_en"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_en_ownerId_idx" ON "Tool_en"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_en_status_idx" ON "Tool_en"("status");

-- CreateIndex
CREATE INDEX "Tool_en_monthlyVisits_idx" ON "Tool_en"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_en_upvoteCount_idx" ON "Tool_en"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_en_slug_key" ON "Tool_en"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_en_userId_toolId_key" ON "Upvote_en"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_en_toolId_idx" ON "Review_en"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_en_userId_toolId_key" ON "Review_en"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_en_slug_key" ON "Collection_en"("slug");

-- CreateIndex
CREATE INDEX "Category_es_handle_idx" ON "Category_es"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_es_handle_key" ON "Category_es"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_es_slug_key" ON "Tag_es"("slug");

-- CreateIndex
CREATE INDEX "Tool_es_slug_idx" ON "Tool_es"("slug");

-- CreateIndex
CREATE INDEX "Tool_es_url_idx" ON "Tool_es"("url");

-- CreateIndex
CREATE INDEX "Tool_es_isFeatured_idx" ON "Tool_es"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_es_isJustLaunched_idx" ON "Tool_es"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_es_isAd_idx" ON "Tool_es"("isAd");

-- CreateIndex
CREATE INDEX "Tool_es_trafficRank_idx" ON "Tool_es"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_es_ownerId_idx" ON "Tool_es"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_es_status_idx" ON "Tool_es"("status");

-- CreateIndex
CREATE INDEX "Tool_es_monthlyVisits_idx" ON "Tool_es"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_es_upvoteCount_idx" ON "Tool_es"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_es_slug_key" ON "Tool_es"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_es_userId_toolId_key" ON "Upvote_es"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_es_toolId_idx" ON "Review_es"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_es_userId_toolId_key" ON "Review_es"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_es_slug_key" ON "Collection_es"("slug");

-- CreateIndex
CREATE INDEX "Category_fi_handle_idx" ON "Category_fi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_fi_handle_key" ON "Category_fi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_fi_slug_key" ON "Tag_fi"("slug");

-- CreateIndex
CREATE INDEX "Tool_fi_slug_idx" ON "Tool_fi"("slug");

-- CreateIndex
CREATE INDEX "Tool_fi_url_idx" ON "Tool_fi"("url");

-- CreateIndex
CREATE INDEX "Tool_fi_isFeatured_idx" ON "Tool_fi"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_fi_isJustLaunched_idx" ON "Tool_fi"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_fi_isAd_idx" ON "Tool_fi"("isAd");

-- CreateIndex
CREATE INDEX "Tool_fi_trafficRank_idx" ON "Tool_fi"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_fi_ownerId_idx" ON "Tool_fi"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_fi_status_idx" ON "Tool_fi"("status");

-- CreateIndex
CREATE INDEX "Tool_fi_monthlyVisits_idx" ON "Tool_fi"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_fi_upvoteCount_idx" ON "Tool_fi"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_fi_slug_key" ON "Tool_fi"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_fi_userId_toolId_key" ON "Upvote_fi"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_fi_toolId_idx" ON "Review_fi"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_fi_userId_toolId_key" ON "Review_fi"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_fi_slug_key" ON "Collection_fi"("slug");

-- CreateIndex
CREATE INDEX "Category_fil_handle_idx" ON "Category_fil"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_fil_handle_key" ON "Category_fil"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_fil_slug_key" ON "Tag_fil"("slug");

-- CreateIndex
CREATE INDEX "Tool_fil_slug_idx" ON "Tool_fil"("slug");

-- CreateIndex
CREATE INDEX "Tool_fil_url_idx" ON "Tool_fil"("url");

-- CreateIndex
CREATE INDEX "Tool_fil_isFeatured_idx" ON "Tool_fil"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_fil_isJustLaunched_idx" ON "Tool_fil"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_fil_isAd_idx" ON "Tool_fil"("isAd");

-- CreateIndex
CREATE INDEX "Tool_fil_trafficRank_idx" ON "Tool_fil"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_fil_ownerId_idx" ON "Tool_fil"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_fil_status_idx" ON "Tool_fil"("status");

-- CreateIndex
CREATE INDEX "Tool_fil_monthlyVisits_idx" ON "Tool_fil"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_fil_upvoteCount_idx" ON "Tool_fil"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_fil_slug_key" ON "Tool_fil"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_fil_userId_toolId_key" ON "Upvote_fil"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_fil_toolId_idx" ON "Review_fil"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_fil_userId_toolId_key" ON "Review_fil"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_fil_slug_key" ON "Collection_fil"("slug");

-- CreateIndex
CREATE INDEX "Category_fr_handle_idx" ON "Category_fr"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_fr_handle_key" ON "Category_fr"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_fr_slug_key" ON "Tag_fr"("slug");

-- CreateIndex
CREATE INDEX "Tool_fr_slug_idx" ON "Tool_fr"("slug");

-- CreateIndex
CREATE INDEX "Tool_fr_url_idx" ON "Tool_fr"("url");

-- CreateIndex
CREATE INDEX "Tool_fr_isFeatured_idx" ON "Tool_fr"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_fr_isJustLaunched_idx" ON "Tool_fr"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_fr_isAd_idx" ON "Tool_fr"("isAd");

-- CreateIndex
CREATE INDEX "Tool_fr_trafficRank_idx" ON "Tool_fr"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_fr_ownerId_idx" ON "Tool_fr"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_fr_status_idx" ON "Tool_fr"("status");

-- CreateIndex
CREATE INDEX "Tool_fr_monthlyVisits_idx" ON "Tool_fr"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_fr_upvoteCount_idx" ON "Tool_fr"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_fr_slug_key" ON "Tool_fr"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_fr_userId_toolId_key" ON "Upvote_fr"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_fr_toolId_idx" ON "Review_fr"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_fr_userId_toolId_key" ON "Review_fr"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_fr_slug_key" ON "Collection_fr"("slug");

-- CreateIndex
CREATE INDEX "Category_he_handle_idx" ON "Category_he"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_he_handle_key" ON "Category_he"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_he_slug_key" ON "Tag_he"("slug");

-- CreateIndex
CREATE INDEX "Tool_he_slug_idx" ON "Tool_he"("slug");

-- CreateIndex
CREATE INDEX "Tool_he_url_idx" ON "Tool_he"("url");

-- CreateIndex
CREATE INDEX "Tool_he_isFeatured_idx" ON "Tool_he"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_he_isJustLaunched_idx" ON "Tool_he"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_he_isAd_idx" ON "Tool_he"("isAd");

-- CreateIndex
CREATE INDEX "Tool_he_trafficRank_idx" ON "Tool_he"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_he_ownerId_idx" ON "Tool_he"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_he_status_idx" ON "Tool_he"("status");

-- CreateIndex
CREATE INDEX "Tool_he_monthlyVisits_idx" ON "Tool_he"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_he_upvoteCount_idx" ON "Tool_he"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_he_slug_key" ON "Tool_he"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_he_userId_toolId_key" ON "Upvote_he"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_he_toolId_idx" ON "Review_he"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_he_userId_toolId_key" ON "Review_he"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_he_slug_key" ON "Collection_he"("slug");

-- CreateIndex
CREATE INDEX "Category_hi_handle_idx" ON "Category_hi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_hi_handle_key" ON "Category_hi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_hi_slug_key" ON "Tag_hi"("slug");

-- CreateIndex
CREATE INDEX "Tool_hi_slug_idx" ON "Tool_hi"("slug");

-- CreateIndex
CREATE INDEX "Tool_hi_url_idx" ON "Tool_hi"("url");

-- CreateIndex
CREATE INDEX "Tool_hi_isFeatured_idx" ON "Tool_hi"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_hi_isJustLaunched_idx" ON "Tool_hi"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_hi_isAd_idx" ON "Tool_hi"("isAd");

-- CreateIndex
CREATE INDEX "Tool_hi_trafficRank_idx" ON "Tool_hi"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_hi_ownerId_idx" ON "Tool_hi"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_hi_status_idx" ON "Tool_hi"("status");

-- CreateIndex
CREATE INDEX "Tool_hi_monthlyVisits_idx" ON "Tool_hi"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_hi_upvoteCount_idx" ON "Tool_hi"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_hi_slug_key" ON "Tool_hi"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_hi_userId_toolId_key" ON "Upvote_hi"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_hi_toolId_idx" ON "Review_hi"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_hi_userId_toolId_key" ON "Review_hi"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_hi_slug_key" ON "Collection_hi"("slug");

-- CreateIndex
CREATE INDEX "Category_id_handle_idx" ON "Category_id"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_id_handle_key" ON "Category_id"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_id_slug_key" ON "Tag_id"("slug");

-- CreateIndex
CREATE INDEX "Tool_id_slug_idx" ON "Tool_id"("slug");

-- CreateIndex
CREATE INDEX "Tool_id_url_idx" ON "Tool_id"("url");

-- CreateIndex
CREATE INDEX "Tool_id_isFeatured_idx" ON "Tool_id"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_id_isJustLaunched_idx" ON "Tool_id"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_id_isAd_idx" ON "Tool_id"("isAd");

-- CreateIndex
CREATE INDEX "Tool_id_trafficRank_idx" ON "Tool_id"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_id_ownerId_idx" ON "Tool_id"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_id_status_idx" ON "Tool_id"("status");

-- CreateIndex
CREATE INDEX "Tool_id_monthlyVisits_idx" ON "Tool_id"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_id_upvoteCount_idx" ON "Tool_id"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_id_slug_key" ON "Tool_id"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_id_userId_toolId_key" ON "Upvote_id"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_id_toolId_idx" ON "Review_id"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_id_userId_toolId_key" ON "Review_id"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_id_slug_key" ON "Collection_id"("slug");

-- CreateIndex
CREATE INDEX "Category_it_handle_idx" ON "Category_it"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_it_handle_key" ON "Category_it"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_it_slug_key" ON "Tag_it"("slug");

-- CreateIndex
CREATE INDEX "Tool_it_slug_idx" ON "Tool_it"("slug");

-- CreateIndex
CREATE INDEX "Tool_it_url_idx" ON "Tool_it"("url");

-- CreateIndex
CREATE INDEX "Tool_it_isFeatured_idx" ON "Tool_it"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_it_isJustLaunched_idx" ON "Tool_it"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_it_isAd_idx" ON "Tool_it"("isAd");

-- CreateIndex
CREATE INDEX "Tool_it_trafficRank_idx" ON "Tool_it"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_it_ownerId_idx" ON "Tool_it"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_it_status_idx" ON "Tool_it"("status");

-- CreateIndex
CREATE INDEX "Tool_it_monthlyVisits_idx" ON "Tool_it"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_it_upvoteCount_idx" ON "Tool_it"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_it_slug_key" ON "Tool_it"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_it_userId_toolId_key" ON "Upvote_it"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_it_toolId_idx" ON "Review_it"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_it_userId_toolId_key" ON "Review_it"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_it_slug_key" ON "Collection_it"("slug");

-- CreateIndex
CREATE INDEX "Category_ja_handle_idx" ON "Category_ja"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_ja_handle_key" ON "Category_ja"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_ja_slug_key" ON "Tag_ja"("slug");

-- CreateIndex
CREATE INDEX "Tool_ja_slug_idx" ON "Tool_ja"("slug");

-- CreateIndex
CREATE INDEX "Tool_ja_url_idx" ON "Tool_ja"("url");

-- CreateIndex
CREATE INDEX "Tool_ja_isFeatured_idx" ON "Tool_ja"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_ja_isJustLaunched_idx" ON "Tool_ja"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_ja_isAd_idx" ON "Tool_ja"("isAd");

-- CreateIndex
CREATE INDEX "Tool_ja_trafficRank_idx" ON "Tool_ja"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_ja_ownerId_idx" ON "Tool_ja"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_ja_status_idx" ON "Tool_ja"("status");

-- CreateIndex
CREATE INDEX "Tool_ja_monthlyVisits_idx" ON "Tool_ja"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_ja_upvoteCount_idx" ON "Tool_ja"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_ja_slug_key" ON "Tool_ja"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_ja_userId_toolId_key" ON "Upvote_ja"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_ja_toolId_idx" ON "Review_ja"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_ja_userId_toolId_key" ON "Review_ja"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_ja_slug_key" ON "Collection_ja"("slug");

-- CreateIndex
CREATE INDEX "Category_km_handle_idx" ON "Category_km"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_km_handle_key" ON "Category_km"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_km_slug_key" ON "Tag_km"("slug");

-- CreateIndex
CREATE INDEX "Tool_km_slug_idx" ON "Tool_km"("slug");

-- CreateIndex
CREATE INDEX "Tool_km_url_idx" ON "Tool_km"("url");

-- CreateIndex
CREATE INDEX "Tool_km_isFeatured_idx" ON "Tool_km"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_km_isJustLaunched_idx" ON "Tool_km"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_km_isAd_idx" ON "Tool_km"("isAd");

-- CreateIndex
CREATE INDEX "Tool_km_trafficRank_idx" ON "Tool_km"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_km_ownerId_idx" ON "Tool_km"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_km_status_idx" ON "Tool_km"("status");

-- CreateIndex
CREATE INDEX "Tool_km_monthlyVisits_idx" ON "Tool_km"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_km_upvoteCount_idx" ON "Tool_km"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_km_slug_key" ON "Tool_km"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_km_userId_toolId_key" ON "Upvote_km"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_km_toolId_idx" ON "Review_km"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_km_userId_toolId_key" ON "Review_km"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_km_slug_key" ON "Collection_km"("slug");

-- CreateIndex
CREATE INDEX "Category_ko_handle_idx" ON "Category_ko"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_ko_handle_key" ON "Category_ko"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_ko_slug_key" ON "Tag_ko"("slug");

-- CreateIndex
CREATE INDEX "Tool_ko_slug_idx" ON "Tool_ko"("slug");

-- CreateIndex
CREATE INDEX "Tool_ko_url_idx" ON "Tool_ko"("url");

-- CreateIndex
CREATE INDEX "Tool_ko_isFeatured_idx" ON "Tool_ko"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_ko_isJustLaunched_idx" ON "Tool_ko"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_ko_isAd_idx" ON "Tool_ko"("isAd");

-- CreateIndex
CREATE INDEX "Tool_ko_trafficRank_idx" ON "Tool_ko"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_ko_ownerId_idx" ON "Tool_ko"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_ko_status_idx" ON "Tool_ko"("status");

-- CreateIndex
CREATE INDEX "Tool_ko_monthlyVisits_idx" ON "Tool_ko"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_ko_upvoteCount_idx" ON "Tool_ko"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_ko_slug_key" ON "Tool_ko"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_ko_userId_toolId_key" ON "Upvote_ko"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_ko_toolId_idx" ON "Review_ko"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_ko_userId_toolId_key" ON "Review_ko"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_ko_slug_key" ON "Collection_ko"("slug");

-- CreateIndex
CREATE INDEX "Category_lo_handle_idx" ON "Category_lo"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_lo_handle_key" ON "Category_lo"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_lo_slug_key" ON "Tag_lo"("slug");

-- CreateIndex
CREATE INDEX "Tool_lo_slug_idx" ON "Tool_lo"("slug");

-- CreateIndex
CREATE INDEX "Tool_lo_url_idx" ON "Tool_lo"("url");

-- CreateIndex
CREATE INDEX "Tool_lo_isFeatured_idx" ON "Tool_lo"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_lo_isJustLaunched_idx" ON "Tool_lo"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_lo_isAd_idx" ON "Tool_lo"("isAd");

-- CreateIndex
CREATE INDEX "Tool_lo_trafficRank_idx" ON "Tool_lo"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_lo_ownerId_idx" ON "Tool_lo"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_lo_status_idx" ON "Tool_lo"("status");

-- CreateIndex
CREATE INDEX "Tool_lo_monthlyVisits_idx" ON "Tool_lo"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_lo_upvoteCount_idx" ON "Tool_lo"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_lo_slug_key" ON "Tool_lo"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_lo_userId_toolId_key" ON "Upvote_lo"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_lo_toolId_idx" ON "Review_lo"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_lo_userId_toolId_key" ON "Review_lo"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_lo_slug_key" ON "Collection_lo"("slug");

-- CreateIndex
CREATE INDEX "Category_ms_handle_idx" ON "Category_ms"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_ms_handle_key" ON "Category_ms"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_ms_slug_key" ON "Tag_ms"("slug");

-- CreateIndex
CREATE INDEX "Tool_ms_slug_idx" ON "Tool_ms"("slug");

-- CreateIndex
CREATE INDEX "Tool_ms_url_idx" ON "Tool_ms"("url");

-- CreateIndex
CREATE INDEX "Tool_ms_isFeatured_idx" ON "Tool_ms"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_ms_isJustLaunched_idx" ON "Tool_ms"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_ms_isAd_idx" ON "Tool_ms"("isAd");

-- CreateIndex
CREATE INDEX "Tool_ms_trafficRank_idx" ON "Tool_ms"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_ms_ownerId_idx" ON "Tool_ms"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_ms_status_idx" ON "Tool_ms"("status");

-- CreateIndex
CREATE INDEX "Tool_ms_monthlyVisits_idx" ON "Tool_ms"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_ms_upvoteCount_idx" ON "Tool_ms"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_ms_slug_key" ON "Tool_ms"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_ms_userId_toolId_key" ON "Upvote_ms"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_ms_toolId_idx" ON "Review_ms"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_ms_userId_toolId_key" ON "Review_ms"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_ms_slug_key" ON "Collection_ms"("slug");

-- CreateIndex
CREATE INDEX "Category_nl_handle_idx" ON "Category_nl"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_nl_handle_key" ON "Category_nl"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_nl_slug_key" ON "Tag_nl"("slug");

-- CreateIndex
CREATE INDEX "Tool_nl_slug_idx" ON "Tool_nl"("slug");

-- CreateIndex
CREATE INDEX "Tool_nl_url_idx" ON "Tool_nl"("url");

-- CreateIndex
CREATE INDEX "Tool_nl_isFeatured_idx" ON "Tool_nl"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_nl_isJustLaunched_idx" ON "Tool_nl"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_nl_isAd_idx" ON "Tool_nl"("isAd");

-- CreateIndex
CREATE INDEX "Tool_nl_trafficRank_idx" ON "Tool_nl"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_nl_ownerId_idx" ON "Tool_nl"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_nl_status_idx" ON "Tool_nl"("status");

-- CreateIndex
CREATE INDEX "Tool_nl_monthlyVisits_idx" ON "Tool_nl"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_nl_upvoteCount_idx" ON "Tool_nl"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_nl_slug_key" ON "Tool_nl"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_nl_userId_toolId_key" ON "Upvote_nl"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_nl_toolId_idx" ON "Review_nl"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_nl_userId_toolId_key" ON "Review_nl"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_nl_slug_key" ON "Collection_nl"("slug");

-- CreateIndex
CREATE INDEX "Category_no_handle_idx" ON "Category_no"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_no_handle_key" ON "Category_no"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_no_slug_key" ON "Tag_no"("slug");

-- CreateIndex
CREATE INDEX "Tool_no_slug_idx" ON "Tool_no"("slug");

-- CreateIndex
CREATE INDEX "Tool_no_url_idx" ON "Tool_no"("url");

-- CreateIndex
CREATE INDEX "Tool_no_isFeatured_idx" ON "Tool_no"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_no_isJustLaunched_idx" ON "Tool_no"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_no_isAd_idx" ON "Tool_no"("isAd");

-- CreateIndex
CREATE INDEX "Tool_no_trafficRank_idx" ON "Tool_no"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_no_ownerId_idx" ON "Tool_no"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_no_status_idx" ON "Tool_no"("status");

-- CreateIndex
CREATE INDEX "Tool_no_monthlyVisits_idx" ON "Tool_no"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_no_upvoteCount_idx" ON "Tool_no"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_no_slug_key" ON "Tool_no"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_no_userId_toolId_key" ON "Upvote_no"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_no_toolId_idx" ON "Review_no"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_no_userId_toolId_key" ON "Review_no"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_no_slug_key" ON "Collection_no"("slug");

-- CreateIndex
CREATE INDEX "Category_pl_handle_idx" ON "Category_pl"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_pl_handle_key" ON "Category_pl"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_pl_slug_key" ON "Tag_pl"("slug");

-- CreateIndex
CREATE INDEX "Tool_pl_slug_idx" ON "Tool_pl"("slug");

-- CreateIndex
CREATE INDEX "Tool_pl_url_idx" ON "Tool_pl"("url");

-- CreateIndex
CREATE INDEX "Tool_pl_isFeatured_idx" ON "Tool_pl"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_pl_isJustLaunched_idx" ON "Tool_pl"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_pl_isAd_idx" ON "Tool_pl"("isAd");

-- CreateIndex
CREATE INDEX "Tool_pl_trafficRank_idx" ON "Tool_pl"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_pl_ownerId_idx" ON "Tool_pl"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_pl_status_idx" ON "Tool_pl"("status");

-- CreateIndex
CREATE INDEX "Tool_pl_monthlyVisits_idx" ON "Tool_pl"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_pl_upvoteCount_idx" ON "Tool_pl"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_pl_slug_key" ON "Tool_pl"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_pl_userId_toolId_key" ON "Upvote_pl"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_pl_toolId_idx" ON "Review_pl"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_pl_userId_toolId_key" ON "Review_pl"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_pl_slug_key" ON "Collection_pl"("slug");

-- CreateIndex
CREATE INDEX "Category_pt_handle_idx" ON "Category_pt"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_pt_handle_key" ON "Category_pt"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_pt_slug_key" ON "Tag_pt"("slug");

-- CreateIndex
CREATE INDEX "Tool_pt_slug_idx" ON "Tool_pt"("slug");

-- CreateIndex
CREATE INDEX "Tool_pt_url_idx" ON "Tool_pt"("url");

-- CreateIndex
CREATE INDEX "Tool_pt_isFeatured_idx" ON "Tool_pt"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_pt_isJustLaunched_idx" ON "Tool_pt"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_pt_isAd_idx" ON "Tool_pt"("isAd");

-- CreateIndex
CREATE INDEX "Tool_pt_trafficRank_idx" ON "Tool_pt"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_pt_ownerId_idx" ON "Tool_pt"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_pt_status_idx" ON "Tool_pt"("status");

-- CreateIndex
CREATE INDEX "Tool_pt_monthlyVisits_idx" ON "Tool_pt"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_pt_upvoteCount_idx" ON "Tool_pt"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_pt_slug_key" ON "Tool_pt"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_pt_userId_toolId_key" ON "Upvote_pt"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_pt_toolId_idx" ON "Review_pt"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_pt_userId_toolId_key" ON "Review_pt"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_pt_slug_key" ON "Collection_pt"("slug");

-- CreateIndex
CREATE INDEX "Category_ru_handle_idx" ON "Category_ru"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_ru_handle_key" ON "Category_ru"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_ru_slug_key" ON "Tag_ru"("slug");

-- CreateIndex
CREATE INDEX "Tool_ru_slug_idx" ON "Tool_ru"("slug");

-- CreateIndex
CREATE INDEX "Tool_ru_url_idx" ON "Tool_ru"("url");

-- CreateIndex
CREATE INDEX "Tool_ru_isFeatured_idx" ON "Tool_ru"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_ru_isJustLaunched_idx" ON "Tool_ru"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_ru_isAd_idx" ON "Tool_ru"("isAd");

-- CreateIndex
CREATE INDEX "Tool_ru_trafficRank_idx" ON "Tool_ru"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_ru_ownerId_idx" ON "Tool_ru"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_ru_status_idx" ON "Tool_ru"("status");

-- CreateIndex
CREATE INDEX "Tool_ru_monthlyVisits_idx" ON "Tool_ru"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_ru_upvoteCount_idx" ON "Tool_ru"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_ru_slug_key" ON "Tool_ru"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_ru_userId_toolId_key" ON "Upvote_ru"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_ru_toolId_idx" ON "Review_ru"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_ru_userId_toolId_key" ON "Review_ru"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_ru_slug_key" ON "Collection_ru"("slug");

-- CreateIndex
CREATE INDEX "Category_sv_handle_idx" ON "Category_sv"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_sv_handle_key" ON "Category_sv"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_sv_slug_key" ON "Tag_sv"("slug");

-- CreateIndex
CREATE INDEX "Tool_sv_slug_idx" ON "Tool_sv"("slug");

-- CreateIndex
CREATE INDEX "Tool_sv_url_idx" ON "Tool_sv"("url");

-- CreateIndex
CREATE INDEX "Tool_sv_isFeatured_idx" ON "Tool_sv"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_sv_isJustLaunched_idx" ON "Tool_sv"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_sv_isAd_idx" ON "Tool_sv"("isAd");

-- CreateIndex
CREATE INDEX "Tool_sv_trafficRank_idx" ON "Tool_sv"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_sv_ownerId_idx" ON "Tool_sv"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_sv_status_idx" ON "Tool_sv"("status");

-- CreateIndex
CREATE INDEX "Tool_sv_monthlyVisits_idx" ON "Tool_sv"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_sv_upvoteCount_idx" ON "Tool_sv"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_sv_slug_key" ON "Tool_sv"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_sv_userId_toolId_key" ON "Upvote_sv"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_sv_toolId_idx" ON "Review_sv"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_sv_userId_toolId_key" ON "Review_sv"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_sv_slug_key" ON "Collection_sv"("slug");

-- CreateIndex
CREATE INDEX "Category_th_handle_idx" ON "Category_th"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_th_handle_key" ON "Category_th"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_th_slug_key" ON "Tag_th"("slug");

-- CreateIndex
CREATE INDEX "Tool_th_slug_idx" ON "Tool_th"("slug");

-- CreateIndex
CREATE INDEX "Tool_th_url_idx" ON "Tool_th"("url");

-- CreateIndex
CREATE INDEX "Tool_th_isFeatured_idx" ON "Tool_th"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_th_isJustLaunched_idx" ON "Tool_th"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_th_isAd_idx" ON "Tool_th"("isAd");

-- CreateIndex
CREATE INDEX "Tool_th_trafficRank_idx" ON "Tool_th"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_th_ownerId_idx" ON "Tool_th"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_th_status_idx" ON "Tool_th"("status");

-- CreateIndex
CREATE INDEX "Tool_th_monthlyVisits_idx" ON "Tool_th"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_th_upvoteCount_idx" ON "Tool_th"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_th_slug_key" ON "Tool_th"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_th_userId_toolId_key" ON "Upvote_th"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_th_toolId_idx" ON "Review_th"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_th_userId_toolId_key" ON "Review_th"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_th_slug_key" ON "Collection_th"("slug");

-- CreateIndex
CREATE INDEX "Category_tr_handle_idx" ON "Category_tr"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_tr_handle_key" ON "Category_tr"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_tr_slug_key" ON "Tag_tr"("slug");

-- CreateIndex
CREATE INDEX "Tool_tr_slug_idx" ON "Tool_tr"("slug");

-- CreateIndex
CREATE INDEX "Tool_tr_url_idx" ON "Tool_tr"("url");

-- CreateIndex
CREATE INDEX "Tool_tr_isFeatured_idx" ON "Tool_tr"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_tr_isJustLaunched_idx" ON "Tool_tr"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_tr_isAd_idx" ON "Tool_tr"("isAd");

-- CreateIndex
CREATE INDEX "Tool_tr_trafficRank_idx" ON "Tool_tr"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_tr_ownerId_idx" ON "Tool_tr"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_tr_status_idx" ON "Tool_tr"("status");

-- CreateIndex
CREATE INDEX "Tool_tr_monthlyVisits_idx" ON "Tool_tr"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_tr_upvoteCount_idx" ON "Tool_tr"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_tr_slug_key" ON "Tool_tr"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_tr_userId_toolId_key" ON "Upvote_tr"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_tr_toolId_idx" ON "Review_tr"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_tr_userId_toolId_key" ON "Review_tr"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_tr_slug_key" ON "Collection_tr"("slug");

-- CreateIndex
CREATE INDEX "Category_vi_handle_idx" ON "Category_vi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_vi_handle_key" ON "Category_vi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_vi_slug_key" ON "Tag_vi"("slug");

-- CreateIndex
CREATE INDEX "Tool_vi_slug_idx" ON "Tool_vi"("slug");

-- CreateIndex
CREATE INDEX "Tool_vi_url_idx" ON "Tool_vi"("url");

-- CreateIndex
CREATE INDEX "Tool_vi_isFeatured_idx" ON "Tool_vi"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_vi_isJustLaunched_idx" ON "Tool_vi"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_vi_isAd_idx" ON "Tool_vi"("isAd");

-- CreateIndex
CREATE INDEX "Tool_vi_trafficRank_idx" ON "Tool_vi"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_vi_ownerId_idx" ON "Tool_vi"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_vi_status_idx" ON "Tool_vi"("status");

-- CreateIndex
CREATE INDEX "Tool_vi_monthlyVisits_idx" ON "Tool_vi"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_vi_upvoteCount_idx" ON "Tool_vi"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_vi_slug_key" ON "Tool_vi"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_vi_userId_toolId_key" ON "Upvote_vi"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_vi_toolId_idx" ON "Review_vi"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_vi_userId_toolId_key" ON "Review_vi"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_vi_slug_key" ON "Collection_vi"("slug");

-- CreateIndex
CREATE INDEX "Category_zh_handle_idx" ON "Category_zh"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Category_zh_handle_key" ON "Category_zh"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "Tag_zh_slug_key" ON "Tag_zh"("slug");

-- CreateIndex
CREATE INDEX "Tool_zh_slug_idx" ON "Tool_zh"("slug");

-- CreateIndex
CREATE INDEX "Tool_zh_url_idx" ON "Tool_zh"("url");

-- CreateIndex
CREATE INDEX "Tool_zh_isFeatured_idx" ON "Tool_zh"("isFeatured");

-- CreateIndex
CREATE INDEX "Tool_zh_isJustLaunched_idx" ON "Tool_zh"("isJustLaunched");

-- CreateIndex
CREATE INDEX "Tool_zh_isAd_idx" ON "Tool_zh"("isAd");

-- CreateIndex
CREATE INDEX "Tool_zh_trafficRank_idx" ON "Tool_zh"("trafficRank");

-- CreateIndex
CREATE INDEX "Tool_zh_ownerId_idx" ON "Tool_zh"("ownerId");

-- CreateIndex
CREATE INDEX "Tool_zh_status_idx" ON "Tool_zh"("status");

-- CreateIndex
CREATE INDEX "Tool_zh_monthlyVisits_idx" ON "Tool_zh"("monthlyVisits");

-- CreateIndex
CREATE INDEX "Tool_zh_upvoteCount_idx" ON "Tool_zh"("upvoteCount");

-- CreateIndex
CREATE UNIQUE INDEX "Tool_zh_slug_key" ON "Tool_zh"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "Upvote_zh_userId_toolId_key" ON "Upvote_zh"("userId", "toolId");

-- CreateIndex
CREATE INDEX "Review_zh_toolId_idx" ON "Review_zh"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Review_zh_userId_toolId_key" ON "Review_zh"("userId", "toolId");

-- CreateIndex
CREATE UNIQUE INDEX "Collection_zh_slug_key" ON "Collection_zh"("slug");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_ar_B_index" ON "_ToolAlternatives_ar"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_ar_B_index" ON "_ToolToCollection_ar"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_cs_B_index" ON "_ToolAlternatives_cs"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_cs_B_index" ON "_ToolToCollection_cs"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_da_B_index" ON "_ToolAlternatives_da"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_da_B_index" ON "_ToolToCollection_da"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_de_B_index" ON "_ToolAlternatives_de"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_de_B_index" ON "_ToolToCollection_de"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_en_B_index" ON "_ToolAlternatives_en"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_en_B_index" ON "_ToolToCollection_en"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_es_B_index" ON "_ToolAlternatives_es"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_es_B_index" ON "_ToolToCollection_es"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_fi_B_index" ON "_ToolAlternatives_fi"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_fi_B_index" ON "_ToolToCollection_fi"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_fil_B_index" ON "_ToolAlternatives_fil"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_fil_B_index" ON "_ToolToCollection_fil"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_fr_B_index" ON "_ToolAlternatives_fr"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_fr_B_index" ON "_ToolToCollection_fr"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_he_B_index" ON "_ToolAlternatives_he"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_he_B_index" ON "_ToolToCollection_he"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_hi_B_index" ON "_ToolAlternatives_hi"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_hi_B_index" ON "_ToolToCollection_hi"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_id_B_index" ON "_ToolAlternatives_id"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_id_B_index" ON "_ToolToCollection_id"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_it_B_index" ON "_ToolAlternatives_it"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_it_B_index" ON "_ToolToCollection_it"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_ja_B_index" ON "_ToolAlternatives_ja"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_ja_B_index" ON "_ToolToCollection_ja"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_km_B_index" ON "_ToolAlternatives_km"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_km_B_index" ON "_ToolToCollection_km"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_ko_B_index" ON "_ToolAlternatives_ko"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_ko_B_index" ON "_ToolToCollection_ko"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_lo_B_index" ON "_ToolAlternatives_lo"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_lo_B_index" ON "_ToolToCollection_lo"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_ms_B_index" ON "_ToolAlternatives_ms"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_ms_B_index" ON "_ToolToCollection_ms"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_nl_B_index" ON "_ToolAlternatives_nl"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_nl_B_index" ON "_ToolToCollection_nl"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_no_B_index" ON "_ToolAlternatives_no"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_no_B_index" ON "_ToolToCollection_no"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_pl_B_index" ON "_ToolAlternatives_pl"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_pl_B_index" ON "_ToolToCollection_pl"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_pt_B_index" ON "_ToolAlternatives_pt"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_pt_B_index" ON "_ToolToCollection_pt"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_ru_B_index" ON "_ToolAlternatives_ru"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_ru_B_index" ON "_ToolToCollection_ru"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_sv_B_index" ON "_ToolAlternatives_sv"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_sv_B_index" ON "_ToolToCollection_sv"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_th_B_index" ON "_ToolAlternatives_th"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_th_B_index" ON "_ToolToCollection_th"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_tr_B_index" ON "_ToolAlternatives_tr"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_tr_B_index" ON "_ToolToCollection_tr"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_vi_B_index" ON "_ToolAlternatives_vi"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_vi_B_index" ON "_ToolToCollection_vi"("B");

-- CreateIndex
CREATE INDEX "_ToolAlternatives_zh_B_index" ON "_ToolAlternatives_zh"("B");

-- CreateIndex
CREATE INDEX "_ToolToCollection_zh_B_index" ON "_ToolToCollection_zh"("B");

-- AddForeignKey
ALTER TABLE "Category_ar" ADD CONSTRAINT "Category_ar_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_ar"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_ar" ADD CONSTRAINT "PricingPlan_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_ar" ADD CONSTRAINT "Feature_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_ar" ADD CONSTRAINT "Faq_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_ar" ADD CONSTRAINT "Upvote_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_ar" ADD CONSTRAINT "Review_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_cs" ADD CONSTRAINT "Category_cs_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_cs"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_cs" ADD CONSTRAINT "PricingPlan_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_cs" ADD CONSTRAINT "Feature_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_cs" ADD CONSTRAINT "Faq_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_cs" ADD CONSTRAINT "Upvote_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_cs" ADD CONSTRAINT "Review_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_da" ADD CONSTRAINT "Category_da_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_da"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_da" ADD CONSTRAINT "PricingPlan_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_da" ADD CONSTRAINT "Feature_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_da" ADD CONSTRAINT "Faq_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_da" ADD CONSTRAINT "Upvote_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_da" ADD CONSTRAINT "Review_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_de" ADD CONSTRAINT "Category_de_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_de"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_de" ADD CONSTRAINT "PricingPlan_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_de" ADD CONSTRAINT "Feature_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_de" ADD CONSTRAINT "Faq_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_de" ADD CONSTRAINT "Upvote_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_de" ADD CONSTRAINT "Review_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_en" ADD CONSTRAINT "Category_en_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_en"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_en" ADD CONSTRAINT "PricingPlan_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_en" ADD CONSTRAINT "Feature_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_en" ADD CONSTRAINT "Faq_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_en" ADD CONSTRAINT "Upvote_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_en" ADD CONSTRAINT "Review_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_es" ADD CONSTRAINT "Category_es_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_es"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_es" ADD CONSTRAINT "PricingPlan_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_es" ADD CONSTRAINT "Feature_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_es" ADD CONSTRAINT "Faq_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_es" ADD CONSTRAINT "Upvote_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_es" ADD CONSTRAINT "Review_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_fi" ADD CONSTRAINT "Category_fi_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_fi"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_fi" ADD CONSTRAINT "PricingPlan_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_fi" ADD CONSTRAINT "Feature_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_fi" ADD CONSTRAINT "Faq_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_fi" ADD CONSTRAINT "Upvote_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_fi" ADD CONSTRAINT "Review_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_fil" ADD CONSTRAINT "Category_fil_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_fil"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_fil" ADD CONSTRAINT "PricingPlan_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_fil" ADD CONSTRAINT "Feature_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_fil" ADD CONSTRAINT "Faq_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_fil" ADD CONSTRAINT "Upvote_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_fil" ADD CONSTRAINT "Review_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_fr" ADD CONSTRAINT "Category_fr_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_fr"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_fr" ADD CONSTRAINT "PricingPlan_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_fr" ADD CONSTRAINT "Feature_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_fr" ADD CONSTRAINT "Faq_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_fr" ADD CONSTRAINT "Upvote_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_fr" ADD CONSTRAINT "Review_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_he" ADD CONSTRAINT "Category_he_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_he"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_he" ADD CONSTRAINT "PricingPlan_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_he" ADD CONSTRAINT "Feature_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_he" ADD CONSTRAINT "Faq_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_he" ADD CONSTRAINT "Upvote_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_he" ADD CONSTRAINT "Review_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_hi" ADD CONSTRAINT "Category_hi_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_hi"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_hi" ADD CONSTRAINT "PricingPlan_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_hi" ADD CONSTRAINT "Feature_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_hi" ADD CONSTRAINT "Faq_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_hi" ADD CONSTRAINT "Upvote_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_hi" ADD CONSTRAINT "Review_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_id" ADD CONSTRAINT "Category_id_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_id"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_id" ADD CONSTRAINT "PricingPlan_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_id" ADD CONSTRAINT "Feature_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_id" ADD CONSTRAINT "Faq_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_id" ADD CONSTRAINT "Upvote_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_id" ADD CONSTRAINT "Review_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_it" ADD CONSTRAINT "Category_it_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_it"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_it" ADD CONSTRAINT "PricingPlan_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_it" ADD CONSTRAINT "Feature_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_it" ADD CONSTRAINT "Faq_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_it" ADD CONSTRAINT "Upvote_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_it" ADD CONSTRAINT "Review_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_ja" ADD CONSTRAINT "Category_ja_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_ja"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_ja" ADD CONSTRAINT "PricingPlan_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_ja" ADD CONSTRAINT "Feature_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_ja" ADD CONSTRAINT "Faq_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_ja" ADD CONSTRAINT "Upvote_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_ja" ADD CONSTRAINT "Review_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_km" ADD CONSTRAINT "Category_km_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_km"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_km" ADD CONSTRAINT "PricingPlan_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_km" ADD CONSTRAINT "Feature_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_km" ADD CONSTRAINT "Faq_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_km" ADD CONSTRAINT "Upvote_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_km" ADD CONSTRAINT "Review_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_ko" ADD CONSTRAINT "Category_ko_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_ko"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_ko" ADD CONSTRAINT "PricingPlan_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_ko" ADD CONSTRAINT "Feature_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_ko" ADD CONSTRAINT "Faq_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_ko" ADD CONSTRAINT "Upvote_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_ko" ADD CONSTRAINT "Review_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_lo" ADD CONSTRAINT "Category_lo_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_lo"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_lo" ADD CONSTRAINT "PricingPlan_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_lo" ADD CONSTRAINT "Feature_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_lo" ADD CONSTRAINT "Faq_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_lo" ADD CONSTRAINT "Upvote_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_lo" ADD CONSTRAINT "Review_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_ms" ADD CONSTRAINT "Category_ms_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_ms"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_ms" ADD CONSTRAINT "PricingPlan_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_ms" ADD CONSTRAINT "Feature_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_ms" ADD CONSTRAINT "Faq_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_ms" ADD CONSTRAINT "Upvote_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_ms" ADD CONSTRAINT "Review_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_nl" ADD CONSTRAINT "Category_nl_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_nl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_nl" ADD CONSTRAINT "PricingPlan_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_nl" ADD CONSTRAINT "Feature_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_nl" ADD CONSTRAINT "Faq_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_nl" ADD CONSTRAINT "Upvote_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_nl" ADD CONSTRAINT "Review_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_no" ADD CONSTRAINT "Category_no_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_no"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_no" ADD CONSTRAINT "PricingPlan_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_no" ADD CONSTRAINT "Feature_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_no" ADD CONSTRAINT "Faq_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_no" ADD CONSTRAINT "Upvote_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_no" ADD CONSTRAINT "Review_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_pl" ADD CONSTRAINT "Category_pl_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_pl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_pl" ADD CONSTRAINT "PricingPlan_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_pl" ADD CONSTRAINT "Feature_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_pl" ADD CONSTRAINT "Faq_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_pl" ADD CONSTRAINT "Upvote_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_pl" ADD CONSTRAINT "Review_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_pt" ADD CONSTRAINT "Category_pt_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_pt"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_pt" ADD CONSTRAINT "PricingPlan_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_pt" ADD CONSTRAINT "Feature_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_pt" ADD CONSTRAINT "Faq_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_pt" ADD CONSTRAINT "Upvote_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_pt" ADD CONSTRAINT "Review_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_ru" ADD CONSTRAINT "Category_ru_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_ru"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_ru" ADD CONSTRAINT "PricingPlan_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_ru" ADD CONSTRAINT "Feature_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_ru" ADD CONSTRAINT "Faq_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_ru" ADD CONSTRAINT "Upvote_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_ru" ADD CONSTRAINT "Review_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_sv" ADD CONSTRAINT "Category_sv_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_sv"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_sv" ADD CONSTRAINT "PricingPlan_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_sv" ADD CONSTRAINT "Feature_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_sv" ADD CONSTRAINT "Faq_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_sv" ADD CONSTRAINT "Upvote_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_sv" ADD CONSTRAINT "Review_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_th" ADD CONSTRAINT "Category_th_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_th"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_th" ADD CONSTRAINT "PricingPlan_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_th" ADD CONSTRAINT "Feature_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_th" ADD CONSTRAINT "Faq_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_th" ADD CONSTRAINT "Upvote_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_th" ADD CONSTRAINT "Review_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_tr" ADD CONSTRAINT "Category_tr_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_tr"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_tr" ADD CONSTRAINT "PricingPlan_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_tr" ADD CONSTRAINT "Feature_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_tr" ADD CONSTRAINT "Faq_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_tr" ADD CONSTRAINT "Upvote_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_tr" ADD CONSTRAINT "Review_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_vi" ADD CONSTRAINT "Category_vi_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_vi"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_vi" ADD CONSTRAINT "PricingPlan_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_vi" ADD CONSTRAINT "Feature_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_vi" ADD CONSTRAINT "Faq_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_vi" ADD CONSTRAINT "Upvote_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_vi" ADD CONSTRAINT "Review_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Category_zh" ADD CONSTRAINT "Category_zh_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "Category_zh"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PricingPlan_zh" ADD CONSTRAINT "PricingPlan_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Feature_zh" ADD CONSTRAINT "Feature_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Faq_zh" ADD CONSTRAINT "Faq_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Upvote_zh" ADD CONSTRAINT "Upvote_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review_zh" ADD CONSTRAINT "Review_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ar" ADD CONSTRAINT "_ToolToCategory_ar_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ar" ADD CONSTRAINT "_ToolToCategory_ar_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ar" ADD CONSTRAINT "_CategoryFeatured_ar_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ar" ADD CONSTRAINT "_CategoryFeatured_ar_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ar" ADD CONSTRAINT "_ToolToTag_ar_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ar" ADD CONSTRAINT "_ToolToTag_ar_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ar" ADD CONSTRAINT "_ToolAlternatives_ar_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ar" ADD CONSTRAINT "_ToolAlternatives_ar_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ar" ADD CONSTRAINT "_ToolToCollection_ar_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ar" ADD CONSTRAINT "_ToolToCollection_ar_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_cs" ADD CONSTRAINT "_ToolToCategory_cs_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_cs" ADD CONSTRAINT "_ToolToCategory_cs_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_cs" ADD CONSTRAINT "_CategoryFeatured_cs_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_cs" ADD CONSTRAINT "_CategoryFeatured_cs_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_cs" ADD CONSTRAINT "_ToolToTag_cs_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_cs" ADD CONSTRAINT "_ToolToTag_cs_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_cs" ADD CONSTRAINT "_ToolAlternatives_cs_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_cs" ADD CONSTRAINT "_ToolAlternatives_cs_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_cs" ADD CONSTRAINT "_ToolToCollection_cs_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_cs" ADD CONSTRAINT "_ToolToCollection_cs_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_da" ADD CONSTRAINT "_ToolToCategory_da_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_da" ADD CONSTRAINT "_ToolToCategory_da_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_da" ADD CONSTRAINT "_CategoryFeatured_da_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_da" ADD CONSTRAINT "_CategoryFeatured_da_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_da" ADD CONSTRAINT "_ToolToTag_da_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_da" ADD CONSTRAINT "_ToolToTag_da_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_da" ADD CONSTRAINT "_ToolAlternatives_da_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_da" ADD CONSTRAINT "_ToolAlternatives_da_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_da" ADD CONSTRAINT "_ToolToCollection_da_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_da" ADD CONSTRAINT "_ToolToCollection_da_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_de" ADD CONSTRAINT "_ToolToCategory_de_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_de" ADD CONSTRAINT "_ToolToCategory_de_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_de" ADD CONSTRAINT "_CategoryFeatured_de_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_de" ADD CONSTRAINT "_CategoryFeatured_de_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_de" ADD CONSTRAINT "_ToolToTag_de_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_de" ADD CONSTRAINT "_ToolToTag_de_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_de" ADD CONSTRAINT "_ToolAlternatives_de_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_de" ADD CONSTRAINT "_ToolAlternatives_de_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_de" ADD CONSTRAINT "_ToolToCollection_de_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_de" ADD CONSTRAINT "_ToolToCollection_de_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_en" ADD CONSTRAINT "_ToolToCategory_en_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_en" ADD CONSTRAINT "_ToolToCategory_en_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_en" ADD CONSTRAINT "_CategoryFeatured_en_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_en" ADD CONSTRAINT "_CategoryFeatured_en_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_en" ADD CONSTRAINT "_ToolToTag_en_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_en" ADD CONSTRAINT "_ToolToTag_en_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_en" ADD CONSTRAINT "_ToolAlternatives_en_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_en" ADD CONSTRAINT "_ToolAlternatives_en_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_en" ADD CONSTRAINT "_ToolToCollection_en_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_en" ADD CONSTRAINT "_ToolToCollection_en_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_es" ADD CONSTRAINT "_ToolToCategory_es_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_es" ADD CONSTRAINT "_ToolToCategory_es_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_es" ADD CONSTRAINT "_CategoryFeatured_es_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_es" ADD CONSTRAINT "_CategoryFeatured_es_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_es" ADD CONSTRAINT "_ToolToTag_es_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_es" ADD CONSTRAINT "_ToolToTag_es_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_es" ADD CONSTRAINT "_ToolAlternatives_es_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_es" ADD CONSTRAINT "_ToolAlternatives_es_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_es" ADD CONSTRAINT "_ToolToCollection_es_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_es" ADD CONSTRAINT "_ToolToCollection_es_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fi" ADD CONSTRAINT "_ToolToCategory_fi_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fi" ADD CONSTRAINT "_ToolToCategory_fi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fi" ADD CONSTRAINT "_CategoryFeatured_fi_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fi" ADD CONSTRAINT "_CategoryFeatured_fi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fi" ADD CONSTRAINT "_ToolToTag_fi_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fi" ADD CONSTRAINT "_ToolToTag_fi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_fi" ADD CONSTRAINT "_ToolAlternatives_fi_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_fi" ADD CONSTRAINT "_ToolAlternatives_fi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_fi" ADD CONSTRAINT "_ToolToCollection_fi_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_fi" ADD CONSTRAINT "_ToolToCollection_fi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fil" ADD CONSTRAINT "_ToolToCategory_fil_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fil" ADD CONSTRAINT "_ToolToCategory_fil_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fil" ADD CONSTRAINT "_CategoryFeatured_fil_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fil" ADD CONSTRAINT "_CategoryFeatured_fil_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fil" ADD CONSTRAINT "_ToolToTag_fil_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fil" ADD CONSTRAINT "_ToolToTag_fil_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_fil" ADD CONSTRAINT "_ToolAlternatives_fil_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_fil" ADD CONSTRAINT "_ToolAlternatives_fil_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_fil" ADD CONSTRAINT "_ToolToCollection_fil_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_fil" ADD CONSTRAINT "_ToolToCollection_fil_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fr" ADD CONSTRAINT "_ToolToCategory_fr_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fr" ADD CONSTRAINT "_ToolToCategory_fr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fr" ADD CONSTRAINT "_CategoryFeatured_fr_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fr" ADD CONSTRAINT "_CategoryFeatured_fr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fr" ADD CONSTRAINT "_ToolToTag_fr_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fr" ADD CONSTRAINT "_ToolToTag_fr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_fr" ADD CONSTRAINT "_ToolAlternatives_fr_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_fr" ADD CONSTRAINT "_ToolAlternatives_fr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_fr" ADD CONSTRAINT "_ToolToCollection_fr_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_fr" ADD CONSTRAINT "_ToolToCollection_fr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_he" ADD CONSTRAINT "_ToolToCategory_he_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_he" ADD CONSTRAINT "_ToolToCategory_he_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_he" ADD CONSTRAINT "_CategoryFeatured_he_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_he" ADD CONSTRAINT "_CategoryFeatured_he_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_he" ADD CONSTRAINT "_ToolToTag_he_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_he" ADD CONSTRAINT "_ToolToTag_he_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_he" ADD CONSTRAINT "_ToolAlternatives_he_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_he" ADD CONSTRAINT "_ToolAlternatives_he_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_he" ADD CONSTRAINT "_ToolToCollection_he_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_he" ADD CONSTRAINT "_ToolToCollection_he_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_hi" ADD CONSTRAINT "_ToolToCategory_hi_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_hi" ADD CONSTRAINT "_ToolToCategory_hi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_hi" ADD CONSTRAINT "_CategoryFeatured_hi_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_hi" ADD CONSTRAINT "_CategoryFeatured_hi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_hi" ADD CONSTRAINT "_ToolToTag_hi_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_hi" ADD CONSTRAINT "_ToolToTag_hi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_hi" ADD CONSTRAINT "_ToolAlternatives_hi_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_hi" ADD CONSTRAINT "_ToolAlternatives_hi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_hi" ADD CONSTRAINT "_ToolToCollection_hi_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_hi" ADD CONSTRAINT "_ToolToCollection_hi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_id" ADD CONSTRAINT "_ToolToCategory_id_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_id" ADD CONSTRAINT "_ToolToCategory_id_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_id" ADD CONSTRAINT "_CategoryFeatured_id_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_id" ADD CONSTRAINT "_CategoryFeatured_id_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_id" ADD CONSTRAINT "_ToolToTag_id_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_id" ADD CONSTRAINT "_ToolToTag_id_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_id" ADD CONSTRAINT "_ToolAlternatives_id_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_id" ADD CONSTRAINT "_ToolAlternatives_id_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_id" ADD CONSTRAINT "_ToolToCollection_id_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_id" ADD CONSTRAINT "_ToolToCollection_id_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_it" ADD CONSTRAINT "_ToolToCategory_it_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_it" ADD CONSTRAINT "_ToolToCategory_it_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_it" ADD CONSTRAINT "_CategoryFeatured_it_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_it" ADD CONSTRAINT "_CategoryFeatured_it_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_it" ADD CONSTRAINT "_ToolToTag_it_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_it" ADD CONSTRAINT "_ToolToTag_it_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_it" ADD CONSTRAINT "_ToolAlternatives_it_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_it" ADD CONSTRAINT "_ToolAlternatives_it_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_it" ADD CONSTRAINT "_ToolToCollection_it_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_it" ADD CONSTRAINT "_ToolToCollection_it_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ja" ADD CONSTRAINT "_ToolToCategory_ja_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ja" ADD CONSTRAINT "_ToolToCategory_ja_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ja" ADD CONSTRAINT "_CategoryFeatured_ja_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ja" ADD CONSTRAINT "_CategoryFeatured_ja_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ja" ADD CONSTRAINT "_ToolToTag_ja_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ja" ADD CONSTRAINT "_ToolToTag_ja_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ja" ADD CONSTRAINT "_ToolAlternatives_ja_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ja" ADD CONSTRAINT "_ToolAlternatives_ja_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ja" ADD CONSTRAINT "_ToolToCollection_ja_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ja" ADD CONSTRAINT "_ToolToCollection_ja_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_km" ADD CONSTRAINT "_ToolToCategory_km_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_km" ADD CONSTRAINT "_ToolToCategory_km_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_km" ADD CONSTRAINT "_CategoryFeatured_km_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_km" ADD CONSTRAINT "_CategoryFeatured_km_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_km" ADD CONSTRAINT "_ToolToTag_km_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_km" ADD CONSTRAINT "_ToolToTag_km_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_km" ADD CONSTRAINT "_ToolAlternatives_km_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_km" ADD CONSTRAINT "_ToolAlternatives_km_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_km" ADD CONSTRAINT "_ToolToCollection_km_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_km" ADD CONSTRAINT "_ToolToCollection_km_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ko" ADD CONSTRAINT "_ToolToCategory_ko_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ko" ADD CONSTRAINT "_ToolToCategory_ko_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ko" ADD CONSTRAINT "_CategoryFeatured_ko_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ko" ADD CONSTRAINT "_CategoryFeatured_ko_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ko" ADD CONSTRAINT "_ToolToTag_ko_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ko" ADD CONSTRAINT "_ToolToTag_ko_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ko" ADD CONSTRAINT "_ToolAlternatives_ko_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ko" ADD CONSTRAINT "_ToolAlternatives_ko_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ko" ADD CONSTRAINT "_ToolToCollection_ko_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ko" ADD CONSTRAINT "_ToolToCollection_ko_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_lo" ADD CONSTRAINT "_ToolToCategory_lo_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_lo" ADD CONSTRAINT "_ToolToCategory_lo_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_lo" ADD CONSTRAINT "_CategoryFeatured_lo_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_lo" ADD CONSTRAINT "_CategoryFeatured_lo_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_lo" ADD CONSTRAINT "_ToolToTag_lo_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_lo" ADD CONSTRAINT "_ToolToTag_lo_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_lo" ADD CONSTRAINT "_ToolAlternatives_lo_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_lo" ADD CONSTRAINT "_ToolAlternatives_lo_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_lo" ADD CONSTRAINT "_ToolToCollection_lo_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_lo" ADD CONSTRAINT "_ToolToCollection_lo_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ms" ADD CONSTRAINT "_ToolToCategory_ms_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ms" ADD CONSTRAINT "_ToolToCategory_ms_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ms" ADD CONSTRAINT "_CategoryFeatured_ms_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ms" ADD CONSTRAINT "_CategoryFeatured_ms_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ms" ADD CONSTRAINT "_ToolToTag_ms_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ms" ADD CONSTRAINT "_ToolToTag_ms_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ms" ADD CONSTRAINT "_ToolAlternatives_ms_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ms" ADD CONSTRAINT "_ToolAlternatives_ms_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ms" ADD CONSTRAINT "_ToolToCollection_ms_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ms" ADD CONSTRAINT "_ToolToCollection_ms_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_nl" ADD CONSTRAINT "_ToolToCategory_nl_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_nl" ADD CONSTRAINT "_ToolToCategory_nl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_nl" ADD CONSTRAINT "_CategoryFeatured_nl_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_nl" ADD CONSTRAINT "_CategoryFeatured_nl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_nl" ADD CONSTRAINT "_ToolToTag_nl_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_nl" ADD CONSTRAINT "_ToolToTag_nl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_nl" ADD CONSTRAINT "_ToolAlternatives_nl_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_nl" ADD CONSTRAINT "_ToolAlternatives_nl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_nl" ADD CONSTRAINT "_ToolToCollection_nl_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_nl" ADD CONSTRAINT "_ToolToCollection_nl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_no" ADD CONSTRAINT "_ToolToCategory_no_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_no" ADD CONSTRAINT "_ToolToCategory_no_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_no" ADD CONSTRAINT "_CategoryFeatured_no_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_no" ADD CONSTRAINT "_CategoryFeatured_no_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_no" ADD CONSTRAINT "_ToolToTag_no_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_no" ADD CONSTRAINT "_ToolToTag_no_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_no" ADD CONSTRAINT "_ToolAlternatives_no_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_no" ADD CONSTRAINT "_ToolAlternatives_no_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_no" ADD CONSTRAINT "_ToolToCollection_no_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_no" ADD CONSTRAINT "_ToolToCollection_no_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_pl" ADD CONSTRAINT "_ToolToCategory_pl_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_pl" ADD CONSTRAINT "_ToolToCategory_pl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_pl" ADD CONSTRAINT "_CategoryFeatured_pl_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_pl" ADD CONSTRAINT "_CategoryFeatured_pl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_pl" ADD CONSTRAINT "_ToolToTag_pl_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_pl" ADD CONSTRAINT "_ToolToTag_pl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_pl" ADD CONSTRAINT "_ToolAlternatives_pl_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_pl" ADD CONSTRAINT "_ToolAlternatives_pl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_pl" ADD CONSTRAINT "_ToolToCollection_pl_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_pl" ADD CONSTRAINT "_ToolToCollection_pl_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_pt" ADD CONSTRAINT "_ToolToCategory_pt_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_pt" ADD CONSTRAINT "_ToolToCategory_pt_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_pt" ADD CONSTRAINT "_CategoryFeatured_pt_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_pt" ADD CONSTRAINT "_CategoryFeatured_pt_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_pt" ADD CONSTRAINT "_ToolToTag_pt_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_pt" ADD CONSTRAINT "_ToolToTag_pt_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_pt" ADD CONSTRAINT "_ToolAlternatives_pt_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_pt" ADD CONSTRAINT "_ToolAlternatives_pt_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_pt" ADD CONSTRAINT "_ToolToCollection_pt_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_pt" ADD CONSTRAINT "_ToolToCollection_pt_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ru" ADD CONSTRAINT "_ToolToCategory_ru_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ru" ADD CONSTRAINT "_ToolToCategory_ru_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ru" ADD CONSTRAINT "_CategoryFeatured_ru_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ru" ADD CONSTRAINT "_CategoryFeatured_ru_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ru" ADD CONSTRAINT "_ToolToTag_ru_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ru" ADD CONSTRAINT "_ToolToTag_ru_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ru" ADD CONSTRAINT "_ToolAlternatives_ru_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_ru" ADD CONSTRAINT "_ToolAlternatives_ru_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ru" ADD CONSTRAINT "_ToolToCollection_ru_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_ru" ADD CONSTRAINT "_ToolToCollection_ru_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_sv" ADD CONSTRAINT "_ToolToCategory_sv_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_sv" ADD CONSTRAINT "_ToolToCategory_sv_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_sv" ADD CONSTRAINT "_CategoryFeatured_sv_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_sv" ADD CONSTRAINT "_CategoryFeatured_sv_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_sv" ADD CONSTRAINT "_ToolToTag_sv_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_sv" ADD CONSTRAINT "_ToolToTag_sv_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_sv" ADD CONSTRAINT "_ToolAlternatives_sv_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_sv" ADD CONSTRAINT "_ToolAlternatives_sv_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_sv" ADD CONSTRAINT "_ToolToCollection_sv_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_sv" ADD CONSTRAINT "_ToolToCollection_sv_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_th" ADD CONSTRAINT "_ToolToCategory_th_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_th" ADD CONSTRAINT "_ToolToCategory_th_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_th" ADD CONSTRAINT "_CategoryFeatured_th_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_th" ADD CONSTRAINT "_CategoryFeatured_th_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_th" ADD CONSTRAINT "_ToolToTag_th_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_th" ADD CONSTRAINT "_ToolToTag_th_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_th" ADD CONSTRAINT "_ToolAlternatives_th_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_th" ADD CONSTRAINT "_ToolAlternatives_th_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_th" ADD CONSTRAINT "_ToolToCollection_th_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_th" ADD CONSTRAINT "_ToolToCollection_th_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_tr" ADD CONSTRAINT "_ToolToCategory_tr_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_tr" ADD CONSTRAINT "_ToolToCategory_tr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_tr" ADD CONSTRAINT "_CategoryFeatured_tr_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_tr" ADD CONSTRAINT "_CategoryFeatured_tr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_tr" ADD CONSTRAINT "_ToolToTag_tr_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_tr" ADD CONSTRAINT "_ToolToTag_tr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_tr" ADD CONSTRAINT "_ToolAlternatives_tr_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_tr" ADD CONSTRAINT "_ToolAlternatives_tr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_tr" ADD CONSTRAINT "_ToolToCollection_tr_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_tr" ADD CONSTRAINT "_ToolToCollection_tr_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_vi" ADD CONSTRAINT "_ToolToCategory_vi_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_vi" ADD CONSTRAINT "_ToolToCategory_vi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_vi" ADD CONSTRAINT "_CategoryFeatured_vi_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_vi" ADD CONSTRAINT "_CategoryFeatured_vi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_vi" ADD CONSTRAINT "_ToolToTag_vi_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_vi" ADD CONSTRAINT "_ToolToTag_vi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_vi" ADD CONSTRAINT "_ToolAlternatives_vi_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_vi" ADD CONSTRAINT "_ToolAlternatives_vi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_vi" ADD CONSTRAINT "_ToolToCollection_vi_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_vi" ADD CONSTRAINT "_ToolToCollection_vi_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_zh" ADD CONSTRAINT "_ToolToCategory_zh_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_zh" ADD CONSTRAINT "_ToolToCategory_zh_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_zh" ADD CONSTRAINT "_CategoryFeatured_zh_A_fkey" FOREIGN KEY ("A") REFERENCES "Category_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_zh" ADD CONSTRAINT "_CategoryFeatured_zh_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_zh" ADD CONSTRAINT "_ToolToTag_zh_A_fkey" FOREIGN KEY ("A") REFERENCES "Tag_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_zh" ADD CONSTRAINT "_ToolToTag_zh_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_zh" ADD CONSTRAINT "_ToolAlternatives_zh_A_fkey" FOREIGN KEY ("A") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolAlternatives_zh" ADD CONSTRAINT "_ToolAlternatives_zh_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_zh" ADD CONSTRAINT "_ToolToCollection_zh_A_fkey" FOREIGN KEY ("A") REFERENCES "Collection_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCollection_zh" ADD CONSTRAINT "_ToolToCollection_zh_B_fkey" FOREIGN KEY ("B") REFERENCES "Tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;
