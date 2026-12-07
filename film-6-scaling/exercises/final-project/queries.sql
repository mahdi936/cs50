PRAGMA foreign_keys = ON;

-- Check how many copies can be lent for each catalog entry.
SELECT title, total_copies, available_copies
FROM availability
ORDER BY title;

-- Find open loans with a due date before the report date.
SELECT member.name, loan.title, loan.due_on
FROM open_loans AS loan
JOIN members AS member ON member.id = loan.member_id
WHERE loan.due_on < '2026-10-20'
ORDER BY loan.due_on, loan.id;

BEGIN IMMEDIATE;
-- Record a return.
UPDATE loans
SET returned_on = '2026-10-20'
WHERE copy_id = (SELECT id FROM copies WHERE barcode = 'B001')
  AND returned_on IS NULL;

-- Lend the returned copy to another member.
INSERT INTO loans (member_id, copy_id, borrowed_on, due_on)
SELECT member.id, copy.id, '2026-10-20', '2026-11-03'
FROM members AS member
CROSS JOIN copies AS copy
WHERE member.email = 'omid@example.test' AND copy.barcode = 'B001';
COMMIT;

-- Review one member's loan history after the return.
SELECT book.title, loan.borrowed_on, loan.due_on, loan.returned_on
FROM loans AS loan
JOIN copies AS copy ON copy.id = loan.copy_id
JOIN books AS book ON book.id = copy.book_id
WHERE loan.member_id = (SELECT id FROM members WHERE email = 'mina@example.test')
ORDER BY loan.borrowed_on DESC;
