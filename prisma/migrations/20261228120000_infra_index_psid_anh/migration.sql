-- Infra 28/12/2026: da tao tay tren prod bang CREATE INDEX CONCURRENTLY; IF NOT EXISTS de deploy khong lam gi.
-- Tim hoi thoai theo psid (webhook) dang quet ca bang Conversation.
CREATE INDEX IF NOT EXISTS "Conversation_psid_idx" ON "Conversation"("psid");
-- Index mot phan cho tin co anh (msg-images): Prisma chua ho tro partial index trong schema,
-- nen chi khai bao o day. Neu prisma migrate dev doi DROP index nay thi bo dong DROP do di.
CREATE INDEX IF NOT EXISTS "Message_conversationId_co_anh_idx" ON "Message"("conversationId") WHERE "images" IS NOT NULL;
