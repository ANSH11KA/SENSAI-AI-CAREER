/*
  Warnings:

  - You are about to drop the column `nextUpdated` on the `IndustryInsight` table. All the data in the column will be lost.
  - You are about to drop the `coverLetter` table. If the table is not empty, all the data it contains will be lost.
  - Added the required column `nextUpdate` to the `IndustryInsight` table without a default value. This is not possible if the table is not empty.
  - Changed the type of `demandLevel` on the `IndustryInsight` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.
  - Changed the type of `marketOutlook` on the `IndustryInsight` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- DropForeignKey
ALTER TABLE "public"."coverLetter" DROP CONSTRAINT "coverLetter_userId_fkey";

-- AlterTable
ALTER TABLE "public"."IndustryInsight" DROP COLUMN "nextUpdated",
ADD COLUMN     "nextUpdate" TIMESTAMP(3) NOT NULL,
DROP COLUMN "demandLevel",
ADD COLUMN     "demandLevel" TEXT NOT NULL,
DROP COLUMN "marketOutlook",
ADD COLUMN     "marketOutlook" TEXT NOT NULL;

-- AlterTable
ALTER TABLE "public"."Resume" ADD COLUMN     "atsScore" DOUBLE PRECISION,
ADD COLUMN     "feedback" TEXT;

-- DropTable
DROP TABLE "public"."coverLetter";

-- DropEnum
DROP TYPE "public"."DemandLevel";

-- DropEnum
DROP TYPE "public"."MarketOutlook";

-- CreateTable
CREATE TABLE "public"."CoverLetter" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "content" TEXT NOT NULL,
    "jobDescription" TEXT,
    "companyName" TEXT NOT NULL,
    "jobTitle" TEXT NOT NULL,
    "status" TEXT NOT NULL DEFAULT 'draft',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "CoverLetter_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "CoverLetter_userId_idx" ON "public"."CoverLetter"("userId");

-- AddForeignKey
ALTER TABLE "public"."CoverLetter" ADD CONSTRAINT "CoverLetter_userId_fkey" FOREIGN KEY ("userId") REFERENCES "public"."User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
