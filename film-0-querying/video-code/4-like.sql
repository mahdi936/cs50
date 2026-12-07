-- Find all books with "love" in the title
SELECT "title" FROM "longlist" WHERE "title" LIKE '%love%';

-- Find all books that begin with "The" (includes "There", etc.)
SELECT "title" FROM "longlist" WHERE "title" LIKE 'The%';

-- Find all books that begin with "The"
SELECT "title" FROM "longlist" WHERE "title" LIKE 'The %';

-- A pattern can use more than one percent wildcard.
SELECT "title" FROM "longlist" WHERE "title" LIKE 'The%love%';

-- Find a book whose title unsure how to spell
SELECT "title" FROM "longlist" WHERE "title" LIKE 'P_re';

-- At 43:37, each underscore matches exactly one character. This finds Tyll.
SELECT "title" FROM "longlist" WHERE "title" LIKE 'T___';

-- At 44:08, the longer pattern has no matches in the lecture dataset.
SELECT "title" FROM "longlist" WHERE "title" LIKE 'Ty____';

-- At 52:02, compare ASCII case handling with LIKE and equality.
SELECT "title" FROM "longlist" WHERE "title" LIKE 'pyre';

SELECT "title" FROM "longlist" WHERE "title" = 'pyre';
