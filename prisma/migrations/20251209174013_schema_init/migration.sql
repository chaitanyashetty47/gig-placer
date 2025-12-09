-- CreateEnum
CREATE TYPE "public"."user_role" AS ENUM ('freelancer', 'organizer', 'admin');

-- CreateEnum
CREATE TYPE "public"."organizer_status" AS ENUM ('pending', 'approved', 'rejected');

-- CreateEnum
CREATE TYPE "public"."gig_status" AS ENUM ('open', 'closed');

-- CreateEnum
CREATE TYPE "public"."application_status" AS ENUM ('applied', 'accepted', 'rejected');

-- CreateTable
CREATE TABLE "public"."user" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "phone" TEXT,
    "role" "public"."user_role" NOT NULL,
    "organizer_verification_status" "public"."organizer_status" NOT NULL DEFAULT 'pending',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "user_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."gig" (
    "id" TEXT NOT NULL,
    "organizer_id" TEXT NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "payment_info" TEXT,
    "date_time" TIMESTAMP(3) NOT NULL,
    "latitude" DOUBLE PRECISION NOT NULL,
    "longitude" DOUBLE PRECISION NOT NULL,
    "status" "public"."gig_status" NOT NULL DEFAULT 'open',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "gig_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."application" (
    "id" TEXT NOT NULL,
    "gig_id" TEXT NOT NULL,
    "freelancer_id" TEXT NOT NULL,
    "status" "public"."application_status" NOT NULL DEFAULT 'applied',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "application_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."organizer_review_log" (
    "id" TEXT NOT NULL,
    "organizer_id" TEXT NOT NULL,
    "reviewed_by" TEXT,
    "status" TEXT NOT NULL,
    "reason" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "organizer_review_log_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "user_email_key" ON "public"."user"("email");

-- CreateIndex
CREATE UNIQUE INDEX "application_gig_id_freelancer_id_key" ON "public"."application"("gig_id", "freelancer_id");

-- AddForeignKey
ALTER TABLE "public"."gig" ADD CONSTRAINT "gig_organizer_id_fkey" FOREIGN KEY ("organizer_id") REFERENCES "public"."user"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."application" ADD CONSTRAINT "application_gig_id_fkey" FOREIGN KEY ("gig_id") REFERENCES "public"."gig"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."application" ADD CONSTRAINT "application_freelancer_id_fkey" FOREIGN KEY ("freelancer_id") REFERENCES "public"."user"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."organizer_review_log" ADD CONSTRAINT "organizer_review_log_organizer_id_fkey" FOREIGN KEY ("organizer_id") REFERENCES "public"."user"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."organizer_review_log" ADD CONSTRAINT "organizer_review_log_reviewed_by_fkey" FOREIGN KEY ("reviewed_by") REFERENCES "public"."user"("id") ON DELETE SET NULL ON UPDATE CASCADE;
