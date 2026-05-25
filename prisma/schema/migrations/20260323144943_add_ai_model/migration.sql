-- CreateTable
CREATE TABLE "AIModel" (
    "id" TEXT NOT NULL,
    "slug" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "provider" TEXT NOT NULL,
    "architecture" TEXT,
    "contextWindow" INTEGER,
    "parameters" TEXT,
    "trainingDataCutoff" TIMESTAMP(3),
    "releaseDate" TIMESTAMP(3),
    "costPer1kTokens" DOUBLE PRECISION,
    "website" TEXT,
    "logoUrl" TEXT,
    "isPublished" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "AIModel_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "AIModel_slug_key" ON "AIModel"("slug");

-- CreateIndex
CREATE INDEX "AIModel_slug_idx" ON "AIModel"("slug");

-- CreateIndex
CREATE INDEX "AIModel_provider_idx" ON "AIModel"("provider");

-- CreateIndex
CREATE INDEX "AIModel_createdAt_idx" ON "AIModel"("createdAt");
