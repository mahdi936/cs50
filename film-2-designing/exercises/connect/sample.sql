PRAGMA foreign_keys = ON;
BEGIN;
INSERT INTO users (id, first_name, last_name, username, password_hash)
VALUES (1, 'Claudine', 'Gay', 'claudine', 'example-only'),
       (2, 'Reid', 'Hoffman', 'reid', 'example-only');

INSERT INTO schools (id, name, type, location, founded_year)
VALUES (1, 'Harvard University', 'University', 'Cambridge, Massachusetts', 1636);

INSERT INTO companies (id, name, industry, location)
VALUES (1, 'LinkedIn', 'Technology', 'Sunnyvale, California');

INSERT INTO connections (user_id, peer_id)
VALUES (1, 2);

INSERT INTO education (user_id, school_id, start_date, end_date, degree)
VALUES (1, 1, '1993-01-01', '1998-12-31', 'PhD');

INSERT INTO employment (user_id, company_id, start_date, end_date, title)
VALUES (2, 1, '2003-01-01', '2007-02-01', 'CEO and Chairman');
COMMIT;
