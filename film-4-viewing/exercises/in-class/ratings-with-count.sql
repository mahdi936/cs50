-- Lecture 4, 22:25. Display the number of ratings alongside their average.
SELECT book.title, ROUND(AVG(rating.rating), 2) AS average_rating,
       COUNT(*) AS rating_count
FROM books AS book
JOIN ratings AS rating ON rating.book_id = book.id
GROUP BY book.id, book.title
ORDER BY rating_count DESC, book.id;
