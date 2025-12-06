-- ============================================================================
-- CORRECTED DATABASE INDEXES FOR PRODUCTION
-- Based on actual schema.sql column names
-- Run these in Supabase SQL Editor
-- ============================================================================

-- NOTE: Most indexes already exist in schema.sql!
-- Only run these if they're missing or you want to add extra optimization

-- Session participants GIN index (for array search performance)
CREATE INDEX IF NOT EXISTS idx_sessions_participants ON sessions USING GIN (participants);

-- Session visible_to_tags GIN index 
CREATE INDEX IF NOT EXISTS idx_sessions_visible_tags ON sessions USING GIN (visible_to_tags);

-- Notifications compound index for better query performance
CREATE INDEX IF NOT EXISTS idx_notifications_recipient_created ON notifications(recipient_id, created_at DESC);

-- Session messages for chat performance
CREATE INDEX IF NOT EXISTS idx_session_messages_created ON session_messages(created_at DESC);

-- Tag members for faster tag lookups
CREATE INDEX IF NOT EXISTS idx_tag_members_user ON tag_members(user_id);
CREATE INDEX IF NOT EXISTS idx_tag_members_tag ON tag_members(tag_id);

-- Vouches for cookie score calculations
CREATE INDEX IF NOT EXISTS idx_vouches_created ON vouches(created_at DESC);

-- Friend requests status index
CREATE INDEX IF NOT EXISTS idx_friend_requests_status ON friend_requests(status) WHERE status = 'pending';

-- Direct messages for conversation views
CREATE INDEX IF NOT EXISTS idx_direct_messages_created ON direct_messages(created_at DESC);

-- Cookie score history for analytics
CREATE INDEX IF NOT EXISTS idx_cookie_history_user ON cookie_score_history(user_id, created_at DESC);

-- ============================================================================
-- VERIFY EXISTING INDEXES
-- Run this to see all indexes:
-- ============================================================================
-- SELECT schemaname, tablename, indexname 
-- FROM pg_indexes 
-- WHERE schemaname = 'public' 
-- ORDER BY tablename, indexname;
