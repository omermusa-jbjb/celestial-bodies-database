camper@codespaces-3fd5f3:/workspace/project$ psql --username=freecodecamp --dbnsme=postgres
/usr/lib/postgresql/12/bin/psql: unrecognized option '--dbnsme=postgres'
Try "psql --help" for more information.
camper@codespaces-3fd5f3:/workspace/project$ psql --username=freecodecamp --dbname=postgres
Border style is 2.
Pager usage is off.
psql (12.22 (Ubuntu 12.22-0ubuntu0.20.04.4))
Type "help" for help.

postgres=> CREATE DATABASE universe;
CREATE DATABASE
postgres=> \c universe;
You are now connected to database "universe" as user "freecodecamp".
universe=> CREATE TABLE galaxy (
universe(>   galaxy_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   description TEXT,
universe(>   has_life BOOLEAN NOT NULL,
universe(>   age_in_millions_of_years NUMERIC,
universe(>   distance_from_earth INT NOT NULL
universe(> );
CREATE TABLE
universe=> \d galaxy;
                                                 Table "public.galaxy"
+--------------------------+-----------------------+-----------+----------+-------------------------------------------+
|          Column          |         Type          | Collation | Nullable |                  Default                  |
+--------------------------+-----------------------+-----------+----------+-------------------------------------------+
| galaxy_id                | integer               |           | not null | nextval('galaxy_galaxy_id_seq'::regclass) |
| name                     | character varying(50) |           | not null |                                           |
| description              | text                  |           |          |                                           |
| has_life                 | boolean               |           | not null |                                           |
| age_in_millions_of_years | numeric               |           |          |                                           |
| distance_from_earth      | integer               |           | not null |                                           |
+--------------------------+-----------------------+-----------+----------+-------------------------------------------+
Indexes:
    "galaxy_pkey" PRIMARY KEY, btree (galaxy_id)
    "galaxy_name_key" UNIQUE CONSTRAINT, btree (name)

universe=> CREATE TABLE star (
universe(>   star_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
universe(>   description TEXT,
universe(>   is_spherical BOOLEAN NOT NULL,
universe(>   age_in_millions_of_years NUMERIC
universe(> );
CREATE TABLE
universe=> \d star;
                                                Table "public.star"
+--------------------------+-----------------------+-----------+----------+---------------------------------------+
|          Column          |         Type          | Collation | Nullable |                Default                |
+--------------------------+-----------------------+-----------+----------+---------------------------------------+
| star_id                  | integer               |           | not null | nextval('star_star_id_seq'::regclass) |
| name                     | character varying(50) |           | not null |                                       |
| galaxy_id                | integer               |           | not null |                                       |
| description              | text                  |           |          |                                       |
| is_spherical             | boolean               |           | not null |                                       |
| age_in_millions_of_years | numeric               |           |          |                                       |
+--------------------------+-----------------------+-----------+----------+---------------------------------------+
Indexes:
    "star_pkey" PRIMARY KEY, btree (star_id)
    "star_name_key" UNIQUE CONSTRAINT, btree (name)
Foreign-key constraints:
    "star_galaxy_id_fkey" FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id)

universe=> CREATE TABLE planet (
universe(>   planet_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   star_id INT NOT NULL REFERENCES star(star_id),
universe(>   description TEXT,
universe(>   has_life BOOLEAN NOT NULL,
universe(>   distance_from_earth INT,
universe(>   planet_type VARCHAR(50)
universe(> );
CREATE TABLE
universe=> \d planet;
                                              Table "public.planet"
+---------------------+-----------------------+-----------+----------+-------------------------------------------+
|       Column        |         Type          | Collation | Nullable |                  Default                  |
+---------------------+-----------------------+-----------+----------+-------------------------------------------+
| planet_id           | integer               |           | not null | nextval('planet_planet_id_seq'::regclass) |
| name                | character varying(50) |           | not null |                                           |
| star_id             | integer               |           | not null |                                           |
| description         | text                  |           |          |                                           |
| has_life            | boolean               |           | not null |                                           |
| distance_from_earth | integer               |           |          |                                           |
| planet_type         | character varying(50) |           |          |                                           |
+---------------------+-----------------------+-----------+----------+-------------------------------------------+
Indexes:
    "planet_pkey" PRIMARY KEY, btree (planet_id)
    "planet_name_key" UNIQUE CONSTRAINT, btree (name)
Foreign-key constraints:
    "planet_star_id_fkey" FOREIGN KEY (star_id) REFERENCES star(star_id)

universe=> CREATE TABLE moon (
universe(>   moon_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   planet_id INT NOT NULL REFERENCES planet(planet_id),
universe(>   description TEXT,
universe(>   is_spherical BOOLEAN NOT NULL,
universe(>   distance_from_earth INT
universe(> );
CREATE TABLE
universe=> \d moon;
                                             Table "public.moon"
+---------------------+-----------------------+-----------+----------+---------------------------------------+
|       Column        |         Type          | Collation | Nullable |                Default                |
+---------------------+-----------------------+-----------+----------+---------------------------------------+
| moon_id             | integer               |           | not null | nextval('moon_moon_id_seq'::regclass) |
| name                | character varying(50) |           | not null |                                       |
| planet_id           | integer               |           | not null |                                       |
| description         | text                  |           |          |                                       |
| is_spherical        | boolean               |           | not null |                                       |
| distance_from_earth | integer               |           |          |                                       |
+---------------------+-----------------------+-----------+----------+---------------------------------------+
Indexes:
    "moon_pkey" PRIMARY KEY, btree (moon_id)
    "moon_name_key" UNIQUE CONSTRAINT, btree (name)
Foreign-key constraints:
    "moon_planet_id_fkey" FOREIGN KEY (planet_id) REFERENCES planet(planet_id)

universe=> CREATE TABLE planet_types (
universe(>   planet_type_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   description TEXT,
universe(>   is_common BOOLEAN NOT NULL,
universe(>   average_size INT
universe(> );
CREATE TABLE
universe=> INSERT INTO galaxy (name, description, has_life, age_in_millions_of_years, distance_from_earth)
universe-> VALUES
universe-> ('Milky Way', 'Our home galaxy', TRUE, 13600, 0),
universe-> ('Andromeda', 'Nearest major galaxy', FALSE, 10000, 2537000),
universe-> ('Triangulum', 'Small spiral galaxy', FALSE, 12000, 3000000),
universe-> ('Whirlpool', 'Famous spiral galaxy', FALSE, 14000, 23000000),
universe-> ('Sombrero', 'Bright galaxy with dust lane', FALSE, 13000, 29000000),
universe-> ('Pinwheel', 'Large spiral galaxy', FALSE, 15000, 21000000);
INSERT 0 6
universe=> SELECT * FROM galaxy;
+-----------+------------+------------------------------+----------+--------------------------+---------------------+
| galaxy_id |    name    |         description          | has_life | age_in_millions_of_years | distance_from_earth |
+-----------+------------+------------------------------+----------+--------------------------+---------------------+
|         1 | Milky Way  | Our home galaxy              | t        |                    13600 |                   0 |
|         2 | Andromeda  | Nearest major galaxy         | f        |                    10000 |             2537000 |
|         3 | Triangulum | Small spiral galaxy          | f        |                    12000 |             3000000 |
|         4 | Whirlpool  | Famous spiral galaxy         | f        |                    14000 |            23000000 |
|         5 | Sombrero   | Bright galaxy with dust lane | f        |                    13000 |            29000000 |
|         6 | Pinwheel   | Large spiral galaxy          | f        |                    15000 |            21000000 |
+-----------+------------+------------------------------+----------+--------------------------+---------------------+
(6 rows)

universe=> INSERT INTO star (name, galaxy_id, description, is_spherical, age_in_millions_of_years)
universe-> VALUES
universe-> ('Sun', 1, 'The star of our solar system', TRUE, 4600),
universe-> ('Alpha Andromedae', 2, 'Bright star in Andromeda', TRUE, 5000),
universe-> ('Beta Trianguli', 3, 'Star in Triangulum galaxy', TRUE, 6000),
universe-> ('M51-ULS', 4, 'Star in Whirlpool galaxy', FALSE, 7000),
universe-> ('Sombrero Star A', 5, 'Star in Sombrero galaxy', TRUE, 8000),
universe-> ('Pinwheel Star X', 6, 'Star in Pinwheel galaxy', TRUE, 9000);
INSERT 0 6
universe=> SELECT * FROM star;
+---------+------------------+-----------+------------------------------+--------------+--------------------------+
| star_id |       name       | galaxy_id |         description          | is_spherical | age_in_millions_of_years |
+---------+------------------+-----------+------------------------------+--------------+--------------------------+
|       1 | Sun              |         1 | The star of our solar system | t            |                     4600 |
|       2 | Alpha Andromedae |         2 | Bright star in Andromeda     | t            |                     5000 |
|       3 | Beta Trianguli   |         3 | Star in Triangulum galaxy    | t            |                     6000 |
|       4 | M51-ULS          |         4 | Star in Whirlpool galaxy     | f            |                     7000 |
|       5 | Sombrero Star A  |         5 | Star in Sombrero galaxy      | t            |                     8000 |
|       6 | Pinwheel Star X  |         6 | Star in Pinwheel galaxy      | t            |                     9000 |
+---------+------------------+-----------+------------------------------+--------------+--------------------------+
(6 rows)

universe=> INSERT INTO planet (name, star_id, description, has_life, distance_from_earth, planet_type)
universe-> VALUES
universe-> ('Earth', 1, 'Our home planet', TRUE, 0, 'Terrestrial'),
universe-> ('Mars', 1, 'Red planet', FALSE, 225, 'Terrestrial'),
universe-> ('Jupiter', 1, 'Gas giant', FALSE, 778, 'Gas Giant'),
universe-> ('Kepler-22b', 2, 'Exoplanet in Andromeda', FALSE, 600000, 'Super-Earth'),
universe-> ('Andro-Prime', 2, 'Rocky exoplanet', FALSE, 700000, 'Rocky'),
universe-> ('Triangulum-1', 3, 'Planet in Triangulum galaxy', FALSE, 3000000, 'Ice'),
universe-> ('Triangulum-2', 3, 'Gas planet', FALSE, 3100000, 'Gas Giant'),
universe-> ('Whirl-1', 4, 'Planet in Whirlpool galaxy', FALSE, 23000000, 'Rocky'),
universe-> ('Whirl-2', 4, 'Habitable zone planet', TRUE, 23050000, 'Terrestrial'),
universe-> ('Sombrero-1', 5, 'Planet in Sombrero galaxy', FALSE, 29000000, 'Gas Giant'),
universe-> ('Pinwheel-1', 6, 'Planet in Pinwheel galaxy', FALSE, 21000000, 'Rocky'),
universe-> ('Pinwheel-2', 6, 'Ice planet', FALSE, 21500000, 'Ice');
INSERT 0 12
universe=> SELECT * FROM planet;
+-----------+--------------+---------+-----------------------------+----------+---------------------+-------------+
| planet_id |     name     | star_id |         description         | has_life | distance_from_earth | planet_type |
+-----------+--------------+---------+-----------------------------+----------+---------------------+-------------+
|         1 | Earth        |       1 | Our home planet             | t        |                   0 | Terrestrial |
|         2 | Mars         |       1 | Red planet                  | f        |                 225 | Terrestrial |
|         3 | Jupiter      |       1 | Gas giant                   | f        |                 778 | Gas Giant   |
|         4 | Kepler-22b   |       2 | Exoplanet in Andromeda      | f        |              600000 | Super-Earth |
|         5 | Andro-Prime  |       2 | Rocky exoplanet             | f        |              700000 | Rocky       |
|         6 | Triangulum-1 |       3 | Planet in Triangulum galaxy | f        |             3000000 | Ice         |
|         7 | Triangulum-2 |       3 | Gas planet                  | f        |             3100000 | Gas Giant   |
|         8 | Whirl-1      |       4 | Planet in Whirlpool galaxy  | f        |            23000000 | Rocky       |
|         9 | Whirl-2      |       4 | Habitable zone planet       | t        |            23050000 | Terrestrial |
|        10 | Sombrero-1   |       5 | Planet in Sombrero galaxy   | f        |            29000000 | Gas Giant   |
|        11 | Pinwheel-1   |       6 | Planet in Pinwheel galaxy   | f        |            21000000 | Rocky       |
|        12 | Pinwheel-2   |       6 | Ice planet                  | f        |            21500000 | Ice         |
+-----------+--------------+---------+-----------------------------+----------+---------------------+-------------+
(12 rows)

universe=> INSERT INTO moon (name, planet_id, description, is_spherical, distance_from_earth)
universe-> VALUES
universe-> ('Moon', 1, 'Earth moon', TRUE, 0),
universe-> ('Phobos', 2, 'Mars moon', TRUE, 225),
universe-> ('Deimos', 2, 'Mars moon', TRUE, 225),
universe-> ('Europa', 3, 'Jupiter moon', TRUE, 778),
universe-> ('Ganymede', 3, 'Largest moon', TRUE, 778),
universe-> ('Callisto', 3, 'Jupiter moon', TRUE, 778),
universe-> ('Kepler-M1', 4, 'Exomoon', FALSE, 600000),
universe-> ('Kepler-M2', 4, 'Exomoon', FALSE, 600000),
universe-> ('Andro-M1', 5, 'Moon in Andromeda', FALSE, 700000),
universe-> ('Andro-M2', 5, 'Moon in Andromeda', FALSE, 700000),
universe-> ('Tri-M1', 6, 'Moon in Triangulum', FALSE, 3000000),
universe-> ('Tri-M2', 6, 'Moon in Triangulum', FALSE, 3000000),
universe-> ('Tri-M3', 7, 'Gas giant moon', FALSE, 3100000),
universe-> ('Whirl-M1', 8, 'Moon in Whirlpool', FALSE, 23000000),
universe-> ('Whirl-M2', 8, 'Moon in Whirlpool', FALSE, 23000000),
universe-> ('Whirl-M3', 9, 'Habitable moon', TRUE, 23050000),
universe-> ('Som-M1', 10, 'Moon in Sombrero', FALSE, 29000000),
universe-> ('Pin-M1', 11, 'Moon in Pinwheel', FALSE, 21000000),
universe-> ('Pin-M2', 11, 'Moon in Pinwheel', FALSE, 21000000),
universe-> ('Pin-M3', 12, 'Ice moon', FALSE, 21500000);
INSERT 0 20
universe=> SELECT COUNT(*) FROM moon;
+-------+
| count |
+-------+
|    20 |
+-------+
(1 row)

universe=> INSERT INTO planet_types (name, description, is_common, average_size)
universe-> VALUES
universe-> ('Terrestrial', 'Rocky planets like Earth', TRUE, 1),
universe-> ('Gas Giant', 'Large planets made of gas', TRUE, 10),
universe-> ('Ice', 'Cold planets with icy surfaces', FALSE, 3);
INSERT 0 3
universe=> DROP TABLE planet_types;
DROP TABLE
universe=> CREATE TABLE planet_types (
universe(>   planet_types_id SERIAL PRIMARY KEY,
universe(>   name VARCHAR(50) UNIQUE NOT NULL,
universe(>   description TEXT,
universe(>   is_common BOOLEAN NOT NULL,
universe(>   average_size INT
universe(> );
CREATE TABLE
universe=> INSERT INTO planet_types (name, description, is_common, average_size)
universe-> VALUES
universe-> ('Terrestrial', 'Rocky planets like Earth', TRUE, 1),
universe-> ('Gas Giant', 'Large planets made of gas', TRUE, 10),
universe-> ('Ice', 'Cold planets with icy surfaces', FALSE, 3);
INSERT 0 3
universe=> \d planet_types;
                                               Table "public.planet_types"
+-----------------+-----------------------+-----------+----------+-------------------------------------------------------+
|     Column      |         Type          | Collation | Nullable |                        Default                        |
+-----------------+-----------------------+-----------+----------+-------------------------------------------------------+
| planet_types_id | integer               |           | not null | nextval('planet_types_planet_types_id_seq'::regclass) |
| name            | character varying(50) |           | not null |                                                       |
| description     | text                  |           |          |                                                       |
| is_common       | boolean               |           | not null |                                                       |
| average_size    | integer               |           |          |                                                       |
+-----------------+-----------------------+-----------+----------+-------------------------------------------------------+
Indexes:
    "planet_types_pkey" PRIMARY KEY, btree (planet_types_id)
    "planet_types_name_key" UNIQUE CONSTRAINT, btree (name)

universe=> SELECT * FROM planet_types;
+-----------------+-------------+--------------------------------+-----------+--------------+
| planet_types_id |    name     |          description           | is_common | average_size |
+-----------------+-------------+--------------------------------+-----------+--------------+
|               1 | Terrestrial | Rocky planets like Earth       | t         |            1 |
|               2 | Gas Giant   | Large planets made of gas      | t         |           10 |
|               3 | Ice         | Cold planets with icy surfaces | f         |            3 |
+-----------------+-------------+--------------------------------+-----------+--------------+
(3 rows)

universe=> \q
camper@codespaces-3fd5f3:/workspace/project$ pg_dump -cC --inserts -U freecodecamp universe > universe.sql
camper@codespaces-3fd5f3:/workspace/project$ ^C
camper@codespaces-3fd5f3:/workspace/project$ 
