-- Insert valid users
INSERT INTO users (id, email, password, role, created_at) VALUES
(1, 'alice@example.com', 'password123', 'customer', '2026-01-01'),
(2, 'bob@example.com', 'securepass', 'admin', '2026-01-02');

-- Insert questionable but allowed data (QA edge cases)
INSERT INTO users (id, email, password, role, created_at) VALUES
(3, 'charlie@example.com', 'short', NULL, NULL);

-- Insert data that should NOT be allowed (but currently is)
INSERT INTO users (id, email, password, role, created_at) VALUES
(4, 'duplicate@example.com', 'pass1', 'customer', '2026-01-03'),
(5, 'duplicate@example.com', 'pass2', 'customer', '2026-01-04');
