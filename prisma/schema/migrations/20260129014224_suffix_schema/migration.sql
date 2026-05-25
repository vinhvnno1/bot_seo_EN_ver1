-- CreateTable
CREATE TABLE "category_ar" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_ar" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_ar" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_ar" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_ar" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_ar" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_ar" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_ar" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_ar_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_cs" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_cs" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_cs" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_cs" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_cs" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_cs" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_cs" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_cs" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_cs_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_da" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_da" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_da" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_da" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_da" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_da" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_da" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_da" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_da_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_de" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_de" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_de" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_de" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_de" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_de" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_de" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_de" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_de_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_en" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_en" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_en" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_en" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_en" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_en" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_en" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_en" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_en_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_es" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_es" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_es" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_es" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_es" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_es" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_es" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_es" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_es_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_fi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_fi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_fi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_fi" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_fi" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_fi" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_fi" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_fi" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_fi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_fil" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_fil" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_fil" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_fil" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_fil" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_fil" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_fil" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_fil" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_fil_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_fr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_fr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_fr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_fr" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_fr" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_fr" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_fr" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_fr" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_fr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_he" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_he" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_he" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_he" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_he" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_he" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_he" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_he" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_he_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_hi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_hi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_hi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_hi" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_hi" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_hi" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_hi" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_hi" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_hi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_id" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_id" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_id" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_id" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_id" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_id" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_id" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_id" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_id_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_it" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_it" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_it" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_it" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_it" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_it" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_it" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_it" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_it_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_ja" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_ja" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_ja" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_ja" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_ja" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_ja" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_ja" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_ja" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_ja_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_km" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_km" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_km" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_km" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_km" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_km" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_km" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_km" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_km_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_ko" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_ko" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_ko" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_ko" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_ko" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_ko" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_ko" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_ko" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_ko_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_lo" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_lo" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_lo" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_lo" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_lo" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_lo" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_lo" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_lo" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_lo_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_ms" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_ms" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_ms" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_ms" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_ms" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_ms" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_ms" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_ms" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_ms_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_nl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_nl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_nl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_nl" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_nl" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_nl" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_nl" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_nl" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_nl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_no" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_no" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_no" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_no" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_no" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_no" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_no" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_no" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_no_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_pl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_pl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_pl" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_pl" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_pl" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_pl" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_pl" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_pl" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_pl_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_pt" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_pt" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_pt" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_pt" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_pt" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_pt" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_pt" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_pt" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_pt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_ru" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_ru" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_ru" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_ru" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_ru" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_ru" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_ru" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_ru" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_ru_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_sv" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_sv" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_sv" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_sv" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_sv" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_sv" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_sv" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_sv" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_sv_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_th" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_th" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_th" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_th" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_th" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_th" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_th" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_th" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_th_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_tr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_tr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_tr" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_tr" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_tr" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_tr" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_tr" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_tr" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_tr_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_vi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_vi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_vi" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_vi" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_vi" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_vi" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_vi" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_vi" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_vi_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "category_zh" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "url" TEXT,
    "handle" TEXT NOT NULL,
    "slug" TEXT,
    "description" TEXT,
    "icon" TEXT,
    "seoTitle" TEXT,
    "seoDesc" TEXT,
    "parentId" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "category_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tag_zh" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,

    CONSTRAINT "tag_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "tool_zh" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "url" TEXT,
    "timestamp" TEXT,
    "shortDesc" VARCHAR(255),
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

    CONSTRAINT "tool_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pricing_plan_zh" (
    "id" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "price" TEXT NOT NULL,
    "period" TEXT,
    "features" TEXT[],

    CONSTRAINT "pricing_plan_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "feature_zh" (
    "id" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "feature_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "faq_zh" (
    "id" TEXT NOT NULL,
    "question" TEXT NOT NULL,
    "answer" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,

    CONSTRAINT "faq_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "upvote_zh" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "upvote_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "review_zh" (
    "id" TEXT NOT NULL,
    "rating" INTEGER NOT NULL DEFAULT 5,
    "comment" TEXT,
    "userId" TEXT NOT NULL,
    "toolId" TEXT NOT NULL,
    "isVerified" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "review_zh_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_ar" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_ar_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_ar" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_ar_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_ar" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_ar_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_ar" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_ar_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_cs" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_cs_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_cs" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_cs_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_cs" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_cs_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_cs" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_cs_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_da" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_da_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_da" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_da_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_da" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_da_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_da" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_da_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_de" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_de_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_de" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_de_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_de" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_de_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_de" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_de_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_en" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_en_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_en" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_en_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_en" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_en_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_en" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_en_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_es" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_es_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_es" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_es_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_es" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_es_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_es" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_es_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_fi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_fi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_fi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_fi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_fi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_fi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_fi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_fi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_fil" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_fil_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_fil" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_fil_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_fil" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_fil_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_fil" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_fil_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_fr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_fr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_fr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_fr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_fr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_fr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_fr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_fr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_he" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_he_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_he" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_he_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_he" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_he_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_he" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_he_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_hi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_hi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_hi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_hi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_hi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_hi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_hi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_hi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_id" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_id_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_id" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_id_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_id" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_id_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_id" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_id_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_it" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_it_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_it" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_it_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_it" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_it_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_it" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_it_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_ja" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_ja_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_ja" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_ja_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_ja" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_ja_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_ja" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_ja_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_km" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_km_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_km" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_km_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_km" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_km_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_km" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_km_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_ko" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_ko_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_ko" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_ko_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_ko" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_ko_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_ko" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_ko_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_lo" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_lo_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_lo" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_lo_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_lo" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_lo_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_lo" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_lo_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_ms" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_ms_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_ms" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_ms_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_ms" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_ms_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_ms" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_ms_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_nl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_nl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_nl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_nl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_nl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_nl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_nl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_nl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_no" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_no_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_no" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_no_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_no" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_no_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_no" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_no_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_pl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_pl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_pl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_pl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_pl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_pl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_pl" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_pl_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_pt" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_pt_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_pt" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_pt_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_pt" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_pt_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_pt" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_pt_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_ru" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_ru_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_ru" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_ru_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_ru" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_ru_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_ru" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_ru_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_sv" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_sv_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_sv" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_sv_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_sv" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_sv_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_sv" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_sv_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_th" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_th_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_th" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_th_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_th" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_th_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_th" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_th_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_tr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_tr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_tr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_tr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_tr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_tr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_tr" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_tr_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_vi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_vi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_vi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_vi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_vi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_vi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_vi" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_vi_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToCategory_zh" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToCategory_zh_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_CategoryFeatured_zh" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CategoryFeatured_zh_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_ToolToTag_zh" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_ToolToTag_zh_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "_UserFavorites_zh" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_UserFavorites_zh_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE INDEX "category_ar_handle_idx" ON "category_ar"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_ar_handle_key" ON "category_ar"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ar_name_key" ON "tag_ar"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ar_slug_key" ON "tag_ar"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_ar_slug_key" ON "tool_ar"("slug");

-- CreateIndex
CREATE INDEX "tool_ar_slug_idx" ON "tool_ar"("slug");

-- CreateIndex
CREATE INDEX "tool_ar_url_idx" ON "tool_ar"("url");

-- CreateIndex
CREATE INDEX "tool_ar_isFeatured_idx" ON "tool_ar"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_ar_isJustLaunched_idx" ON "tool_ar"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_ar_isAd_idx" ON "tool_ar"("isAd");

-- CreateIndex
CREATE INDEX "tool_ar_trafficRank_idx" ON "tool_ar"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_ar_ownerId_idx" ON "tool_ar"("ownerId");

-- CreateIndex
CREATE INDEX "tool_ar_status_idx" ON "tool_ar"("status");

-- CreateIndex
CREATE INDEX "tool_ar_toolifyUrl_idx" ON "tool_ar"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_ar_monthlyVisits_idx" ON "tool_ar"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_ar_upvoteCount_idx" ON "tool_ar"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_ar_userId_toolId_key" ON "upvote_ar"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_ar_toolId_idx" ON "review_ar"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_ar_userId_toolId_key" ON "review_ar"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_cs_handle_idx" ON "category_cs"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_cs_handle_key" ON "category_cs"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_cs_name_key" ON "tag_cs"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_cs_slug_key" ON "tag_cs"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_cs_slug_key" ON "tool_cs"("slug");

-- CreateIndex
CREATE INDEX "tool_cs_slug_idx" ON "tool_cs"("slug");

-- CreateIndex
CREATE INDEX "tool_cs_url_idx" ON "tool_cs"("url");

-- CreateIndex
CREATE INDEX "tool_cs_isFeatured_idx" ON "tool_cs"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_cs_isJustLaunched_idx" ON "tool_cs"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_cs_isAd_idx" ON "tool_cs"("isAd");

-- CreateIndex
CREATE INDEX "tool_cs_trafficRank_idx" ON "tool_cs"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_cs_ownerId_idx" ON "tool_cs"("ownerId");

-- CreateIndex
CREATE INDEX "tool_cs_status_idx" ON "tool_cs"("status");

-- CreateIndex
CREATE INDEX "tool_cs_toolifyUrl_idx" ON "tool_cs"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_cs_monthlyVisits_idx" ON "tool_cs"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_cs_upvoteCount_idx" ON "tool_cs"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_cs_userId_toolId_key" ON "upvote_cs"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_cs_toolId_idx" ON "review_cs"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_cs_userId_toolId_key" ON "review_cs"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_da_handle_idx" ON "category_da"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_da_handle_key" ON "category_da"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_da_name_key" ON "tag_da"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_da_slug_key" ON "tag_da"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_da_slug_key" ON "tool_da"("slug");

-- CreateIndex
CREATE INDEX "tool_da_slug_idx" ON "tool_da"("slug");

-- CreateIndex
CREATE INDEX "tool_da_url_idx" ON "tool_da"("url");

-- CreateIndex
CREATE INDEX "tool_da_isFeatured_idx" ON "tool_da"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_da_isJustLaunched_idx" ON "tool_da"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_da_isAd_idx" ON "tool_da"("isAd");

-- CreateIndex
CREATE INDEX "tool_da_trafficRank_idx" ON "tool_da"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_da_ownerId_idx" ON "tool_da"("ownerId");

-- CreateIndex
CREATE INDEX "tool_da_status_idx" ON "tool_da"("status");

-- CreateIndex
CREATE INDEX "tool_da_toolifyUrl_idx" ON "tool_da"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_da_monthlyVisits_idx" ON "tool_da"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_da_upvoteCount_idx" ON "tool_da"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_da_userId_toolId_key" ON "upvote_da"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_da_toolId_idx" ON "review_da"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_da_userId_toolId_key" ON "review_da"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_de_handle_idx" ON "category_de"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_de_handle_key" ON "category_de"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_de_name_key" ON "tag_de"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_de_slug_key" ON "tag_de"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_de_slug_key" ON "tool_de"("slug");

-- CreateIndex
CREATE INDEX "tool_de_slug_idx" ON "tool_de"("slug");

-- CreateIndex
CREATE INDEX "tool_de_url_idx" ON "tool_de"("url");

-- CreateIndex
CREATE INDEX "tool_de_isFeatured_idx" ON "tool_de"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_de_isJustLaunched_idx" ON "tool_de"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_de_isAd_idx" ON "tool_de"("isAd");

-- CreateIndex
CREATE INDEX "tool_de_trafficRank_idx" ON "tool_de"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_de_ownerId_idx" ON "tool_de"("ownerId");

-- CreateIndex
CREATE INDEX "tool_de_status_idx" ON "tool_de"("status");

-- CreateIndex
CREATE INDEX "tool_de_toolifyUrl_idx" ON "tool_de"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_de_monthlyVisits_idx" ON "tool_de"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_de_upvoteCount_idx" ON "tool_de"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_de_userId_toolId_key" ON "upvote_de"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_de_toolId_idx" ON "review_de"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_de_userId_toolId_key" ON "review_de"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_en_handle_idx" ON "category_en"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_en_handle_key" ON "category_en"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_en_name_key" ON "tag_en"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_en_slug_key" ON "tag_en"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_en_slug_key" ON "tool_en"("slug");

-- CreateIndex
CREATE INDEX "tool_en_slug_idx" ON "tool_en"("slug");

-- CreateIndex
CREATE INDEX "tool_en_url_idx" ON "tool_en"("url");

-- CreateIndex
CREATE INDEX "tool_en_isFeatured_idx" ON "tool_en"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_en_isJustLaunched_idx" ON "tool_en"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_en_isAd_idx" ON "tool_en"("isAd");

-- CreateIndex
CREATE INDEX "tool_en_trafficRank_idx" ON "tool_en"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_en_ownerId_idx" ON "tool_en"("ownerId");

-- CreateIndex
CREATE INDEX "tool_en_status_idx" ON "tool_en"("status");

-- CreateIndex
CREATE INDEX "tool_en_toolifyUrl_idx" ON "tool_en"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_en_monthlyVisits_idx" ON "tool_en"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_en_upvoteCount_idx" ON "tool_en"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_en_userId_toolId_key" ON "upvote_en"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_en_toolId_idx" ON "review_en"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_en_userId_toolId_key" ON "review_en"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_es_handle_idx" ON "category_es"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_es_handle_key" ON "category_es"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_es_name_key" ON "tag_es"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_es_slug_key" ON "tag_es"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_es_slug_key" ON "tool_es"("slug");

-- CreateIndex
CREATE INDEX "tool_es_slug_idx" ON "tool_es"("slug");

-- CreateIndex
CREATE INDEX "tool_es_url_idx" ON "tool_es"("url");

-- CreateIndex
CREATE INDEX "tool_es_isFeatured_idx" ON "tool_es"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_es_isJustLaunched_idx" ON "tool_es"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_es_isAd_idx" ON "tool_es"("isAd");

-- CreateIndex
CREATE INDEX "tool_es_trafficRank_idx" ON "tool_es"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_es_ownerId_idx" ON "tool_es"("ownerId");

-- CreateIndex
CREATE INDEX "tool_es_status_idx" ON "tool_es"("status");

-- CreateIndex
CREATE INDEX "tool_es_toolifyUrl_idx" ON "tool_es"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_es_monthlyVisits_idx" ON "tool_es"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_es_upvoteCount_idx" ON "tool_es"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_es_userId_toolId_key" ON "upvote_es"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_es_toolId_idx" ON "review_es"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_es_userId_toolId_key" ON "review_es"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_fi_handle_idx" ON "category_fi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_fi_handle_key" ON "category_fi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_fi_name_key" ON "tag_fi"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_fi_slug_key" ON "tag_fi"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_fi_slug_key" ON "tool_fi"("slug");

-- CreateIndex
CREATE INDEX "tool_fi_slug_idx" ON "tool_fi"("slug");

-- CreateIndex
CREATE INDEX "tool_fi_url_idx" ON "tool_fi"("url");

-- CreateIndex
CREATE INDEX "tool_fi_isFeatured_idx" ON "tool_fi"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_fi_isJustLaunched_idx" ON "tool_fi"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_fi_isAd_idx" ON "tool_fi"("isAd");

-- CreateIndex
CREATE INDEX "tool_fi_trafficRank_idx" ON "tool_fi"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_fi_ownerId_idx" ON "tool_fi"("ownerId");

-- CreateIndex
CREATE INDEX "tool_fi_status_idx" ON "tool_fi"("status");

-- CreateIndex
CREATE INDEX "tool_fi_toolifyUrl_idx" ON "tool_fi"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_fi_monthlyVisits_idx" ON "tool_fi"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_fi_upvoteCount_idx" ON "tool_fi"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_fi_userId_toolId_key" ON "upvote_fi"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_fi_toolId_idx" ON "review_fi"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_fi_userId_toolId_key" ON "review_fi"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_fil_handle_idx" ON "category_fil"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_fil_handle_key" ON "category_fil"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_fil_name_key" ON "tag_fil"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_fil_slug_key" ON "tag_fil"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_fil_slug_key" ON "tool_fil"("slug");

-- CreateIndex
CREATE INDEX "tool_fil_slug_idx" ON "tool_fil"("slug");

-- CreateIndex
CREATE INDEX "tool_fil_url_idx" ON "tool_fil"("url");

-- CreateIndex
CREATE INDEX "tool_fil_isFeatured_idx" ON "tool_fil"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_fil_isJustLaunched_idx" ON "tool_fil"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_fil_isAd_idx" ON "tool_fil"("isAd");

-- CreateIndex
CREATE INDEX "tool_fil_trafficRank_idx" ON "tool_fil"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_fil_ownerId_idx" ON "tool_fil"("ownerId");

-- CreateIndex
CREATE INDEX "tool_fil_status_idx" ON "tool_fil"("status");

-- CreateIndex
CREATE INDEX "tool_fil_toolifyUrl_idx" ON "tool_fil"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_fil_monthlyVisits_idx" ON "tool_fil"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_fil_upvoteCount_idx" ON "tool_fil"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_fil_userId_toolId_key" ON "upvote_fil"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_fil_toolId_idx" ON "review_fil"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_fil_userId_toolId_key" ON "review_fil"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_fr_handle_idx" ON "category_fr"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_fr_handle_key" ON "category_fr"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_fr_name_key" ON "tag_fr"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_fr_slug_key" ON "tag_fr"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_fr_slug_key" ON "tool_fr"("slug");

-- CreateIndex
CREATE INDEX "tool_fr_slug_idx" ON "tool_fr"("slug");

-- CreateIndex
CREATE INDEX "tool_fr_url_idx" ON "tool_fr"("url");

-- CreateIndex
CREATE INDEX "tool_fr_isFeatured_idx" ON "tool_fr"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_fr_isJustLaunched_idx" ON "tool_fr"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_fr_isAd_idx" ON "tool_fr"("isAd");

-- CreateIndex
CREATE INDEX "tool_fr_trafficRank_idx" ON "tool_fr"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_fr_ownerId_idx" ON "tool_fr"("ownerId");

-- CreateIndex
CREATE INDEX "tool_fr_status_idx" ON "tool_fr"("status");

-- CreateIndex
CREATE INDEX "tool_fr_toolifyUrl_idx" ON "tool_fr"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_fr_monthlyVisits_idx" ON "tool_fr"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_fr_upvoteCount_idx" ON "tool_fr"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_fr_userId_toolId_key" ON "upvote_fr"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_fr_toolId_idx" ON "review_fr"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_fr_userId_toolId_key" ON "review_fr"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_he_handle_idx" ON "category_he"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_he_handle_key" ON "category_he"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_he_name_key" ON "tag_he"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_he_slug_key" ON "tag_he"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_he_slug_key" ON "tool_he"("slug");

-- CreateIndex
CREATE INDEX "tool_he_slug_idx" ON "tool_he"("slug");

-- CreateIndex
CREATE INDEX "tool_he_url_idx" ON "tool_he"("url");

-- CreateIndex
CREATE INDEX "tool_he_isFeatured_idx" ON "tool_he"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_he_isJustLaunched_idx" ON "tool_he"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_he_isAd_idx" ON "tool_he"("isAd");

-- CreateIndex
CREATE INDEX "tool_he_trafficRank_idx" ON "tool_he"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_he_ownerId_idx" ON "tool_he"("ownerId");

-- CreateIndex
CREATE INDEX "tool_he_status_idx" ON "tool_he"("status");

-- CreateIndex
CREATE INDEX "tool_he_toolifyUrl_idx" ON "tool_he"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_he_monthlyVisits_idx" ON "tool_he"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_he_upvoteCount_idx" ON "tool_he"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_he_userId_toolId_key" ON "upvote_he"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_he_toolId_idx" ON "review_he"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_he_userId_toolId_key" ON "review_he"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_hi_handle_idx" ON "category_hi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_hi_handle_key" ON "category_hi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_hi_name_key" ON "tag_hi"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_hi_slug_key" ON "tag_hi"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_hi_slug_key" ON "tool_hi"("slug");

-- CreateIndex
CREATE INDEX "tool_hi_slug_idx" ON "tool_hi"("slug");

-- CreateIndex
CREATE INDEX "tool_hi_url_idx" ON "tool_hi"("url");

-- CreateIndex
CREATE INDEX "tool_hi_isFeatured_idx" ON "tool_hi"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_hi_isJustLaunched_idx" ON "tool_hi"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_hi_isAd_idx" ON "tool_hi"("isAd");

-- CreateIndex
CREATE INDEX "tool_hi_trafficRank_idx" ON "tool_hi"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_hi_ownerId_idx" ON "tool_hi"("ownerId");

-- CreateIndex
CREATE INDEX "tool_hi_status_idx" ON "tool_hi"("status");

-- CreateIndex
CREATE INDEX "tool_hi_toolifyUrl_idx" ON "tool_hi"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_hi_monthlyVisits_idx" ON "tool_hi"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_hi_upvoteCount_idx" ON "tool_hi"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_hi_userId_toolId_key" ON "upvote_hi"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_hi_toolId_idx" ON "review_hi"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_hi_userId_toolId_key" ON "review_hi"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_id_handle_idx" ON "category_id"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_id_handle_key" ON "category_id"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_id_name_key" ON "tag_id"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_id_slug_key" ON "tag_id"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_id_slug_key" ON "tool_id"("slug");

-- CreateIndex
CREATE INDEX "tool_id_slug_idx" ON "tool_id"("slug");

-- CreateIndex
CREATE INDEX "tool_id_url_idx" ON "tool_id"("url");

-- CreateIndex
CREATE INDEX "tool_id_isFeatured_idx" ON "tool_id"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_id_isJustLaunched_idx" ON "tool_id"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_id_isAd_idx" ON "tool_id"("isAd");

-- CreateIndex
CREATE INDEX "tool_id_trafficRank_idx" ON "tool_id"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_id_ownerId_idx" ON "tool_id"("ownerId");

-- CreateIndex
CREATE INDEX "tool_id_status_idx" ON "tool_id"("status");

-- CreateIndex
CREATE INDEX "tool_id_toolifyUrl_idx" ON "tool_id"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_id_monthlyVisits_idx" ON "tool_id"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_id_upvoteCount_idx" ON "tool_id"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_id_userId_toolId_key" ON "upvote_id"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_id_toolId_idx" ON "review_id"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_id_userId_toolId_key" ON "review_id"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_it_handle_idx" ON "category_it"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_it_handle_key" ON "category_it"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_it_name_key" ON "tag_it"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_it_slug_key" ON "tag_it"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_it_slug_key" ON "tool_it"("slug");

-- CreateIndex
CREATE INDEX "tool_it_slug_idx" ON "tool_it"("slug");

-- CreateIndex
CREATE INDEX "tool_it_url_idx" ON "tool_it"("url");

-- CreateIndex
CREATE INDEX "tool_it_isFeatured_idx" ON "tool_it"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_it_isJustLaunched_idx" ON "tool_it"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_it_isAd_idx" ON "tool_it"("isAd");

-- CreateIndex
CREATE INDEX "tool_it_trafficRank_idx" ON "tool_it"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_it_ownerId_idx" ON "tool_it"("ownerId");

-- CreateIndex
CREATE INDEX "tool_it_status_idx" ON "tool_it"("status");

-- CreateIndex
CREATE INDEX "tool_it_toolifyUrl_idx" ON "tool_it"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_it_monthlyVisits_idx" ON "tool_it"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_it_upvoteCount_idx" ON "tool_it"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_it_userId_toolId_key" ON "upvote_it"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_it_toolId_idx" ON "review_it"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_it_userId_toolId_key" ON "review_it"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_ja_handle_idx" ON "category_ja"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_ja_handle_key" ON "category_ja"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ja_name_key" ON "tag_ja"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ja_slug_key" ON "tag_ja"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_ja_slug_key" ON "tool_ja"("slug");

-- CreateIndex
CREATE INDEX "tool_ja_slug_idx" ON "tool_ja"("slug");

-- CreateIndex
CREATE INDEX "tool_ja_url_idx" ON "tool_ja"("url");

-- CreateIndex
CREATE INDEX "tool_ja_isFeatured_idx" ON "tool_ja"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_ja_isJustLaunched_idx" ON "tool_ja"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_ja_isAd_idx" ON "tool_ja"("isAd");

-- CreateIndex
CREATE INDEX "tool_ja_trafficRank_idx" ON "tool_ja"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_ja_ownerId_idx" ON "tool_ja"("ownerId");

-- CreateIndex
CREATE INDEX "tool_ja_status_idx" ON "tool_ja"("status");

-- CreateIndex
CREATE INDEX "tool_ja_toolifyUrl_idx" ON "tool_ja"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_ja_monthlyVisits_idx" ON "tool_ja"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_ja_upvoteCount_idx" ON "tool_ja"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_ja_userId_toolId_key" ON "upvote_ja"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_ja_toolId_idx" ON "review_ja"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_ja_userId_toolId_key" ON "review_ja"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_km_handle_idx" ON "category_km"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_km_handle_key" ON "category_km"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_km_name_key" ON "tag_km"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_km_slug_key" ON "tag_km"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_km_slug_key" ON "tool_km"("slug");

-- CreateIndex
CREATE INDEX "tool_km_slug_idx" ON "tool_km"("slug");

-- CreateIndex
CREATE INDEX "tool_km_url_idx" ON "tool_km"("url");

-- CreateIndex
CREATE INDEX "tool_km_isFeatured_idx" ON "tool_km"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_km_isJustLaunched_idx" ON "tool_km"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_km_isAd_idx" ON "tool_km"("isAd");

-- CreateIndex
CREATE INDEX "tool_km_trafficRank_idx" ON "tool_km"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_km_ownerId_idx" ON "tool_km"("ownerId");

-- CreateIndex
CREATE INDEX "tool_km_status_idx" ON "tool_km"("status");

-- CreateIndex
CREATE INDEX "tool_km_toolifyUrl_idx" ON "tool_km"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_km_monthlyVisits_idx" ON "tool_km"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_km_upvoteCount_idx" ON "tool_km"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_km_userId_toolId_key" ON "upvote_km"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_km_toolId_idx" ON "review_km"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_km_userId_toolId_key" ON "review_km"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_ko_handle_idx" ON "category_ko"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_ko_handle_key" ON "category_ko"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ko_name_key" ON "tag_ko"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ko_slug_key" ON "tag_ko"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_ko_slug_key" ON "tool_ko"("slug");

-- CreateIndex
CREATE INDEX "tool_ko_slug_idx" ON "tool_ko"("slug");

-- CreateIndex
CREATE INDEX "tool_ko_url_idx" ON "tool_ko"("url");

-- CreateIndex
CREATE INDEX "tool_ko_isFeatured_idx" ON "tool_ko"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_ko_isJustLaunched_idx" ON "tool_ko"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_ko_isAd_idx" ON "tool_ko"("isAd");

-- CreateIndex
CREATE INDEX "tool_ko_trafficRank_idx" ON "tool_ko"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_ko_ownerId_idx" ON "tool_ko"("ownerId");

-- CreateIndex
CREATE INDEX "tool_ko_status_idx" ON "tool_ko"("status");

-- CreateIndex
CREATE INDEX "tool_ko_toolifyUrl_idx" ON "tool_ko"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_ko_monthlyVisits_idx" ON "tool_ko"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_ko_upvoteCount_idx" ON "tool_ko"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_ko_userId_toolId_key" ON "upvote_ko"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_ko_toolId_idx" ON "review_ko"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_ko_userId_toolId_key" ON "review_ko"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_lo_handle_idx" ON "category_lo"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_lo_handle_key" ON "category_lo"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_lo_name_key" ON "tag_lo"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_lo_slug_key" ON "tag_lo"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_lo_slug_key" ON "tool_lo"("slug");

-- CreateIndex
CREATE INDEX "tool_lo_slug_idx" ON "tool_lo"("slug");

-- CreateIndex
CREATE INDEX "tool_lo_url_idx" ON "tool_lo"("url");

-- CreateIndex
CREATE INDEX "tool_lo_isFeatured_idx" ON "tool_lo"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_lo_isJustLaunched_idx" ON "tool_lo"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_lo_isAd_idx" ON "tool_lo"("isAd");

-- CreateIndex
CREATE INDEX "tool_lo_trafficRank_idx" ON "tool_lo"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_lo_ownerId_idx" ON "tool_lo"("ownerId");

-- CreateIndex
CREATE INDEX "tool_lo_status_idx" ON "tool_lo"("status");

-- CreateIndex
CREATE INDEX "tool_lo_toolifyUrl_idx" ON "tool_lo"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_lo_monthlyVisits_idx" ON "tool_lo"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_lo_upvoteCount_idx" ON "tool_lo"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_lo_userId_toolId_key" ON "upvote_lo"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_lo_toolId_idx" ON "review_lo"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_lo_userId_toolId_key" ON "review_lo"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_ms_handle_idx" ON "category_ms"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_ms_handle_key" ON "category_ms"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ms_name_key" ON "tag_ms"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ms_slug_key" ON "tag_ms"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_ms_slug_key" ON "tool_ms"("slug");

-- CreateIndex
CREATE INDEX "tool_ms_slug_idx" ON "tool_ms"("slug");

-- CreateIndex
CREATE INDEX "tool_ms_url_idx" ON "tool_ms"("url");

-- CreateIndex
CREATE INDEX "tool_ms_isFeatured_idx" ON "tool_ms"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_ms_isJustLaunched_idx" ON "tool_ms"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_ms_isAd_idx" ON "tool_ms"("isAd");

-- CreateIndex
CREATE INDEX "tool_ms_trafficRank_idx" ON "tool_ms"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_ms_ownerId_idx" ON "tool_ms"("ownerId");

-- CreateIndex
CREATE INDEX "tool_ms_status_idx" ON "tool_ms"("status");

-- CreateIndex
CREATE INDEX "tool_ms_toolifyUrl_idx" ON "tool_ms"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_ms_monthlyVisits_idx" ON "tool_ms"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_ms_upvoteCount_idx" ON "tool_ms"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_ms_userId_toolId_key" ON "upvote_ms"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_ms_toolId_idx" ON "review_ms"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_ms_userId_toolId_key" ON "review_ms"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_nl_handle_idx" ON "category_nl"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_nl_handle_key" ON "category_nl"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_nl_name_key" ON "tag_nl"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_nl_slug_key" ON "tag_nl"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_nl_slug_key" ON "tool_nl"("slug");

-- CreateIndex
CREATE INDEX "tool_nl_slug_idx" ON "tool_nl"("slug");

-- CreateIndex
CREATE INDEX "tool_nl_url_idx" ON "tool_nl"("url");

-- CreateIndex
CREATE INDEX "tool_nl_isFeatured_idx" ON "tool_nl"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_nl_isJustLaunched_idx" ON "tool_nl"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_nl_isAd_idx" ON "tool_nl"("isAd");

-- CreateIndex
CREATE INDEX "tool_nl_trafficRank_idx" ON "tool_nl"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_nl_ownerId_idx" ON "tool_nl"("ownerId");

-- CreateIndex
CREATE INDEX "tool_nl_status_idx" ON "tool_nl"("status");

-- CreateIndex
CREATE INDEX "tool_nl_toolifyUrl_idx" ON "tool_nl"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_nl_monthlyVisits_idx" ON "tool_nl"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_nl_upvoteCount_idx" ON "tool_nl"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_nl_userId_toolId_key" ON "upvote_nl"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_nl_toolId_idx" ON "review_nl"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_nl_userId_toolId_key" ON "review_nl"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_no_handle_idx" ON "category_no"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_no_handle_key" ON "category_no"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_no_name_key" ON "tag_no"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_no_slug_key" ON "tag_no"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_no_slug_key" ON "tool_no"("slug");

-- CreateIndex
CREATE INDEX "tool_no_slug_idx" ON "tool_no"("slug");

-- CreateIndex
CREATE INDEX "tool_no_url_idx" ON "tool_no"("url");

-- CreateIndex
CREATE INDEX "tool_no_isFeatured_idx" ON "tool_no"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_no_isJustLaunched_idx" ON "tool_no"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_no_isAd_idx" ON "tool_no"("isAd");

-- CreateIndex
CREATE INDEX "tool_no_trafficRank_idx" ON "tool_no"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_no_ownerId_idx" ON "tool_no"("ownerId");

-- CreateIndex
CREATE INDEX "tool_no_status_idx" ON "tool_no"("status");

-- CreateIndex
CREATE INDEX "tool_no_toolifyUrl_idx" ON "tool_no"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_no_monthlyVisits_idx" ON "tool_no"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_no_upvoteCount_idx" ON "tool_no"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_no_userId_toolId_key" ON "upvote_no"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_no_toolId_idx" ON "review_no"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_no_userId_toolId_key" ON "review_no"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_pl_handle_idx" ON "category_pl"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_pl_handle_key" ON "category_pl"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_pl_name_key" ON "tag_pl"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_pl_slug_key" ON "tag_pl"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_pl_slug_key" ON "tool_pl"("slug");

-- CreateIndex
CREATE INDEX "tool_pl_slug_idx" ON "tool_pl"("slug");

-- CreateIndex
CREATE INDEX "tool_pl_url_idx" ON "tool_pl"("url");

-- CreateIndex
CREATE INDEX "tool_pl_isFeatured_idx" ON "tool_pl"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_pl_isJustLaunched_idx" ON "tool_pl"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_pl_isAd_idx" ON "tool_pl"("isAd");

-- CreateIndex
CREATE INDEX "tool_pl_trafficRank_idx" ON "tool_pl"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_pl_ownerId_idx" ON "tool_pl"("ownerId");

-- CreateIndex
CREATE INDEX "tool_pl_status_idx" ON "tool_pl"("status");

-- CreateIndex
CREATE INDEX "tool_pl_toolifyUrl_idx" ON "tool_pl"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_pl_monthlyVisits_idx" ON "tool_pl"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_pl_upvoteCount_idx" ON "tool_pl"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_pl_userId_toolId_key" ON "upvote_pl"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_pl_toolId_idx" ON "review_pl"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_pl_userId_toolId_key" ON "review_pl"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_pt_handle_idx" ON "category_pt"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_pt_handle_key" ON "category_pt"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_pt_name_key" ON "tag_pt"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_pt_slug_key" ON "tag_pt"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_pt_slug_key" ON "tool_pt"("slug");

-- CreateIndex
CREATE INDEX "tool_pt_slug_idx" ON "tool_pt"("slug");

-- CreateIndex
CREATE INDEX "tool_pt_url_idx" ON "tool_pt"("url");

-- CreateIndex
CREATE INDEX "tool_pt_isFeatured_idx" ON "tool_pt"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_pt_isJustLaunched_idx" ON "tool_pt"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_pt_isAd_idx" ON "tool_pt"("isAd");

-- CreateIndex
CREATE INDEX "tool_pt_trafficRank_idx" ON "tool_pt"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_pt_ownerId_idx" ON "tool_pt"("ownerId");

-- CreateIndex
CREATE INDEX "tool_pt_status_idx" ON "tool_pt"("status");

-- CreateIndex
CREATE INDEX "tool_pt_toolifyUrl_idx" ON "tool_pt"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_pt_monthlyVisits_idx" ON "tool_pt"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_pt_upvoteCount_idx" ON "tool_pt"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_pt_userId_toolId_key" ON "upvote_pt"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_pt_toolId_idx" ON "review_pt"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_pt_userId_toolId_key" ON "review_pt"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_ru_handle_idx" ON "category_ru"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_ru_handle_key" ON "category_ru"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ru_name_key" ON "tag_ru"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_ru_slug_key" ON "tag_ru"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_ru_slug_key" ON "tool_ru"("slug");

-- CreateIndex
CREATE INDEX "tool_ru_slug_idx" ON "tool_ru"("slug");

-- CreateIndex
CREATE INDEX "tool_ru_url_idx" ON "tool_ru"("url");

-- CreateIndex
CREATE INDEX "tool_ru_isFeatured_idx" ON "tool_ru"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_ru_isJustLaunched_idx" ON "tool_ru"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_ru_isAd_idx" ON "tool_ru"("isAd");

-- CreateIndex
CREATE INDEX "tool_ru_trafficRank_idx" ON "tool_ru"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_ru_ownerId_idx" ON "tool_ru"("ownerId");

-- CreateIndex
CREATE INDEX "tool_ru_status_idx" ON "tool_ru"("status");

-- CreateIndex
CREATE INDEX "tool_ru_toolifyUrl_idx" ON "tool_ru"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_ru_monthlyVisits_idx" ON "tool_ru"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_ru_upvoteCount_idx" ON "tool_ru"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_ru_userId_toolId_key" ON "upvote_ru"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_ru_toolId_idx" ON "review_ru"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_ru_userId_toolId_key" ON "review_ru"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_sv_handle_idx" ON "category_sv"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_sv_handle_key" ON "category_sv"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_sv_name_key" ON "tag_sv"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_sv_slug_key" ON "tag_sv"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_sv_slug_key" ON "tool_sv"("slug");

-- CreateIndex
CREATE INDEX "tool_sv_slug_idx" ON "tool_sv"("slug");

-- CreateIndex
CREATE INDEX "tool_sv_url_idx" ON "tool_sv"("url");

-- CreateIndex
CREATE INDEX "tool_sv_isFeatured_idx" ON "tool_sv"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_sv_isJustLaunched_idx" ON "tool_sv"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_sv_isAd_idx" ON "tool_sv"("isAd");

-- CreateIndex
CREATE INDEX "tool_sv_trafficRank_idx" ON "tool_sv"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_sv_ownerId_idx" ON "tool_sv"("ownerId");

-- CreateIndex
CREATE INDEX "tool_sv_status_idx" ON "tool_sv"("status");

-- CreateIndex
CREATE INDEX "tool_sv_toolifyUrl_idx" ON "tool_sv"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_sv_monthlyVisits_idx" ON "tool_sv"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_sv_upvoteCount_idx" ON "tool_sv"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_sv_userId_toolId_key" ON "upvote_sv"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_sv_toolId_idx" ON "review_sv"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_sv_userId_toolId_key" ON "review_sv"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_th_handle_idx" ON "category_th"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_th_handle_key" ON "category_th"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_th_name_key" ON "tag_th"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_th_slug_key" ON "tag_th"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_th_slug_key" ON "tool_th"("slug");

-- CreateIndex
CREATE INDEX "tool_th_slug_idx" ON "tool_th"("slug");

-- CreateIndex
CREATE INDEX "tool_th_url_idx" ON "tool_th"("url");

-- CreateIndex
CREATE INDEX "tool_th_isFeatured_idx" ON "tool_th"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_th_isJustLaunched_idx" ON "tool_th"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_th_isAd_idx" ON "tool_th"("isAd");

-- CreateIndex
CREATE INDEX "tool_th_trafficRank_idx" ON "tool_th"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_th_ownerId_idx" ON "tool_th"("ownerId");

-- CreateIndex
CREATE INDEX "tool_th_status_idx" ON "tool_th"("status");

-- CreateIndex
CREATE INDEX "tool_th_toolifyUrl_idx" ON "tool_th"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_th_monthlyVisits_idx" ON "tool_th"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_th_upvoteCount_idx" ON "tool_th"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_th_userId_toolId_key" ON "upvote_th"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_th_toolId_idx" ON "review_th"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_th_userId_toolId_key" ON "review_th"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_tr_handle_idx" ON "category_tr"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_tr_handle_key" ON "category_tr"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_tr_name_key" ON "tag_tr"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_tr_slug_key" ON "tag_tr"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_tr_slug_key" ON "tool_tr"("slug");

-- CreateIndex
CREATE INDEX "tool_tr_slug_idx" ON "tool_tr"("slug");

-- CreateIndex
CREATE INDEX "tool_tr_url_idx" ON "tool_tr"("url");

-- CreateIndex
CREATE INDEX "tool_tr_isFeatured_idx" ON "tool_tr"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_tr_isJustLaunched_idx" ON "tool_tr"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_tr_isAd_idx" ON "tool_tr"("isAd");

-- CreateIndex
CREATE INDEX "tool_tr_trafficRank_idx" ON "tool_tr"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_tr_ownerId_idx" ON "tool_tr"("ownerId");

-- CreateIndex
CREATE INDEX "tool_tr_status_idx" ON "tool_tr"("status");

-- CreateIndex
CREATE INDEX "tool_tr_toolifyUrl_idx" ON "tool_tr"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_tr_monthlyVisits_idx" ON "tool_tr"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_tr_upvoteCount_idx" ON "tool_tr"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_tr_userId_toolId_key" ON "upvote_tr"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_tr_toolId_idx" ON "review_tr"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_tr_userId_toolId_key" ON "review_tr"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_vi_handle_idx" ON "category_vi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_vi_handle_key" ON "category_vi"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_vi_name_key" ON "tag_vi"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_vi_slug_key" ON "tag_vi"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_vi_slug_key" ON "tool_vi"("slug");

-- CreateIndex
CREATE INDEX "tool_vi_slug_idx" ON "tool_vi"("slug");

-- CreateIndex
CREATE INDEX "tool_vi_url_idx" ON "tool_vi"("url");

-- CreateIndex
CREATE INDEX "tool_vi_isFeatured_idx" ON "tool_vi"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_vi_isJustLaunched_idx" ON "tool_vi"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_vi_isAd_idx" ON "tool_vi"("isAd");

-- CreateIndex
CREATE INDEX "tool_vi_trafficRank_idx" ON "tool_vi"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_vi_ownerId_idx" ON "tool_vi"("ownerId");

-- CreateIndex
CREATE INDEX "tool_vi_status_idx" ON "tool_vi"("status");

-- CreateIndex
CREATE INDEX "tool_vi_toolifyUrl_idx" ON "tool_vi"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_vi_monthlyVisits_idx" ON "tool_vi"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_vi_upvoteCount_idx" ON "tool_vi"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_vi_userId_toolId_key" ON "upvote_vi"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_vi_toolId_idx" ON "review_vi"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_vi_userId_toolId_key" ON "review_vi"("userId", "toolId");

-- CreateIndex
CREATE INDEX "category_zh_handle_idx" ON "category_zh"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "category_zh_handle_key" ON "category_zh"("handle");

-- CreateIndex
CREATE UNIQUE INDEX "tag_zh_name_key" ON "tag_zh"("name");

-- CreateIndex
CREATE UNIQUE INDEX "tag_zh_slug_key" ON "tag_zh"("slug");

-- CreateIndex
CREATE UNIQUE INDEX "tool_zh_slug_key" ON "tool_zh"("slug");

-- CreateIndex
CREATE INDEX "tool_zh_slug_idx" ON "tool_zh"("slug");

-- CreateIndex
CREATE INDEX "tool_zh_url_idx" ON "tool_zh"("url");

-- CreateIndex
CREATE INDEX "tool_zh_isFeatured_idx" ON "tool_zh"("isFeatured");

-- CreateIndex
CREATE INDEX "tool_zh_isJustLaunched_idx" ON "tool_zh"("isJustLaunched");

-- CreateIndex
CREATE INDEX "tool_zh_isAd_idx" ON "tool_zh"("isAd");

-- CreateIndex
CREATE INDEX "tool_zh_trafficRank_idx" ON "tool_zh"("trafficRank");

-- CreateIndex
CREATE INDEX "tool_zh_ownerId_idx" ON "tool_zh"("ownerId");

-- CreateIndex
CREATE INDEX "tool_zh_status_idx" ON "tool_zh"("status");

-- CreateIndex
CREATE INDEX "tool_zh_toolifyUrl_idx" ON "tool_zh"("toolifyUrl");

-- CreateIndex
CREATE INDEX "tool_zh_monthlyVisits_idx" ON "tool_zh"("monthlyVisits" DESC);

-- CreateIndex
CREATE INDEX "tool_zh_upvoteCount_idx" ON "tool_zh"("upvoteCount" DESC);

-- CreateIndex
CREATE UNIQUE INDEX "upvote_zh_userId_toolId_key" ON "upvote_zh"("userId", "toolId");

-- CreateIndex
CREATE INDEX "review_zh_toolId_idx" ON "review_zh"("toolId");

-- CreateIndex
CREATE UNIQUE INDEX "review_zh_userId_toolId_key" ON "review_zh"("userId", "toolId");

-- CreateIndex
CREATE INDEX "_ToolToCategory_ar_B_index" ON "_ToolToCategory_ar"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_ar_B_index" ON "_CategoryFeatured_ar"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_ar_B_index" ON "_ToolToTag_ar"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_ar_B_index" ON "_UserFavorites_ar"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_cs_B_index" ON "_ToolToCategory_cs"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_cs_B_index" ON "_CategoryFeatured_cs"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_cs_B_index" ON "_ToolToTag_cs"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_cs_B_index" ON "_UserFavorites_cs"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_da_B_index" ON "_ToolToCategory_da"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_da_B_index" ON "_CategoryFeatured_da"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_da_B_index" ON "_ToolToTag_da"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_da_B_index" ON "_UserFavorites_da"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_de_B_index" ON "_ToolToCategory_de"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_de_B_index" ON "_CategoryFeatured_de"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_de_B_index" ON "_ToolToTag_de"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_de_B_index" ON "_UserFavorites_de"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_en_B_index" ON "_ToolToCategory_en"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_en_B_index" ON "_CategoryFeatured_en"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_en_B_index" ON "_ToolToTag_en"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_en_B_index" ON "_UserFavorites_en"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_es_B_index" ON "_ToolToCategory_es"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_es_B_index" ON "_CategoryFeatured_es"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_es_B_index" ON "_ToolToTag_es"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_es_B_index" ON "_UserFavorites_es"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_fi_B_index" ON "_ToolToCategory_fi"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_fi_B_index" ON "_CategoryFeatured_fi"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_fi_B_index" ON "_ToolToTag_fi"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_fi_B_index" ON "_UserFavorites_fi"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_fil_B_index" ON "_ToolToCategory_fil"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_fil_B_index" ON "_CategoryFeatured_fil"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_fil_B_index" ON "_ToolToTag_fil"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_fil_B_index" ON "_UserFavorites_fil"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_fr_B_index" ON "_ToolToCategory_fr"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_fr_B_index" ON "_CategoryFeatured_fr"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_fr_B_index" ON "_ToolToTag_fr"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_fr_B_index" ON "_UserFavorites_fr"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_he_B_index" ON "_ToolToCategory_he"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_he_B_index" ON "_CategoryFeatured_he"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_he_B_index" ON "_ToolToTag_he"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_he_B_index" ON "_UserFavorites_he"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_hi_B_index" ON "_ToolToCategory_hi"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_hi_B_index" ON "_CategoryFeatured_hi"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_hi_B_index" ON "_ToolToTag_hi"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_hi_B_index" ON "_UserFavorites_hi"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_id_B_index" ON "_ToolToCategory_id"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_id_B_index" ON "_CategoryFeatured_id"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_id_B_index" ON "_ToolToTag_id"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_id_B_index" ON "_UserFavorites_id"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_it_B_index" ON "_ToolToCategory_it"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_it_B_index" ON "_CategoryFeatured_it"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_it_B_index" ON "_ToolToTag_it"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_it_B_index" ON "_UserFavorites_it"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_ja_B_index" ON "_ToolToCategory_ja"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_ja_B_index" ON "_CategoryFeatured_ja"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_ja_B_index" ON "_ToolToTag_ja"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_ja_B_index" ON "_UserFavorites_ja"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_km_B_index" ON "_ToolToCategory_km"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_km_B_index" ON "_CategoryFeatured_km"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_km_B_index" ON "_ToolToTag_km"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_km_B_index" ON "_UserFavorites_km"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_ko_B_index" ON "_ToolToCategory_ko"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_ko_B_index" ON "_CategoryFeatured_ko"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_ko_B_index" ON "_ToolToTag_ko"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_ko_B_index" ON "_UserFavorites_ko"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_lo_B_index" ON "_ToolToCategory_lo"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_lo_B_index" ON "_CategoryFeatured_lo"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_lo_B_index" ON "_ToolToTag_lo"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_lo_B_index" ON "_UserFavorites_lo"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_ms_B_index" ON "_ToolToCategory_ms"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_ms_B_index" ON "_CategoryFeatured_ms"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_ms_B_index" ON "_ToolToTag_ms"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_ms_B_index" ON "_UserFavorites_ms"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_nl_B_index" ON "_ToolToCategory_nl"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_nl_B_index" ON "_CategoryFeatured_nl"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_nl_B_index" ON "_ToolToTag_nl"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_nl_B_index" ON "_UserFavorites_nl"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_no_B_index" ON "_ToolToCategory_no"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_no_B_index" ON "_CategoryFeatured_no"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_no_B_index" ON "_ToolToTag_no"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_no_B_index" ON "_UserFavorites_no"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_pl_B_index" ON "_ToolToCategory_pl"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_pl_B_index" ON "_CategoryFeatured_pl"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_pl_B_index" ON "_ToolToTag_pl"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_pl_B_index" ON "_UserFavorites_pl"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_pt_B_index" ON "_ToolToCategory_pt"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_pt_B_index" ON "_CategoryFeatured_pt"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_pt_B_index" ON "_ToolToTag_pt"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_pt_B_index" ON "_UserFavorites_pt"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_ru_B_index" ON "_ToolToCategory_ru"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_ru_B_index" ON "_CategoryFeatured_ru"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_ru_B_index" ON "_ToolToTag_ru"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_ru_B_index" ON "_UserFavorites_ru"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_sv_B_index" ON "_ToolToCategory_sv"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_sv_B_index" ON "_CategoryFeatured_sv"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_sv_B_index" ON "_ToolToTag_sv"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_sv_B_index" ON "_UserFavorites_sv"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_th_B_index" ON "_ToolToCategory_th"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_th_B_index" ON "_CategoryFeatured_th"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_th_B_index" ON "_ToolToTag_th"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_th_B_index" ON "_UserFavorites_th"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_tr_B_index" ON "_ToolToCategory_tr"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_tr_B_index" ON "_CategoryFeatured_tr"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_tr_B_index" ON "_ToolToTag_tr"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_tr_B_index" ON "_UserFavorites_tr"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_vi_B_index" ON "_ToolToCategory_vi"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_vi_B_index" ON "_CategoryFeatured_vi"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_vi_B_index" ON "_ToolToTag_vi"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_vi_B_index" ON "_UserFavorites_vi"("B");

-- CreateIndex
CREATE INDEX "_ToolToCategory_zh_B_index" ON "_ToolToCategory_zh"("B");

-- CreateIndex
CREATE INDEX "_CategoryFeatured_zh_B_index" ON "_CategoryFeatured_zh"("B");

-- CreateIndex
CREATE INDEX "_ToolToTag_zh_B_index" ON "_ToolToTag_zh"("B");

-- CreateIndex
CREATE INDEX "_UserFavorites_zh_B_index" ON "_UserFavorites_zh"("B");

-- AddForeignKey
ALTER TABLE "category_ar" ADD CONSTRAINT "category_ar_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_ar"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_ar" ADD CONSTRAINT "tool_ar_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_ar" ADD CONSTRAINT "pricing_plan_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_ar" ADD CONSTRAINT "feature_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_ar" ADD CONSTRAINT "faq_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ar" ADD CONSTRAINT "upvote_ar_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ar" ADD CONSTRAINT "upvote_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ar" ADD CONSTRAINT "review_ar_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ar" ADD CONSTRAINT "review_ar_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_cs" ADD CONSTRAINT "category_cs_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_cs"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_cs" ADD CONSTRAINT "tool_cs_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_cs" ADD CONSTRAINT "pricing_plan_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_cs" ADD CONSTRAINT "feature_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_cs" ADD CONSTRAINT "faq_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_cs" ADD CONSTRAINT "upvote_cs_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_cs" ADD CONSTRAINT "upvote_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_cs" ADD CONSTRAINT "review_cs_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_cs" ADD CONSTRAINT "review_cs_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_da" ADD CONSTRAINT "category_da_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_da"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_da" ADD CONSTRAINT "tool_da_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_da" ADD CONSTRAINT "pricing_plan_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_da" ADD CONSTRAINT "feature_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_da" ADD CONSTRAINT "faq_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_da" ADD CONSTRAINT "upvote_da_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_da" ADD CONSTRAINT "upvote_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_da" ADD CONSTRAINT "review_da_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_da" ADD CONSTRAINT "review_da_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_de" ADD CONSTRAINT "category_de_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_de"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_de" ADD CONSTRAINT "tool_de_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_de" ADD CONSTRAINT "pricing_plan_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_de" ADD CONSTRAINT "feature_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_de" ADD CONSTRAINT "faq_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_de" ADD CONSTRAINT "upvote_de_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_de" ADD CONSTRAINT "upvote_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_de" ADD CONSTRAINT "review_de_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_de" ADD CONSTRAINT "review_de_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_en" ADD CONSTRAINT "category_en_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_en"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_en" ADD CONSTRAINT "tool_en_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_en" ADD CONSTRAINT "pricing_plan_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_en" ADD CONSTRAINT "feature_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_en" ADD CONSTRAINT "faq_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_en" ADD CONSTRAINT "upvote_en_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_en" ADD CONSTRAINT "upvote_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_en" ADD CONSTRAINT "review_en_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_en" ADD CONSTRAINT "review_en_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_es" ADD CONSTRAINT "category_es_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_es"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_es" ADD CONSTRAINT "tool_es_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_es" ADD CONSTRAINT "pricing_plan_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_es" ADD CONSTRAINT "feature_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_es" ADD CONSTRAINT "faq_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_es" ADD CONSTRAINT "upvote_es_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_es" ADD CONSTRAINT "upvote_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_es" ADD CONSTRAINT "review_es_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_es" ADD CONSTRAINT "review_es_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_fi" ADD CONSTRAINT "category_fi_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_fi"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_fi" ADD CONSTRAINT "tool_fi_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_fi" ADD CONSTRAINT "pricing_plan_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_fi" ADD CONSTRAINT "feature_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_fi" ADD CONSTRAINT "faq_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_fi" ADD CONSTRAINT "upvote_fi_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_fi" ADD CONSTRAINT "upvote_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_fi" ADD CONSTRAINT "review_fi_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_fi" ADD CONSTRAINT "review_fi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_fil" ADD CONSTRAINT "category_fil_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_fil"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_fil" ADD CONSTRAINT "tool_fil_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_fil" ADD CONSTRAINT "pricing_plan_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_fil" ADD CONSTRAINT "feature_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_fil" ADD CONSTRAINT "faq_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_fil" ADD CONSTRAINT "upvote_fil_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_fil" ADD CONSTRAINT "upvote_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_fil" ADD CONSTRAINT "review_fil_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_fil" ADD CONSTRAINT "review_fil_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_fr" ADD CONSTRAINT "category_fr_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_fr"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_fr" ADD CONSTRAINT "tool_fr_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_fr" ADD CONSTRAINT "pricing_plan_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_fr" ADD CONSTRAINT "feature_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_fr" ADD CONSTRAINT "faq_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_fr" ADD CONSTRAINT "upvote_fr_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_fr" ADD CONSTRAINT "upvote_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_fr" ADD CONSTRAINT "review_fr_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_fr" ADD CONSTRAINT "review_fr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_he" ADD CONSTRAINT "category_he_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_he"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_he" ADD CONSTRAINT "tool_he_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_he" ADD CONSTRAINT "pricing_plan_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_he" ADD CONSTRAINT "feature_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_he" ADD CONSTRAINT "faq_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_he" ADD CONSTRAINT "upvote_he_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_he" ADD CONSTRAINT "upvote_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_he" ADD CONSTRAINT "review_he_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_he" ADD CONSTRAINT "review_he_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_hi" ADD CONSTRAINT "category_hi_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_hi"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_hi" ADD CONSTRAINT "tool_hi_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_hi" ADD CONSTRAINT "pricing_plan_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_hi" ADD CONSTRAINT "feature_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_hi" ADD CONSTRAINT "faq_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_hi" ADD CONSTRAINT "upvote_hi_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_hi" ADD CONSTRAINT "upvote_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_hi" ADD CONSTRAINT "review_hi_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_hi" ADD CONSTRAINT "review_hi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_id" ADD CONSTRAINT "category_id_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_id"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_id" ADD CONSTRAINT "tool_id_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_id" ADD CONSTRAINT "pricing_plan_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_id" ADD CONSTRAINT "feature_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_id" ADD CONSTRAINT "faq_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_id" ADD CONSTRAINT "upvote_id_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_id" ADD CONSTRAINT "upvote_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_id" ADD CONSTRAINT "review_id_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_id" ADD CONSTRAINT "review_id_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_it" ADD CONSTRAINT "category_it_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_it"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_it" ADD CONSTRAINT "tool_it_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_it" ADD CONSTRAINT "pricing_plan_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_it" ADD CONSTRAINT "feature_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_it" ADD CONSTRAINT "faq_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_it" ADD CONSTRAINT "upvote_it_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_it" ADD CONSTRAINT "upvote_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_it" ADD CONSTRAINT "review_it_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_it" ADD CONSTRAINT "review_it_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_ja" ADD CONSTRAINT "category_ja_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_ja"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_ja" ADD CONSTRAINT "tool_ja_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_ja" ADD CONSTRAINT "pricing_plan_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_ja" ADD CONSTRAINT "feature_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_ja" ADD CONSTRAINT "faq_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ja" ADD CONSTRAINT "upvote_ja_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ja" ADD CONSTRAINT "upvote_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ja" ADD CONSTRAINT "review_ja_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ja" ADD CONSTRAINT "review_ja_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_km" ADD CONSTRAINT "category_km_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_km"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_km" ADD CONSTRAINT "tool_km_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_km" ADD CONSTRAINT "pricing_plan_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_km" ADD CONSTRAINT "feature_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_km" ADD CONSTRAINT "faq_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_km" ADD CONSTRAINT "upvote_km_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_km" ADD CONSTRAINT "upvote_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_km" ADD CONSTRAINT "review_km_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_km" ADD CONSTRAINT "review_km_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_ko" ADD CONSTRAINT "category_ko_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_ko"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_ko" ADD CONSTRAINT "tool_ko_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_ko" ADD CONSTRAINT "pricing_plan_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_ko" ADD CONSTRAINT "feature_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_ko" ADD CONSTRAINT "faq_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ko" ADD CONSTRAINT "upvote_ko_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ko" ADD CONSTRAINT "upvote_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ko" ADD CONSTRAINT "review_ko_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ko" ADD CONSTRAINT "review_ko_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_lo" ADD CONSTRAINT "category_lo_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_lo"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_lo" ADD CONSTRAINT "tool_lo_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_lo" ADD CONSTRAINT "pricing_plan_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_lo" ADD CONSTRAINT "feature_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_lo" ADD CONSTRAINT "faq_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_lo" ADD CONSTRAINT "upvote_lo_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_lo" ADD CONSTRAINT "upvote_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_lo" ADD CONSTRAINT "review_lo_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_lo" ADD CONSTRAINT "review_lo_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_ms" ADD CONSTRAINT "category_ms_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_ms"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_ms" ADD CONSTRAINT "tool_ms_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_ms" ADD CONSTRAINT "pricing_plan_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_ms" ADD CONSTRAINT "feature_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_ms" ADD CONSTRAINT "faq_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ms" ADD CONSTRAINT "upvote_ms_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ms" ADD CONSTRAINT "upvote_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ms" ADD CONSTRAINT "review_ms_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ms" ADD CONSTRAINT "review_ms_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_nl" ADD CONSTRAINT "category_nl_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_nl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_nl" ADD CONSTRAINT "tool_nl_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_nl" ADD CONSTRAINT "pricing_plan_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_nl" ADD CONSTRAINT "feature_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_nl" ADD CONSTRAINT "faq_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_nl" ADD CONSTRAINT "upvote_nl_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_nl" ADD CONSTRAINT "upvote_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_nl" ADD CONSTRAINT "review_nl_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_nl" ADD CONSTRAINT "review_nl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_no" ADD CONSTRAINT "category_no_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_no"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_no" ADD CONSTRAINT "tool_no_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_no" ADD CONSTRAINT "pricing_plan_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_no" ADD CONSTRAINT "feature_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_no" ADD CONSTRAINT "faq_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_no" ADD CONSTRAINT "upvote_no_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_no" ADD CONSTRAINT "upvote_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_no" ADD CONSTRAINT "review_no_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_no" ADD CONSTRAINT "review_no_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_pl" ADD CONSTRAINT "category_pl_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_pl"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_pl" ADD CONSTRAINT "tool_pl_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_pl" ADD CONSTRAINT "pricing_plan_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_pl" ADD CONSTRAINT "feature_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_pl" ADD CONSTRAINT "faq_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_pl" ADD CONSTRAINT "upvote_pl_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_pl" ADD CONSTRAINT "upvote_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_pl" ADD CONSTRAINT "review_pl_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_pl" ADD CONSTRAINT "review_pl_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_pt" ADD CONSTRAINT "category_pt_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_pt"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_pt" ADD CONSTRAINT "tool_pt_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_pt" ADD CONSTRAINT "pricing_plan_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_pt" ADD CONSTRAINT "feature_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_pt" ADD CONSTRAINT "faq_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_pt" ADD CONSTRAINT "upvote_pt_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_pt" ADD CONSTRAINT "upvote_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_pt" ADD CONSTRAINT "review_pt_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_pt" ADD CONSTRAINT "review_pt_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_ru" ADD CONSTRAINT "category_ru_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_ru"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_ru" ADD CONSTRAINT "tool_ru_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_ru" ADD CONSTRAINT "pricing_plan_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_ru" ADD CONSTRAINT "feature_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_ru" ADD CONSTRAINT "faq_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ru" ADD CONSTRAINT "upvote_ru_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_ru" ADD CONSTRAINT "upvote_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ru" ADD CONSTRAINT "review_ru_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_ru" ADD CONSTRAINT "review_ru_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_sv" ADD CONSTRAINT "category_sv_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_sv"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_sv" ADD CONSTRAINT "tool_sv_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_sv" ADD CONSTRAINT "pricing_plan_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_sv" ADD CONSTRAINT "feature_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_sv" ADD CONSTRAINT "faq_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_sv" ADD CONSTRAINT "upvote_sv_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_sv" ADD CONSTRAINT "upvote_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_sv" ADD CONSTRAINT "review_sv_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_sv" ADD CONSTRAINT "review_sv_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_th" ADD CONSTRAINT "category_th_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_th"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_th" ADD CONSTRAINT "tool_th_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_th" ADD CONSTRAINT "pricing_plan_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_th" ADD CONSTRAINT "feature_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_th" ADD CONSTRAINT "faq_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_th" ADD CONSTRAINT "upvote_th_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_th" ADD CONSTRAINT "upvote_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_th" ADD CONSTRAINT "review_th_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_th" ADD CONSTRAINT "review_th_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_tr" ADD CONSTRAINT "category_tr_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_tr"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_tr" ADD CONSTRAINT "tool_tr_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_tr" ADD CONSTRAINT "pricing_plan_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_tr" ADD CONSTRAINT "feature_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_tr" ADD CONSTRAINT "faq_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_tr" ADD CONSTRAINT "upvote_tr_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_tr" ADD CONSTRAINT "upvote_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_tr" ADD CONSTRAINT "review_tr_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_tr" ADD CONSTRAINT "review_tr_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_vi" ADD CONSTRAINT "category_vi_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_vi"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_vi" ADD CONSTRAINT "tool_vi_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_vi" ADD CONSTRAINT "pricing_plan_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_vi" ADD CONSTRAINT "feature_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_vi" ADD CONSTRAINT "faq_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_vi" ADD CONSTRAINT "upvote_vi_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_vi" ADD CONSTRAINT "upvote_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_vi" ADD CONSTRAINT "review_vi_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_vi" ADD CONSTRAINT "review_vi_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "category_zh" ADD CONSTRAINT "category_zh_parentId_fkey" FOREIGN KEY ("parentId") REFERENCES "category_zh"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "tool_zh" ADD CONSTRAINT "tool_zh_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "pricing_plan_zh" ADD CONSTRAINT "pricing_plan_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "feature_zh" ADD CONSTRAINT "feature_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "faq_zh" ADD CONSTRAINT "faq_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_zh" ADD CONSTRAINT "upvote_zh_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "upvote_zh" ADD CONSTRAINT "upvote_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_zh" ADD CONSTRAINT "review_zh_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "review_zh" ADD CONSTRAINT "review_zh_toolId_fkey" FOREIGN KEY ("toolId") REFERENCES "tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ar" ADD CONSTRAINT "_ToolToCategory_ar_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ar" ADD CONSTRAINT "_ToolToCategory_ar_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ar" ADD CONSTRAINT "_CategoryFeatured_ar_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ar" ADD CONSTRAINT "_CategoryFeatured_ar_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ar" ADD CONSTRAINT "_ToolToTag_ar_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ar" ADD CONSTRAINT "_ToolToTag_ar_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ar" ADD CONSTRAINT "_UserFavorites_ar_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_ar"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ar" ADD CONSTRAINT "_UserFavorites_ar_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_cs" ADD CONSTRAINT "_ToolToCategory_cs_A_fkey" FOREIGN KEY ("A") REFERENCES "category_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_cs" ADD CONSTRAINT "_ToolToCategory_cs_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_cs" ADD CONSTRAINT "_CategoryFeatured_cs_A_fkey" FOREIGN KEY ("A") REFERENCES "category_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_cs" ADD CONSTRAINT "_CategoryFeatured_cs_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_cs" ADD CONSTRAINT "_ToolToTag_cs_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_cs" ADD CONSTRAINT "_ToolToTag_cs_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_cs" ADD CONSTRAINT "_UserFavorites_cs_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_cs"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_cs" ADD CONSTRAINT "_UserFavorites_cs_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_da" ADD CONSTRAINT "_ToolToCategory_da_A_fkey" FOREIGN KEY ("A") REFERENCES "category_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_da" ADD CONSTRAINT "_ToolToCategory_da_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_da" ADD CONSTRAINT "_CategoryFeatured_da_A_fkey" FOREIGN KEY ("A") REFERENCES "category_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_da" ADD CONSTRAINT "_CategoryFeatured_da_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_da" ADD CONSTRAINT "_ToolToTag_da_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_da" ADD CONSTRAINT "_ToolToTag_da_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_da" ADD CONSTRAINT "_UserFavorites_da_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_da"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_da" ADD CONSTRAINT "_UserFavorites_da_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_de" ADD CONSTRAINT "_ToolToCategory_de_A_fkey" FOREIGN KEY ("A") REFERENCES "category_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_de" ADD CONSTRAINT "_ToolToCategory_de_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_de" ADD CONSTRAINT "_CategoryFeatured_de_A_fkey" FOREIGN KEY ("A") REFERENCES "category_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_de" ADD CONSTRAINT "_CategoryFeatured_de_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_de" ADD CONSTRAINT "_ToolToTag_de_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_de" ADD CONSTRAINT "_ToolToTag_de_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_de" ADD CONSTRAINT "_UserFavorites_de_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_de"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_de" ADD CONSTRAINT "_UserFavorites_de_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_en" ADD CONSTRAINT "_ToolToCategory_en_A_fkey" FOREIGN KEY ("A") REFERENCES "category_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_en" ADD CONSTRAINT "_ToolToCategory_en_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_en" ADD CONSTRAINT "_CategoryFeatured_en_A_fkey" FOREIGN KEY ("A") REFERENCES "category_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_en" ADD CONSTRAINT "_CategoryFeatured_en_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_en" ADD CONSTRAINT "_ToolToTag_en_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_en" ADD CONSTRAINT "_ToolToTag_en_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_en" ADD CONSTRAINT "_UserFavorites_en_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_en"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_en" ADD CONSTRAINT "_UserFavorites_en_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_es" ADD CONSTRAINT "_ToolToCategory_es_A_fkey" FOREIGN KEY ("A") REFERENCES "category_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_es" ADD CONSTRAINT "_ToolToCategory_es_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_es" ADD CONSTRAINT "_CategoryFeatured_es_A_fkey" FOREIGN KEY ("A") REFERENCES "category_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_es" ADD CONSTRAINT "_CategoryFeatured_es_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_es" ADD CONSTRAINT "_ToolToTag_es_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_es" ADD CONSTRAINT "_ToolToTag_es_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_es" ADD CONSTRAINT "_UserFavorites_es_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_es"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_es" ADD CONSTRAINT "_UserFavorites_es_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fi" ADD CONSTRAINT "_ToolToCategory_fi_A_fkey" FOREIGN KEY ("A") REFERENCES "category_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fi" ADD CONSTRAINT "_ToolToCategory_fi_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fi" ADD CONSTRAINT "_CategoryFeatured_fi_A_fkey" FOREIGN KEY ("A") REFERENCES "category_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fi" ADD CONSTRAINT "_CategoryFeatured_fi_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fi" ADD CONSTRAINT "_ToolToTag_fi_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fi" ADD CONSTRAINT "_ToolToTag_fi_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_fi" ADD CONSTRAINT "_UserFavorites_fi_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_fi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_fi" ADD CONSTRAINT "_UserFavorites_fi_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fil" ADD CONSTRAINT "_ToolToCategory_fil_A_fkey" FOREIGN KEY ("A") REFERENCES "category_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fil" ADD CONSTRAINT "_ToolToCategory_fil_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fil" ADD CONSTRAINT "_CategoryFeatured_fil_A_fkey" FOREIGN KEY ("A") REFERENCES "category_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fil" ADD CONSTRAINT "_CategoryFeatured_fil_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fil" ADD CONSTRAINT "_ToolToTag_fil_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fil" ADD CONSTRAINT "_ToolToTag_fil_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_fil" ADD CONSTRAINT "_UserFavorites_fil_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_fil"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_fil" ADD CONSTRAINT "_UserFavorites_fil_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fr" ADD CONSTRAINT "_ToolToCategory_fr_A_fkey" FOREIGN KEY ("A") REFERENCES "category_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_fr" ADD CONSTRAINT "_ToolToCategory_fr_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fr" ADD CONSTRAINT "_CategoryFeatured_fr_A_fkey" FOREIGN KEY ("A") REFERENCES "category_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_fr" ADD CONSTRAINT "_CategoryFeatured_fr_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fr" ADD CONSTRAINT "_ToolToTag_fr_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_fr" ADD CONSTRAINT "_ToolToTag_fr_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_fr" ADD CONSTRAINT "_UserFavorites_fr_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_fr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_fr" ADD CONSTRAINT "_UserFavorites_fr_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_he" ADD CONSTRAINT "_ToolToCategory_he_A_fkey" FOREIGN KEY ("A") REFERENCES "category_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_he" ADD CONSTRAINT "_ToolToCategory_he_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_he" ADD CONSTRAINT "_CategoryFeatured_he_A_fkey" FOREIGN KEY ("A") REFERENCES "category_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_he" ADD CONSTRAINT "_CategoryFeatured_he_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_he" ADD CONSTRAINT "_ToolToTag_he_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_he" ADD CONSTRAINT "_ToolToTag_he_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_he" ADD CONSTRAINT "_UserFavorites_he_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_he"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_he" ADD CONSTRAINT "_UserFavorites_he_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_hi" ADD CONSTRAINT "_ToolToCategory_hi_A_fkey" FOREIGN KEY ("A") REFERENCES "category_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_hi" ADD CONSTRAINT "_ToolToCategory_hi_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_hi" ADD CONSTRAINT "_CategoryFeatured_hi_A_fkey" FOREIGN KEY ("A") REFERENCES "category_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_hi" ADD CONSTRAINT "_CategoryFeatured_hi_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_hi" ADD CONSTRAINT "_ToolToTag_hi_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_hi" ADD CONSTRAINT "_ToolToTag_hi_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_hi" ADD CONSTRAINT "_UserFavorites_hi_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_hi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_hi" ADD CONSTRAINT "_UserFavorites_hi_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_id" ADD CONSTRAINT "_ToolToCategory_id_A_fkey" FOREIGN KEY ("A") REFERENCES "category_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_id" ADD CONSTRAINT "_ToolToCategory_id_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_id" ADD CONSTRAINT "_CategoryFeatured_id_A_fkey" FOREIGN KEY ("A") REFERENCES "category_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_id" ADD CONSTRAINT "_CategoryFeatured_id_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_id" ADD CONSTRAINT "_ToolToTag_id_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_id" ADD CONSTRAINT "_ToolToTag_id_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_id" ADD CONSTRAINT "_UserFavorites_id_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_id"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_id" ADD CONSTRAINT "_UserFavorites_id_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_it" ADD CONSTRAINT "_ToolToCategory_it_A_fkey" FOREIGN KEY ("A") REFERENCES "category_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_it" ADD CONSTRAINT "_ToolToCategory_it_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_it" ADD CONSTRAINT "_CategoryFeatured_it_A_fkey" FOREIGN KEY ("A") REFERENCES "category_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_it" ADD CONSTRAINT "_CategoryFeatured_it_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_it" ADD CONSTRAINT "_ToolToTag_it_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_it" ADD CONSTRAINT "_ToolToTag_it_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_it" ADD CONSTRAINT "_UserFavorites_it_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_it"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_it" ADD CONSTRAINT "_UserFavorites_it_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ja" ADD CONSTRAINT "_ToolToCategory_ja_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ja" ADD CONSTRAINT "_ToolToCategory_ja_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ja" ADD CONSTRAINT "_CategoryFeatured_ja_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ja" ADD CONSTRAINT "_CategoryFeatured_ja_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ja" ADD CONSTRAINT "_ToolToTag_ja_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ja" ADD CONSTRAINT "_ToolToTag_ja_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ja" ADD CONSTRAINT "_UserFavorites_ja_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_ja"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ja" ADD CONSTRAINT "_UserFavorites_ja_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_km" ADD CONSTRAINT "_ToolToCategory_km_A_fkey" FOREIGN KEY ("A") REFERENCES "category_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_km" ADD CONSTRAINT "_ToolToCategory_km_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_km" ADD CONSTRAINT "_CategoryFeatured_km_A_fkey" FOREIGN KEY ("A") REFERENCES "category_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_km" ADD CONSTRAINT "_CategoryFeatured_km_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_km" ADD CONSTRAINT "_ToolToTag_km_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_km" ADD CONSTRAINT "_ToolToTag_km_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_km" ADD CONSTRAINT "_UserFavorites_km_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_km"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_km" ADD CONSTRAINT "_UserFavorites_km_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ko" ADD CONSTRAINT "_ToolToCategory_ko_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ko" ADD CONSTRAINT "_ToolToCategory_ko_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ko" ADD CONSTRAINT "_CategoryFeatured_ko_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ko" ADD CONSTRAINT "_CategoryFeatured_ko_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ko" ADD CONSTRAINT "_ToolToTag_ko_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ko" ADD CONSTRAINT "_ToolToTag_ko_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ko" ADD CONSTRAINT "_UserFavorites_ko_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_ko"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ko" ADD CONSTRAINT "_UserFavorites_ko_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_lo" ADD CONSTRAINT "_ToolToCategory_lo_A_fkey" FOREIGN KEY ("A") REFERENCES "category_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_lo" ADD CONSTRAINT "_ToolToCategory_lo_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_lo" ADD CONSTRAINT "_CategoryFeatured_lo_A_fkey" FOREIGN KEY ("A") REFERENCES "category_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_lo" ADD CONSTRAINT "_CategoryFeatured_lo_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_lo" ADD CONSTRAINT "_ToolToTag_lo_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_lo" ADD CONSTRAINT "_ToolToTag_lo_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_lo" ADD CONSTRAINT "_UserFavorites_lo_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_lo"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_lo" ADD CONSTRAINT "_UserFavorites_lo_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ms" ADD CONSTRAINT "_ToolToCategory_ms_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ms" ADD CONSTRAINT "_ToolToCategory_ms_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ms" ADD CONSTRAINT "_CategoryFeatured_ms_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ms" ADD CONSTRAINT "_CategoryFeatured_ms_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ms" ADD CONSTRAINT "_ToolToTag_ms_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ms" ADD CONSTRAINT "_ToolToTag_ms_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ms" ADD CONSTRAINT "_UserFavorites_ms_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_ms"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ms" ADD CONSTRAINT "_UserFavorites_ms_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_nl" ADD CONSTRAINT "_ToolToCategory_nl_A_fkey" FOREIGN KEY ("A") REFERENCES "category_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_nl" ADD CONSTRAINT "_ToolToCategory_nl_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_nl" ADD CONSTRAINT "_CategoryFeatured_nl_A_fkey" FOREIGN KEY ("A") REFERENCES "category_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_nl" ADD CONSTRAINT "_CategoryFeatured_nl_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_nl" ADD CONSTRAINT "_ToolToTag_nl_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_nl" ADD CONSTRAINT "_ToolToTag_nl_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_nl" ADD CONSTRAINT "_UserFavorites_nl_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_nl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_nl" ADD CONSTRAINT "_UserFavorites_nl_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_no" ADD CONSTRAINT "_ToolToCategory_no_A_fkey" FOREIGN KEY ("A") REFERENCES "category_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_no" ADD CONSTRAINT "_ToolToCategory_no_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_no" ADD CONSTRAINT "_CategoryFeatured_no_A_fkey" FOREIGN KEY ("A") REFERENCES "category_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_no" ADD CONSTRAINT "_CategoryFeatured_no_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_no" ADD CONSTRAINT "_ToolToTag_no_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_no" ADD CONSTRAINT "_ToolToTag_no_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_no" ADD CONSTRAINT "_UserFavorites_no_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_no"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_no" ADD CONSTRAINT "_UserFavorites_no_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_pl" ADD CONSTRAINT "_ToolToCategory_pl_A_fkey" FOREIGN KEY ("A") REFERENCES "category_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_pl" ADD CONSTRAINT "_ToolToCategory_pl_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_pl" ADD CONSTRAINT "_CategoryFeatured_pl_A_fkey" FOREIGN KEY ("A") REFERENCES "category_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_pl" ADD CONSTRAINT "_CategoryFeatured_pl_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_pl" ADD CONSTRAINT "_ToolToTag_pl_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_pl" ADD CONSTRAINT "_ToolToTag_pl_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_pl" ADD CONSTRAINT "_UserFavorites_pl_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_pl"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_pl" ADD CONSTRAINT "_UserFavorites_pl_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_pt" ADD CONSTRAINT "_ToolToCategory_pt_A_fkey" FOREIGN KEY ("A") REFERENCES "category_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_pt" ADD CONSTRAINT "_ToolToCategory_pt_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_pt" ADD CONSTRAINT "_CategoryFeatured_pt_A_fkey" FOREIGN KEY ("A") REFERENCES "category_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_pt" ADD CONSTRAINT "_CategoryFeatured_pt_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_pt" ADD CONSTRAINT "_ToolToTag_pt_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_pt" ADD CONSTRAINT "_ToolToTag_pt_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_pt" ADD CONSTRAINT "_UserFavorites_pt_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_pt"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_pt" ADD CONSTRAINT "_UserFavorites_pt_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ru" ADD CONSTRAINT "_ToolToCategory_ru_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_ru" ADD CONSTRAINT "_ToolToCategory_ru_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ru" ADD CONSTRAINT "_CategoryFeatured_ru_A_fkey" FOREIGN KEY ("A") REFERENCES "category_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_ru" ADD CONSTRAINT "_CategoryFeatured_ru_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ru" ADD CONSTRAINT "_ToolToTag_ru_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_ru" ADD CONSTRAINT "_ToolToTag_ru_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ru" ADD CONSTRAINT "_UserFavorites_ru_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_ru"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_ru" ADD CONSTRAINT "_UserFavorites_ru_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_sv" ADD CONSTRAINT "_ToolToCategory_sv_A_fkey" FOREIGN KEY ("A") REFERENCES "category_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_sv" ADD CONSTRAINT "_ToolToCategory_sv_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_sv" ADD CONSTRAINT "_CategoryFeatured_sv_A_fkey" FOREIGN KEY ("A") REFERENCES "category_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_sv" ADD CONSTRAINT "_CategoryFeatured_sv_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_sv" ADD CONSTRAINT "_ToolToTag_sv_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_sv" ADD CONSTRAINT "_ToolToTag_sv_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_sv" ADD CONSTRAINT "_UserFavorites_sv_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_sv"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_sv" ADD CONSTRAINT "_UserFavorites_sv_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_th" ADD CONSTRAINT "_ToolToCategory_th_A_fkey" FOREIGN KEY ("A") REFERENCES "category_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_th" ADD CONSTRAINT "_ToolToCategory_th_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_th" ADD CONSTRAINT "_CategoryFeatured_th_A_fkey" FOREIGN KEY ("A") REFERENCES "category_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_th" ADD CONSTRAINT "_CategoryFeatured_th_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_th" ADD CONSTRAINT "_ToolToTag_th_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_th" ADD CONSTRAINT "_ToolToTag_th_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_th" ADD CONSTRAINT "_UserFavorites_th_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_th"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_th" ADD CONSTRAINT "_UserFavorites_th_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_tr" ADD CONSTRAINT "_ToolToCategory_tr_A_fkey" FOREIGN KEY ("A") REFERENCES "category_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_tr" ADD CONSTRAINT "_ToolToCategory_tr_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_tr" ADD CONSTRAINT "_CategoryFeatured_tr_A_fkey" FOREIGN KEY ("A") REFERENCES "category_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_tr" ADD CONSTRAINT "_CategoryFeatured_tr_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_tr" ADD CONSTRAINT "_ToolToTag_tr_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_tr" ADD CONSTRAINT "_ToolToTag_tr_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_tr" ADD CONSTRAINT "_UserFavorites_tr_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_tr"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_tr" ADD CONSTRAINT "_UserFavorites_tr_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_vi" ADD CONSTRAINT "_ToolToCategory_vi_A_fkey" FOREIGN KEY ("A") REFERENCES "category_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_vi" ADD CONSTRAINT "_ToolToCategory_vi_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_vi" ADD CONSTRAINT "_CategoryFeatured_vi_A_fkey" FOREIGN KEY ("A") REFERENCES "category_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_vi" ADD CONSTRAINT "_CategoryFeatured_vi_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_vi" ADD CONSTRAINT "_ToolToTag_vi_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_vi" ADD CONSTRAINT "_ToolToTag_vi_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_vi" ADD CONSTRAINT "_UserFavorites_vi_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_vi"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_vi" ADD CONSTRAINT "_UserFavorites_vi_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_zh" ADD CONSTRAINT "_ToolToCategory_zh_A_fkey" FOREIGN KEY ("A") REFERENCES "category_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToCategory_zh" ADD CONSTRAINT "_ToolToCategory_zh_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_zh" ADD CONSTRAINT "_CategoryFeatured_zh_A_fkey" FOREIGN KEY ("A") REFERENCES "category_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_CategoryFeatured_zh" ADD CONSTRAINT "_CategoryFeatured_zh_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_zh" ADD CONSTRAINT "_ToolToTag_zh_A_fkey" FOREIGN KEY ("A") REFERENCES "tag_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_ToolToTag_zh" ADD CONSTRAINT "_ToolToTag_zh_B_fkey" FOREIGN KEY ("B") REFERENCES "tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_zh" ADD CONSTRAINT "_UserFavorites_zh_A_fkey" FOREIGN KEY ("A") REFERENCES "tool_zh"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "_UserFavorites_zh" ADD CONSTRAINT "_UserFavorites_zh_B_fkey" FOREIGN KEY ("B") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;
