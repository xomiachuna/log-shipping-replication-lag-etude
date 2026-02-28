BEGIN;

INSERT INTO users (email, name, age) VALUES
('andrew@test.com', 'andrew', 36),
('lorem@test.com', 'lorem', 34),
('ipsum@test.com', 'ipsum', 31),
('dolor@test.com', 'dolor', 39),
('sit@test.com', 'sit', 30);

INSERT INTO subjects (title) VALUES
('geometry'),
('algebra'),
('cs'),
('english'),
('spanish'),
('french');

INSERT INTO marks (user_email, subject_title) VALUES
('andrew@test.com', 'geometry'),
('andrew@test.com', 'algebra'),
('andrew@test.com', 'cs'),
('andrew@test.com', 'spanish'),
('andrew@test.com', 'english'),

('lorem@test.com', 'geometry'),
('lorem@test.com', 'algebra'),
('lorem@test.com', 'cs'),
('lorem@test.com', 'spanish'),
('lorem@test.com', 'english'),

('sit@test.com', 'geometry'),
('sit@test.com', 'algebra'),
('sit@test.com', 'cs'),
('sit@test.com', 'spanish'),
('sit@test.com', 'english');

COMMIT;
