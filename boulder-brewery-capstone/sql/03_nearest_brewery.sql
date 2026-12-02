-- For every Boulder County address: its property value, its nearest Colorado brewery,
-- and the distance to that brewery in meters.
-- Requires PostGIS and the geometry columns created in 02_add_geometry.sql.

SELECT
	address_points.*,
	ST_Distance(brewery_points.geom::geography, address_points.geom_address::geography) AS dist_to_brewery_m,
	brewery_points.name_trim
FROM
	(SELECT DISTINCT ON (address_points.geom_address) *
	 FROM da_brewery.address_points
		INNER JOIN da_brewery.values
			USING (strap)
	) AS address_points

CROSS JOIN LATERAL
	(SELECT brewery_points.id, brewery_points.geom, brewery_points.name_trim, brewery_points.state
	FROM
		(SELECT brewery_names.id, brewery_names.name_trim, brewery_names.state, brewery_points.geom
		FROM da_brewery.brewery_names
		 INNER JOIN da_brewery.brewery_points
			ON brewery_points.brewery_id = brewery_names.id) AS brewery_points
		WHERE brewery_points.state = 'Colorado'
	ORDER BY address_points.geom_address::geography <-> brewery_points.geom::geography
	LIMIT 1) AS brewery_points;
