--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--
-- =========================================================
-- DATABASE: universe
-- =========================================================

CREATE DATABASE universe;

\c universe

-- =========================================================
-- TABLE: constellation (tabel ke-5, sebagai tambahan)
-- =========================================================
CREATE TABLE constellation (
    constellation_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    star_count INT,
    is_zodiac BOOLEAN,
    distance_from_earth NUMERIC
);

-- =========================================================
-- TABLE: galaxy
-- =========================================================
CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    galaxy_types VARCHAR(50) NOT NULL,
    age_in_millions_of_years NUMERIC,
    distance_from_earth INT,
    description TEXT,
    has_life BOOLEAN
);

-- =========================================================
-- TABLE: star
-- =========================================================
CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    galaxy_id INT NOT NULL REFERENCES galaxy(galaxy_id),
    age_in_millions_of_years NUMERIC,
    distance_from_earth INT,
    is_spherical BOOLEAN,
    description TEXT
);

-- =========================================================
-- TABLE: planet
-- =========================================================
CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    star_id INT NOT NULL REFERENCES star(star_id),
    planet_types VARCHAR(50),
    has_life BOOLEAN,
    is_spherical BOOLEAN,
    distance_from_earth INT,
    age_in_millions_of_years NUMERIC,
    description TEXT
);

-- =========================================================
-- TABLE: moon
-- =========================================================
CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    planet_id INT NOT NULL REFERENCES planet(planet_id),
    has_life BOOLEAN,
    is_spherical BOOLEAN,
    distance_from_earth INT,
    age_in_millions_of_years NUMERIC,
    description TEXT
);

-- =========================================================
-- DATA: constellation (5 baris)
-- =========================================================
INSERT INTO constellation (name, description, star_count, is_zodiac, distance_from_earth) VALUES
('Orion', 'Rasi bintang yang menyerupai seorang pemburu', 7, FALSE, 1344),
('Ursa Major', 'Dikenal sebagai Beruang Besar, memuat asterisme Big Dipper', 7, FALSE, 83),
('Leo', 'Rasi bintang zodiak yang menyerupai singa', 9, TRUE, 250),
('Scorpius', 'Rasi bintang zodiak berbentuk kalajengking', 18, TRUE, 550),
('Cassiopeia', 'Rasi bintang berbentuk huruf W', 5, FALSE, 613);

-- =========================================================
-- DATA: galaxy (6 baris)
-- =========================================================
INSERT INTO galaxy (name, galaxy_types, age_in_millions_of_years, distance_from_earth, description, has_life) VALUES
('Milky Way', 'Barred Spiral', 13600, 0, 'Galaksi tempat tata surya kita berada', TRUE),
('Andromeda', 'Spiral', 10000, 2537000, 'Galaksi terdekat dengan Bima Sakti', FALSE),
('Triangulum', 'Spiral', 11000, 3000000, 'Galaksi ketiga terbesar dalam Grup Lokal', FALSE),
('Whirlpool Galaxy', 'Spiral', 8000, 23000000, 'Galaksi spiral klasik dengan lengan yang jelas', FALSE),
('Sombrero Galaxy', 'Lenticular', 12000, 31000000, 'Galaksi berbentuk topi sombrero', FALSE),
('Centaurus A', 'Elliptical', 13000, 12000000, 'Galaksi elips dengan inti aktif', FALSE);

-- =========================================================
-- DATA: star (6 baris)
-- =========================================================
INSERT INTO star (name, galaxy_id, age_in_millions_of_years, distance_from_earth, is_spherical, description) VALUES
('Sun', 1, 4600, 0, TRUE, 'Bintang pusat tata surya kita'),
('Sirius', 1, 242, 8, TRUE, 'Bintang paling terang di langit malam'),
('Alpha Centauri A', 1, 5300, 4, TRUE, 'Bintang terdekat dengan tata surya setelah Matahari'),
('Andromeda Prime', 2, 6000, 2537000, TRUE, 'Bintang besar di galaksi Andromeda'),
('Triangulum Star', 3, 3000, 3000000, TRUE, 'Bintang muda di galaksi Triangulum'),
('Centaurus Nova', 6, 7000, 12000000, TRUE, 'Bintang raksasa di galaksi Centaurus A');

-- =========================================================
-- DATA: planet (12 baris)
-- =========================================================
INSERT INTO planet (name, star_id, planet_types, has_life, is_spherical, distance_from_earth, age_in_millions_of_years, description) VALUES
('Mercury', 1, 'Terrestrial', FALSE, TRUE, 77, 4500, 'Planet terdekat dengan Matahari'),
('Venus', 1, 'Terrestrial', FALSE, TRUE, 261, 4500, 'Planet terpanas di tata surya'),
('Earth', 1, 'Terrestrial', TRUE, TRUE, 0, 4543, 'Planet tempat kita tinggal'),
('Mars', 1, 'Terrestrial', FALSE, TRUE, 225, 4600, 'Planet merah'),
('Jupiter', 1, 'Gas Giant', FALSE, TRUE, 628, 4600, 'Planet terbesar di tata surya'),
('Saturn', 1, 'Gas Giant', FALSE, TRUE, 1275, 4600, 'Planet dengan cincin yang mencolok'),
('Uranus', 1, 'Ice Giant', FALSE, TRUE, 2723, 4600, 'Planet yang berotasi menyamping'),
('Neptune', 1, 'Ice Giant', FALSE, TRUE, 4351, 4600, 'Planet terjauh dari Matahari'),
('Sirius b', 2, 'Dwarf', FALSE, TRUE, 8, 200, 'Katai putih pendamping Sirius'),
('Alpha Centauri Bb', 3, 'Terrestrial', FALSE, TRUE, 4, 5000, 'Planet dekat Alpha Centauri A'),
('Andromeda Prime b', 4, 'Gas Giant', FALSE, TRUE, 2537000, 5500, 'Planet raksasa gas di galaksi Andromeda'),
('Triangulum Star c', 5, 'Terrestrial', FALSE, TRUE, 3000000, 2800, 'Planet berbatu di galaksi Triangulum');

-- =========================================================
-- DATA: moon (20 baris)
-- =========================================================
INSERT INTO moon (name, planet_id, has_life, is_spherical, distance_from_earth, age_in_millions_of_years, description) VALUES
('Moon', 3, FALSE, TRUE, 0, 4500, 'Satelit alami Bumi'),
('Phobos', 4, FALSE, FALSE, 225, 4000, 'Bulan Mars yang berbentuk tidak beraturan'),
('Deimos', 4, FALSE, FALSE, 225, 4000, 'Bulan kecil Mars'),
('Io', 5, FALSE, TRUE, 628, 4500, 'Bulan Jupiter dengan aktivitas vulkanik tinggi'),
('Europa', 5, TRUE, TRUE, 628, 4500, 'Bulan Jupiter dengan lautan di bawah es'),
('Ganymede', 5, FALSE, TRUE, 628, 4500, 'Bulan terbesar di tata surya'),
('Callisto', 5, FALSE, TRUE, 628, 4500, 'Bulan Jupiter dengan banyak kawah'),
('Titan', 6, TRUE, TRUE, 1275, 4500, 'Bulan Saturnus dengan atmosfer tebal'),
('Enceladus', 6, TRUE, TRUE, 1275, 4500, 'Bulan Saturnus dengan geyser air'),
('Mimas', 6, FALSE, TRUE, 1275, 4500, 'Bulan Saturnus yang menyerupai Death Star'),
('Rhea', 6, FALSE, TRUE, 1275, 4500, 'Bulan terbesar kedua Saturnus'),
('Titania', 7, FALSE, TRUE, 2723, 4500, 'Bulan terbesar Uranus'),
('Oberon', 7, FALSE, TRUE, 2723, 4500, 'Bulan kedua terbesar Uranus'),
('Miranda', 7, FALSE, TRUE, 2723, 4500, 'Bulan Uranus dengan permukaan ekstrem'),
('Triton', 8, FALSE, TRUE, 4351, 4500, 'Bulan terbesar Neptunus dengan orbit retrograd'),
('Nereid', 8, FALSE, TRUE, 4351, 4500, 'Bulan Neptunus dengan orbit sangat elips'),
('Andromeda Moon A', 11, FALSE, TRUE, 2537000, 5000, 'Bulan planet gas di galaksi Andromeda'),
('Andromeda Moon B', 11, FALSE, FALSE, 2537000, 5000, 'Bulan kecil tidak beraturan di Andromeda'),
('Triangulum Moon A', 12, FALSE, TRUE, 3000000, 2500, 'Bulan planet berbatu di Triangulum'),
('Alpha Centauri Moon', 10, FALSE, TRUE, 4, 4800, 'Bulan planet dekat Alpha Centauri A');
