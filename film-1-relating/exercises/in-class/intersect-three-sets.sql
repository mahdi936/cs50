-- Lecture 1, 1:30:18. Find the books in all three sets of book IDs.
SELECT title
FROM books
WHERE id IN (
    SELECT id FROM books WHERE year = 2022
    INTERSECT
    SELECT book.id
    FROM books AS book
    JOIN publishers AS publisher ON publisher.id = book.publisher_id
    WHERE publisher.publisher = 'Fitzcarraldo Editions'
    INTERSECT
    SELECT translation.book_id
    FROM translated AS translation
    JOIN translators AS translator ON translator.id = translation.translator_id
    WHERE translator.name = 'Sophie Hughes'
)
ORDER BY title;
