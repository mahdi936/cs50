-- Lecture 1, 33:06. Search the course database for an absent publisher.
.nullvalue NULL
SELECT (
    SELECT id
    FROM publishers
    WHERE publisher = 'Publisher absent from the sample'
) AS scalar_result;

-- Comparing publisher_id to the resulting NULL leaves no matching titles.
SELECT title
FROM books
WHERE publisher_id = (
    SELECT id
    FROM publishers
    WHERE publisher = 'Publisher absent from the sample'
);
