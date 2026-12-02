-- Explicit marker for synthetic showcase accounts. Existing accounts remain real by default.
ALTER TABLE users ADD COLUMN is_demo boolean NOT NULL DEFAULT false, ADD COLUMN demo_avatar_url text;
CREATE INDEX users_demo_status_idx ON users(is_demo, status);
