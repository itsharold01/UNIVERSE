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
-- Name: asteroid_belt; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid_belt (
    asteroid_belt_id integer NOT NULL,
    name character varying(255) NOT NULL,
    star_id integer NOT NULL,
    distance_from_star numeric NOT NULL,
    number_of_asteroids integer NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    description text
);


ALTER TABLE public.asteroid_belt OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_belt_asteroid_belt_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_belt_asteroid_belt_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_belt_asteroid_belt_id_seq OWNED BY public.asteroid_belt.asteroid_belt_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    galaxy_type character varying(100) NOT NULL,
    distance_from_earth numeric NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    description text,
    has_life boolean NOT NULL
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
    name character varying(255) NOT NULL,
    planet_id integer NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_planet numeric NOT NULL,
    is_spherical boolean NOT NULL,
    description text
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
    name character varying(255) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(100) NOT NULL,
    distance_from_star numeric NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    is_spherical boolean NOT NULL,
    description text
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(255) NOT NULL,
    galaxy_id integer NOT NULL,
    star_type character varying(100) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric NOT NULL,
    is_spherical boolean NOT NULL,
    description text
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
-- Name: asteroid_belt asteroid_belt_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt ALTER COLUMN asteroid_belt_id SET DEFAULT nextval('public.asteroid_belt_asteroid_belt_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid_belt; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid_belt VALUES (1, 'Asteroid Belt', 1, 413.5, 1000000, 4600, 'Main asteroid belt between Mars and Jupiter');
INSERT INTO public.asteroid_belt VALUES (2, 'Kuiper Belt', 1, 3000, 100000, 4600, 'Icy bodies beyond Neptune');
INSERT INTO public.asteroid_belt VALUES (3, 'Oort Cloud', 1, 50000, 2000000, 4600, 'Hypothetical shell of icy objects');
INSERT INTO public.asteroid_belt VALUES (4, 'Proxima Centauri Debris Disk', 4, 50, 50000, 4800, 'Dust and debris around Proxima Centauri');
INSERT INTO public.asteroid_belt VALUES (5, 'Vega Debris Disk', 5, 100, 30000, 455, 'Disk of material around Vega');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 0, 13600, 'Our home galaxy with solar system', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 2537000, 13600, 'Nearest large galaxy to Milky Way', false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 2700000, 13000, 'Third largest galaxy in Local Group', false);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'Irregular', 160000, 13900, 'Satellite galaxy of Milky Way', false);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 'Irregular', 200000, 13000, 'Small satellite galaxy', false);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Elliptical', 13700000, 13500, 'Giant elliptical galaxy with active core', false);
INSERT INTO public.galaxy VALUES (7, 'Sombrero', 'Spiral', 29350000, 13600, 'Known for prominent dust lane', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, 4500, 384.4, true, 'Earth moon');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 4600, 9.4, false, 'Mars smaller moon');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 4600, 23.5, true, 'Mars larger moon');
INSERT INTO public.moon VALUES (4, 'Io', 5, 4600, 421.7, true, 'Jupiter most volcanically active');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 4600, 671.1, true, 'Jupiter moon with ice layer');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 4600, 1070.4, true, 'Largest moon in solar system');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 4600, 1882.7, true, 'Jupiter heavily cratered moon');
INSERT INTO public.moon VALUES (8, 'Titan', 6, 4600, 1222.6, true, 'Saturn largest moon');
INSERT INTO public.moon VALUES (9, 'Rhea', 6, 4600, 527.1, true, 'Saturn snow ball moon');
INSERT INTO public.moon VALUES (10, 'Iapetus', 6, 4600, 3560.8, true, 'Saturn distinctive moon');
INSERT INTO public.moon VALUES (11, 'Enceladus', 6, 4600, 238.0, true, 'Saturn icy moon');
INSERT INTO public.moon VALUES (12, 'Mimas', 6, 4600, 185.5, true, 'Saturn moon with large crater');
INSERT INTO public.moon VALUES (13, 'Titania', 7, 4600, 435.9, true, 'Uranus largest moon');
INSERT INTO public.moon VALUES (14, 'Oberon', 7, 4600, 584.0, true, 'Uranus second largest moon');
INSERT INTO public.moon VALUES (15, 'Umbriel', 7, 4600, 266.3, true, 'Uranus dark moon');
INSERT INTO public.moon VALUES (16, 'Ariel', 7, 4600, 191.2, true, 'Uranus brightest moon');
INSERT INTO public.moon VALUES (17, 'Miranda', 7, 4600, 129.4, false, 'Uranus unusual moon');
INSERT INTO public.moon VALUES (18, 'Triton', 8, 4600, 354.8, true, 'Neptune largest moon');
INSERT INTO public.moon VALUES (19, 'Proteus', 8, 4600, 117.6, false, 'Neptune second largest moon');
INSERT INTO public.moon VALUES (20, 'Nereid', 8, 4600, 5513.4, true, 'Neptune distant moon');
INSERT INTO public.moon VALUES (21, 'Larissa', 8, 4600, 73.6, false, 'Neptune small moon');
INSERT INTO public.moon VALUES (22, 'Despina', 8, 4600, 52.5, false, 'Neptune innermost moon');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 57.9, 4600, true, 'Smallest planet in solar system');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 108.2, 4600, true, 'Hottest planet in solar system');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 149.6, 4600, true, 'Our home planet');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 227.9, 4600, true, 'Red planet');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 778.5, 4600, true, 'Largest planet in solar system');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 1434, 4600, true, 'Planet with rings');
INSERT INTO public.planet VALUES (7, 'Uranus', 1, 'Ice Giant', 2873, 4600, true, 'Tilted ice giant');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 4495, 4600, true, 'Windiest planet in solar system');
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 4, 'Terrestrial', 0.05, 4800, true, 'Exoplanet in habitable zone');
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 4, 'Large Earth', 1.5, 4800, true, 'Outer exoplanet');
INSERT INTO public.planet VALUES (11, 'Sirius b Planet', 2, 'Terrestrial', 1.2, 300, true, 'Hypothetical planet around Sirius');
INSERT INTO public.planet VALUES (12, 'Betelgeuse I', 3, 'Large Planet', 4.5, 8000, true, 'Hypothetical planet around Betelgeuse');
INSERT INTO public.planet VALUES (13, 'Vega I', 5, 'Terrestrial', 0.7, 455, true, 'Hypothetical planet around Vega');
INSERT INTO public.planet VALUES (14, 'Polaris I', 6, 'Terrestrial', 2.3, 70, true, 'Hypothetical planet around Polaris');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'Yellow Dwarf', 4600, 0, true, 'Center of our solar system');
INSERT INTO public.star VALUES (2, 'Sirius', 1, 'Blue-White Main Sequence', 300, 9, true, 'Brightest star in night sky');
INSERT INTO public.star VALUES (3, 'Betelgeuse', 1, 'Red Supergiant', 8000, 650, false, 'One of the largest known stars');
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 1, 'Yellow Dwarf', 5400, 4, true, 'Closest star system to Earth');
INSERT INTO public.star VALUES (5, 'Vega', 1, 'White Main Sequence', 455, 25, true, 'One of brightest stars visible');
INSERT INTO public.star VALUES (6, 'Polaris', 1, 'Yellow Supergiant', 70, 430, true, 'North Star');
INSERT INTO public.star VALUES (7, 'Rigel', 1, 'Blue Supergiant', 8600, 860, false, 'Leftmost star in Orion constellation');


--
-- Name: asteroid_belt_asteroid_belt_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_belt_asteroid_belt_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: asteroid_belt asteroid_belt_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_name_key UNIQUE (name);


--
-- Name: asteroid_belt asteroid_belt_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_pkey PRIMARY KEY (asteroid_belt_id);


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
-- Name: asteroid_belt asteroid_belt_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid_belt
    ADD CONSTRAINT asteroid_belt_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

