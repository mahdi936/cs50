-- Which Season 1 episodes have a recorded topic?
SELECT title, topic
FROM episodes
WHERE season = 1 AND topic IS NOT NULL
ORDER BY episode_in_season;
