-- AlterTable
ALTER TABLE "Booking" ADD COLUMN "userId" TEXT;

-- AlterTable
ALTER TABLE "Destination" ADD COLUMN "lastVerifiedAt" DATETIME;

-- AlterTable
ALTER TABLE "LocalService" ADD COLUMN "ownerId" TEXT;

-- CreateTable
CREATE TABLE "ProviderRequest" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "userId" TEXT NOT NULL,
    "fullName" TEXT NOT NULL,
    "phone" TEXT NOT NULL,
    "destinationId" TEXT NOT NULL,
    "serviceType" TEXT NOT NULL,
    "note" TEXT,
    "status" TEXT NOT NULL DEFAULT 'pending',
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "ProviderRequest_destinationId_fkey" FOREIGN KEY ("destinationId") REFERENCES "Destination" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "ProviderRequest_userId_key" ON "ProviderRequest"("userId");

-- CreateIndex
CREATE INDEX "Booking_userId_idx" ON "Booking"("userId");

-- CreateIndex
CREATE INDEX "LocalService_ownerId_idx" ON "LocalService"("ownerId");
