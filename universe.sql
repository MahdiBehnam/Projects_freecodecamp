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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_type text,
    distance_from_earth numeric,
    has_life boolean,
    description text,
    is_spherical boolean,
    age_in_millions_of_years integer,
    weight integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    planet_id integer,
    age_in_millions_of_years integer,
    description text,
    has_life boolean,
    is_spherical boolean,
    planet_types text,
    distance_from_earth numeric,
    galaxy_type text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_id integer,
    age_in_millions_of_years integer,
    description text,
    has_life boolean,
    is_spherical boolean,
    planet_types text,
    distance_from_earth numeric,
    galaxy_type text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: satelite; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.satelite (
    satelite_id integer NOT NULL,
    name character varying(50) NOT NULL,
    station_id integer,
    age_in_millions_of_years integer,
    description text,
    has_life boolean,
    is_spherical boolean,
    planet_types text,
    distance_from_earth numeric,
    galaxy_type text
);


ALTER TABLE public.satelite OWNER TO freecodecamp;

--
-- Name: satelite_satelite_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.satelite_satelite_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.satelite_satelite_id_seq OWNER TO freecodecamp;

--
-- Name: satelite_satelite_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.satelite_satelite_id_seq OWNED BY public.satelite.satelite_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_id integer,
    age_in_millions_of_years integer,
    description text,
    has_life boolean,
    is_spherical boolean,
    planet_types text,
    distance_from_earth numeric,
    galaxy_type text
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: station; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.station (
    station_id integer NOT NULL,
    name character varying(50) NOT NULL,
    moon_id integer,
    age_in_millions_of_years integer,
    description text,
    has_life boolean,
    is_spherical boolean,
    planet_types text,
    distance_from_earth numeric,
    galaxy_type text
);


ALTER TABLE public.station OWNER TO freecodecamp;

--
-- Name: station_station_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.station_station_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.station_station_id_seq OWNER TO freecodecamp;

--
-- Name: station_station_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.station_station_id_seq OWNED BY public.station.station_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: satelite satelite_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satelite ALTER COLUMN satelite_id SET DEFAULT nextval('public.satelite_satelite_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: station station_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.station ALTER COLUMN station_id SET DEFAULT nextval('public.station_station_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0, true, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2500000, false, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (3, 'Milky Way1', 'Spiral', 0, true, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (4, 'Andromeda1', 'Spiral', 2500000, false, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Milky Way12', 'Spiral', 0, true, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Andromeda12', 'Spiral', 2500000, false, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (7, 'Milky Way123', 'Spiral', 0, true, NULL, NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (8, 'Andromeda123', 'Spiral', 2500000, false, NULL, NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Moon', 7, NULL, 'Earth’s natural satellite', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (22, 'Phobos', 8, NULL, 'Mars moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (23, 'Deimos', 9, NULL, 'Mars moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (24, 'Io', 7, NULL, 'Jupiter moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (25, 'Europa', 8, NULL, 'Jupiter moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (26, 'Ganymede', 9, NULL, 'Largest moon in the Solar System', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (27, 'Callisto', 10, NULL, 'Cratered moon of Jupiter', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (28, 'Titan', 11, NULL, 'Largest moon of Saturn', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (29, 'Enceladus', 7, NULL, 'Icy moon with geysers', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (30, 'Mimas', 8, NULL, 'Cratered Saturn moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (31, 'Rhea', 8, NULL, 'Saturn moon with icy surface', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (32, 'Dione', 7, NULL, 'Saturn moon with canyons', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (33, 'Tethys', 8, NULL, 'Saturn moon with large crater', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (34, 'Iapetus', 7, NULL, 'Two-toned Saturn moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (35, 'Miranda', 9, NULL, 'Uranus moon with unique geology', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (36, 'Ariel', 7, NULL, 'Icy Uranus moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (37, 'Umbriel', 8, NULL, 'Dark Uranus moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (38, 'Titania', 7, NULL, 'Largest Uranus moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (39, 'Oberon', 7, NULL, 'Second largest Uranus moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (40, 'Triton', 9, NULL, 'Neptune’s largest moon', NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (7, 'Earth', 1, NULL, NULL, true, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (8, 'Mars', 1, NULL, NULL, false, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (9, 'Venus', 1, NULL, NULL, false, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (10, 'Earth1', 1, NULL, NULL, true, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (11, 'Mars1', 1, NULL, NULL, false, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (12, 'Venus1', 1, NULL, NULL, false, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (13, 'Earth12', 1, NULL, NULL, true, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (14, 'Mars12', 1, NULL, NULL, false, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (15, 'Venus12', 1, NULL, NULL, false, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (16, 'Earth123', 1, NULL, NULL, true, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (17, 'Mars123', 1, NULL, NULL, false, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (18, 'Venus123', 1, NULL, NULL, false, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (19, 'Earth1234', 1, NULL, NULL, true, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (20, 'Mars1234', 1, NULL, NULL, false, true, NULL, NULL, NULL);
INSERT INTO public.planet VALUES (21, 'Venus1234', 1, NULL, NULL, false, true, NULL, NULL, NULL);


--
-- Data for Name: satelite; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.satelite VALUES (4, 'ZA', 7, NULL, 'Earth’s natural satellite', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.satelite VALUES (5, 'ZB', 8, NULL, 'Mars moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.satelite VALUES (6, 'ZC', 9, NULL, 'Mars moon', NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 4600, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.star VALUES (2, 'Sun1', 1, 4600, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.star VALUES (3, 'Sun12', 1, 4600, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.star VALUES (4, 'Sun123', 1, 4600, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.star VALUES (5, 'Sun1234', 1, 4600, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.star VALUES (6, 'Sun12345', 1, 4600, NULL, NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: station; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.station VALUES (7, 'A', 21, NULL, 'Earth’s natural satellite', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.station VALUES (8, 'B', 22, NULL, 'Mars moon', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.station VALUES (9, 'C', 23, NULL, 'Mars moon', NULL, NULL, NULL, NULL, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 21, true);


--
-- Name: satelite_satelite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.satelite_satelite_id_seq', 6, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: station_station_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.station_station_id_seq', 9, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: satelite satelite_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satelite
    ADD CONSTRAINT satelite_name_key UNIQUE (name);


--
-- Name: satelite satelite_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satelite
    ADD CONSTRAINT satelite_pkey PRIMARY KEY (satelite_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: station station_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.station
    ADD CONSTRAINT station_name_key UNIQUE (name);


--
-- Name: station station_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.station
    ADD CONSTRAINT station_pkey PRIMARY KEY (station_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: satelite satelite_station_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satelite
    ADD CONSTRAINT satelite_station_id_fkey FOREIGN KEY (station_id) REFERENCES public.station(station_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: station station_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.station
    ADD CONSTRAINT station_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- PostgreSQL database dump complete
--

