CREATE VIEW june_vacancies AS
SELECT listing.id, listing.property_type, listing.host_name,
       COUNT(DISTINCT availability.date) AS days_vacant
FROM listings AS listing
LEFT JOIN availabilities AS availability
  ON availability.listing_id = listing.id
 AND availability.available IN (1, 'TRUE')
 AND availability.date >= '2023-06-01'
 AND availability.date < '2023-07-01'
GROUP BY listing.id;
