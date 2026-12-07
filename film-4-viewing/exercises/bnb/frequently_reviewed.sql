CREATE VIEW frequently_reviewed AS
SELECT listing.id, listing.property_type, listing.host_name, COUNT(review.id) AS reviews
FROM listings AS listing
LEFT JOIN reviews AS review ON review.listing_id = listing.id
GROUP BY listing.id
ORDER BY reviews DESC, listing.property_type, listing.host_name, listing.id
LIMIT 100;
