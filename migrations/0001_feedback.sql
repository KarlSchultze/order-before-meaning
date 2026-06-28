CREATE TABLE IF NOT EXISTS feedback (
  id TEXT PRIMARY KEY,
  created_at TEXT NOT NULL,
  reader_name TEXT,
  reader_email TEXT,
  book_read TEXT NOT NULL,
  amount_read TEXT,
  clarity TEXT,
  pace TEXT,
  confusion TEXT,
  clear_keepers TEXT,
  needs_more TEXT,
  sequence_notes TEXT,
  tone_notes TEXT,
  other_notes TEXT,
  quote_permission INTEGER NOT NULL DEFAULT 0,
  markdown_backup TEXT,
  user_agent TEXT
);

CREATE INDEX IF NOT EXISTS idx_feedback_created_at ON feedback (created_at);
CREATE INDEX IF NOT EXISTS idx_feedback_book_read ON feedback (book_read);
