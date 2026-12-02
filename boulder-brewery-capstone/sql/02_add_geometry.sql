-- Adds PostGIS point geometry to the brewery and address tables from their
-- latitude/longitude columns (WGS 84, SRID 4326). Requires the PostGIS extension.

ALTER TABLE da_brewery.brewery_points ADD COLUMN geom geometry(Point, 4326);
UPDATE da_brewery.brewery_points SET geom = ST_SetSRID(ST_MakePoint(longitude, latitude), 4326);

ALTER TABLE da_brewery.address_points ADD COLUMN geom_address geometry(Point, 4326);
UPDATE da_brewery.address_points SET geom_address = ST_SetSRID(ST_MakePoint(longitude, latitude), 4326);
