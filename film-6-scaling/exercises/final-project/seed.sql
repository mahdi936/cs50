PRAGMA foreign_keys = ON;
BEGIN;
INSERT INTO members (id, name, email)
VALUES (1, 'Mina', 'mina@example.test'), (2, 'Omid', 'omid@example.test');

INSERT INTO books (id, isbn, title)
VALUES (1, '9780141439518', 'Pride and Prejudice'),
       (2, '9780140449136', 'The Odyssey');

INSERT INTO copies (id, book_id, barcode)
VALUES (1, 1, 'B001'), (2, 1, 'B002'), (3, 2, 'B003');

INSERT INTO loans (member_id, copy_id, borrowed_on, due_on)
VALUES (1, 1, '2026-10-01', '2026-10-15');
COMMIT;
