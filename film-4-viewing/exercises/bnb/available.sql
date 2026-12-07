CREATE VIEW available AS
SELECT DISTINCT listing.id, listing.property_type, listing.host_name, availability.date
FROM listings AS listing
JOIN availabilities AS availability ON availability.listing_id = listing.id
WHERE availability.available IN (1, 'TRUE');
