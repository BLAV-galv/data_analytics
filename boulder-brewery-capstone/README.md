# Boulder County Home Values vs. Distance to the Nearest Brewery

Capstone project from the Galvanize Data Analytics program (2019).

## The question

Are Boulder County homes worth more, or less, the closer they are to a brewery?

## What I found

There was no consistent relationship. Building values barely changed with distance to the nearest brewery, and the pattern differed by city: values rose with distance in Longmont and fell in Lafayette.

The bigger story is where the breweries were. All eight area breweries on the 2019 list sat in Boulder, Longmont or Lyons, most on downtown or business-district streets. Lafayette, Louisville and Superior had none, so all 18,031 of their addresses mapped to one brewery. Three breweries were the nearest one for 71% of addresses, which limits what the data can show.

## How it works

1. `sql/01_load_data.sql` loads four county and brewery datasets into PostgreSQL.
2. `sql/02_add_geometry.sql` turns each latitude/longitude pair into a PostGIS point.
3. `sql/03_nearest_brewery.sql` matches 68,976 addresses to their building values, finds each address's nearest Colorado brewery, and measures the distance.

SQL techniques used:
- `INNER JOIN ... USING` and `DISTINCT ON`
- `ST_MakePoint` and `ST_SetSRID` to build point geometry
- `CROSS JOIN LATERAL` with the `<->` operator for a nearest-neighbor lookup
- `ST_Distance` on `geography`, so distances are true meters along the Earth's surface rather than map degrees

Results: `output/nearest_brewery_results.xlsx` (all addresses; works as a lookup for any address's nearest brewery and distance). For a quick look in the browser, see `output/nearest_brewery_sample.csv` (10 addresses per city).

## Dashboard

[Boulder County Property Values and Brewery Distance (Tableau Public)](https://public.tableau.com/app/profile/bl7640/viz/GalvanizeBoCoProject/Story1). It includes a ZIP-code map that you can filter by city and by brewery.

Tools: PostgreSQL/PostGIS, pgAdmin, Tableau Public, Excel
