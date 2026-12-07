PRAGMA foreign_keys = ON;

-- A member can have several loans and an email identifies one member.
CREATE TABLE members (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT NOT NULL COLLATE NOCASE UNIQUE
);

-- A catalog record is shared by all physical copies of one edition.
CREATE TABLE books (
    id INTEGER PRIMARY KEY,
    isbn TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL
);

-- Barcodes identify individual items at checkout and return.
CREATE TABLE copies (
    id INTEGER PRIMARY KEY,
    book_id INTEGER NOT NULL REFERENCES books(id),
    barcode TEXT NOT NULL UNIQUE
);

-- Closed loans stay in the history. An open loan has a NULL return date.
CREATE TABLE loans (
    id INTEGER PRIMARY KEY,
    member_id INTEGER NOT NULL REFERENCES members(id),
    copy_id INTEGER NOT NULL REFERENCES copies(id),
    borrowed_on TEXT NOT NULL,
    due_on TEXT NOT NULL,
    returned_on TEXT,
    CHECK (borrowed_on IS date(borrowed_on, '+0 days')),
    CHECK (due_on IS date(due_on, '+0 days')),
    CHECK (returned_on IS NULL OR returned_on IS date(returned_on, '+0 days')),
    CHECK (due_on >= borrowed_on),
    CHECK (returned_on IS NULL OR returned_on >= borrowed_on)
);

-- Enforce one active loan per copy while keeping closed loans for that copy.
CREATE UNIQUE INDEX one_open_loan_per_copy ON loans (copy_id)
WHERE returned_on IS NULL;

CREATE INDEX copies_by_book ON copies (book_id);
CREATE INDEX member_loan_history ON loans (member_id, borrowed_on DESC);
CREATE INDEX open_loan_due_dates ON loans (due_on) WHERE returned_on IS NULL;

-- Keep books with no physical copies in the catalog report.
CREATE VIEW availability AS
SELECT book.id AS book_id, book.title, COUNT(copy.id) AS total_copies,
       COUNT(copy.id) - COUNT(loan.id) AS available_copies
FROM books AS book
LEFT JOIN copies AS copy ON copy.book_id = book.id
LEFT JOIN loans AS loan ON loan.copy_id = copy.id AND loan.returned_on IS NULL
GROUP BY book.id, book.title;

CREATE VIEW open_loans AS
SELECT loan.id, loan.member_id, copy.barcode, book.title, loan.borrowed_on, loan.due_on
FROM loans AS loan
JOIN copies AS copy ON copy.id = loan.copy_id
JOIN books AS book ON book.id = copy.book_id
WHERE loan.returned_on IS NULL;
