-- Users table 

CREATE TABLE Users (
    id INTEGER PRIMARY KEY,
    email TEXT NOT NULL, 
    password TEXT NOT NULL,
    role TEXT,
    created_at TEXT
);

-- Very simple Users table
-- Basic contraints added too  