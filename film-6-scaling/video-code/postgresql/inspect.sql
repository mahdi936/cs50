\l
\dt
\d cards
\d stations
\d swipes

SELECT typname
FROM pg_type
WHERE typname = 'swipe_type';

SELECT unnest(enum_range(NULL::swipe_type)) AS allowed_swipe_type;
