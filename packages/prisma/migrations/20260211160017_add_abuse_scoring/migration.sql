-- AlterEnum
-- This migration adds more than one value to an enum.
-- With PostgreSQL versions 11 and earlier, this is not possible
-- in a single migration. This can be worked around by creating
-- multiple migrations, each migration adding only one value to
-- the enum.


ALTER TYPE "public"."WatchlistType" ADD VALUE 'SPAM_KEYWORD';
ALTER TYPE "public"."WatchlistType" ADD VALUE 'SUSPICIOUS_DOMAIN';
ALTER TYPE "public"."WatchlistType" ADD VALUE 'EMAIL_PATTERN';
ALTER TYPE "public"."WatchlistType" ADD VALUE 'REDIRECT_DOMAIN';

-- AlterTable
ALTER TABLE "public"."users" ADD COLUMN     "abuseData" JSONB,
ADD COLUMN     "abuseScore" INTEGER NOT NULL DEFAULT 0;
