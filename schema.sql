BEGIN;

-- create users
CREATE TABLE users (
    email TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    age INTEGER NOT NULL CONSTRAINT non_negative_age CHECK (age >= 0)
);

-- create subjects
CREATE TABLE subjects (
    title TEXT PRIMARY KEY
);

-- create marks
CREATE TABLE marks (
    user_email TEXT REFERENCES users (email) NOT NULL,
    subject_title TEXT REFERENCES subjects (title) NOT NULL
);

COMMIT;
