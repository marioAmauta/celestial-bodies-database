-- Celestial Bodies Database

CREATE DATABASE universe;

-- TABLES

CREATE TABLE galaxy (
    galaxy_id                SERIAL PRIMARY KEY,
    name                     VARCHAR(50) NOT NULL UNIQUE,
    galaxy_type              VARCHAR(30) NOT NULL,
    age_in_millions_of_years INT,
    distance_from_earth      NUMERIC(14,1),          -- light years
    description              TEXT,
    has_life                 BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE star (
    star_id                  SERIAL PRIMARY KEY,
    name                     VARCHAR(50) NOT NULL UNIQUE,
    galaxy_id                INT NOT NULL REFERENCES galaxy(galaxy_id),
    age_in_millions_of_years INT,
    mass_in_solar_masses     NUMERIC(8,3),
    is_spherical             BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE planet_type (
    planet_type_id SERIAL PRIMARY KEY,
    name           VARCHAR(30) NOT NULL UNIQUE,
    description    TEXT NOT NULL
);

CREATE TABLE planet (
    planet_id            SERIAL PRIMARY KEY,
    name                 VARCHAR(50) NOT NULL UNIQUE,
    star_id              INT NOT NULL REFERENCES star(star_id),
    planet_type_id       INT REFERENCES planet_type(planet_type_id),
    orbital_period_days  INT NOT NULL,
    distance_from_star   NUMERIC(8,2),               -- AU
    has_life             BOOLEAN NOT NULL,
    is_spherical         BOOLEAN NOT NULL
);

CREATE TABLE moon (
    moon_id      SERIAL PRIMARY KEY,
    name         VARCHAR(50) NOT NULL UNIQUE,
    planet_id    INT NOT NULL REFERENCES planet(planet_id),
    diameter_km  INT NOT NULL,
    is_spherical BOOLEAN NOT NULL,
    description  TEXT
);

-- DATA

INSERT INTO galaxy (name, galaxy_type, age_in_millions_of_years, distance_from_earth, description, has_life) VALUES
('Milky Way',             'Spiral',     13600,        0, 'Our home galaxy.',                         TRUE),
('Andromeda',             'Spiral',     10000,  2537000, 'Nearest large galaxy to the Milky Way.',   FALSE),
('Triangulum',            'Spiral',     10000,  2730000, 'Third-largest member of the Local Group.', FALSE),
('Whirlpool',             'Spiral',       400, 23000000, 'Interacting grand-design spiral galaxy.',  FALSE),
('Sombrero',              'Lenticular', 13250, 31100000, 'Known for its bright bulge and dust lane.', FALSE),
('Large Magellanic Cloud','Irregular',  13000,   163000, 'Satellite galaxy of the Milky Way.',       FALSE);

INSERT INTO star (name, galaxy_id, age_in_millions_of_years, mass_in_solar_masses, is_spherical) VALUES
('Sun',              1, 4600,  1.000, TRUE),
('Sirius',           1,  242,  2.063, TRUE),
('Betelgeuse',       1,   10, 16.500, TRUE),
('Proxima Centauri', 1, 4850,  0.122, TRUE),
('Rigel',            1,    8, 21.000, TRUE),
('AE Andromedae',    2, NULL,   NULL, TRUE);

INSERT INTO planet_type (name, description) VALUES
('Terrestrial',  'Rocky planet with a solid surface.'),
('Gas Giant',    'Large planet made mostly of hydrogen and helium.'),
('Ice Giant',    'Giant planet rich in water, ammonia and methane ices.'),
('Dwarf Planet', 'Planetary-mass body that has not cleared its orbit.');

INSERT INTO planet (name, star_id, planet_type_id, orbital_period_days, distance_from_star, has_life, is_spherical) VALUES
('Mercury',    1, 1,    88,  0.39, FALSE, TRUE),
('Venus',      1, 1,   225,  0.72, FALSE, TRUE),
('Earth',      1, 1,   365,  1.00, TRUE,  TRUE),
('Mars',       1, 1,   687,  1.52, FALSE, TRUE),
('Jupiter',    1, 2,  4333,  5.20, FALSE, TRUE),
('Saturn',     1, 2, 10759,  9.58, FALSE, TRUE),
('Uranus',     1, 3, 30687, 19.19, FALSE, TRUE),
('Neptune',    1, 3, 60190, 30.07, FALSE, TRUE),
('Pluto',      1, 4, 90560, 39.48, FALSE, TRUE),
('Proxima b',  4, 1,    11,  0.05, FALSE, TRUE),
('Proxima c',  4, 3,  1928,  1.49, FALSE, TRUE),
('Proxima d',  4, 1,     5,  0.03, FALSE, TRUE);

INSERT INTO moon (name, planet_id, diameter_km, is_spherical, description) VALUES
('Moon',      3, 3474, TRUE,  'Earth''s only natural satellite.'),
('Phobos',    4,   22, FALSE, 'Larger moon of Mars.'),
('Deimos',    4,   12, FALSE, 'Smaller moon of Mars.'),
('Io',        5, 3643, TRUE,  'Most volcanically active body in the Solar System.'),
('Europa',    5, 3122, TRUE,  'Ice-covered moon with a subsurface ocean.'),
('Ganymede',  5, 5268, TRUE,  'Largest moon in the Solar System.'),
('Callisto',  5, 4821, TRUE,  'Heavily cratered Galilean moon.'),
('Amalthea',  5,  167, FALSE, 'Small, reddish inner moon of Jupiter.'),
('Titan',     6, 5150, TRUE,  'Moon with a thick nitrogen atmosphere.'),
('Enceladus', 6,  504, TRUE,  'Icy moon with water geysers.'),
('Mimas',     6,  396, TRUE,  'Known for its giant Herschel crater.'),
('Rhea',      6, 1527, TRUE,  'Second-largest moon of Saturn.'),
('Iapetus',   6, 1469, TRUE,  'Two-toned moon of Saturn.'),
('Dione',     6, 1123, TRUE,  'Icy moon with bright ice cliffs.'),
('Titania',   7, 1578, TRUE,  'Largest moon of Uranus.'),
('Oberon',    7, 1523, TRUE,  'Outermost major moon of Uranus.'),
('Miranda',   7,  472, TRUE,  'Moon with extreme, jumbled terrain.'),
('Triton',    8, 2707, TRUE,  'Neptune''s largest moon, orbits retrograde.'),
('Nereid',    8,  357, FALSE, 'Moon with a highly eccentric orbit.'),
('Charon',    9, 1212, TRUE,  'Largest moon of Pluto.');