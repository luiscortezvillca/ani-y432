-- CreateTable
CREATE TABLE "hello_posts" (
    "id" SERIAL NOT NULL,
    "value" TEXT NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "hello_posts_pkey" PRIMARY KEY ("id")
);
