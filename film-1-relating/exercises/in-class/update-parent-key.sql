-- Lecture 1, 25:21. Compare the default action with ON UPDATE CASCADE.
PRAGMA foreign_keys = ON;

CREATE TEMP TABLE sample_books (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL
);

CREATE TEMP TABLE ordinary_references (
    book_id INTEGER NOT NULL REFERENCES sample_books(id)
);

CREATE TEMP TABLE cascading_references (
    book_id INTEGER NOT NULL REFERENCES sample_books(id) ON UPDATE CASCADE
);

INSERT INTO sample_books (id, title) VALUES (1, 'First book'), (2, 'Second book');
INSERT INTO ordinary_references (book_id) VALUES (1);
INSERT INTO cascading_references (book_id) VALUES (2);

-- The first change fails and keeps its existing relationship.
.bail off
UPDATE sample_books SET id = 11 WHERE id = 1;
UPDATE sample_books SET id = 12 WHERE id = 2;

SELECT 'NO ACTION' AS update_action, ref.book_id, book.title
FROM ordinary_references AS ref
JOIN sample_books AS book ON book.id = ref.book_id
UNION ALL
SELECT 'ON UPDATE CASCADE', ref.book_id, book.title
FROM cascading_references AS ref
JOIN sample_books AS book ON book.id = ref.book_id;
