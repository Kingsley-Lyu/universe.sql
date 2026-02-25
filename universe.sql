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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(50) NOT NULL,
    orbital_period_years integer NOT NULL,
    is_active boolean DEFAULT true,
    composition text,
    distance_from_sun numeric(10,2)
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    galaxy_type character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,2),
    description text,
    has_black_hole boolean DEFAULT false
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
    planet_id integer NOT NULL,
    orbital_period_days integer,
    radius_km integer,
    is_tidally_locked boolean DEFAULT true,
    has_water boolean DEFAULT false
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
    star_id integer NOT NULL,
    radius_km integer,
    has_atmosphere boolean DEFAULT false,
    is_habitable boolean DEFAULT false,
    planet_type character varying(30) NOT NULL,
    distance_from_star numeric(8,2),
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
    name character varying(50) NOT NULL,
    galaxy_id integer NOT NULL,
    temperature_kelvin integer,
    mass_solar numeric(8,2),
    is_main_sequence boolean DEFAULT true,
    age_in_millions_of_years integer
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 76, true, 'Ice, dust, rock, methane', 149.60);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 2533, true, 'Ice, ammonia, carbon monoxide, dust', 227.90);
INSERT INTO public.comet VALUES (3, 'Hyakutake', 70000, false, 'Ice, water vapor, dust, carbon dioxide', 108.20);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 13600, 0.00, 'Our home galaxy containing the Solar System', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 2537000.00, 'Closest major galaxy to the Milky Way', true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 9000, 3000000.00, 'Small spiral galaxy in the Local Group', false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical', 12000, 29300000.00, 'Galaxy with a prominent dust lane', true);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 4000, 23000000.00, 'Galaxy interacting with a smaller companion', false);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'Elliptical', 11000, 13000000.00, 'Radio galaxy with active nucleus', true);
INSERT INTO public.galaxy VALUES (7, 'Large Magellanic Cloud', 'Irregular', 1000, 163000.00, 'Satellite galaxy of the Milky Way', false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, 27, 1737, true, false);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 0, 11, true, false);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 1, 6, true, false);
INSERT INTO public.moon VALUES (4, 'Io', 4, 2, 1821, true, false);
INSERT INTO public.moon VALUES (5, 'Europa', 4, 4, 1561, true, true);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4, 7, 2634, true, true);
INSERT INTO public.moon VALUES (7, 'Callisto', 4, 17, 2410, true, true);
INSERT INTO public.moon VALUES (8, 'Titan', 5, 16, 2575, true, true);
INSERT INTO public.moon VALUES (9, 'Rhea', 5, 5, 764, true, false);
INSERT INTO public.moon VALUES (10, 'Iapetus', 5, 79, 735, true, false);
INSERT INTO public.moon VALUES (11, 'Dione', 5, 3, 562, true, false);
INSERT INTO public.moon VALUES (12, 'Tethys', 5, 2, 531, true, false);
INSERT INTO public.moon VALUES (13, 'Enceladus', 5, 1, 252, true, true);
INSERT INTO public.moon VALUES (14, 'Mimas', 5, 1, 198, true, false);
INSERT INTO public.moon VALUES (15, 'Ariel', 6, 3, 578, true, false);
INSERT INTO public.moon VALUES (16, 'Umbriel', 6, 4, 585, true, false);
INSERT INTO public.moon VALUES (17, 'Titania', 6, 9, 788, true, false);
INSERT INTO public.moon VALUES (18, 'Oberon', 6, 13, 761, true, false);
INSERT INTO public.moon VALUES (19, 'Triton', 7, 6, 1353, true, true);
INSERT INTO public.moon VALUES (20, 'Nereid', 7, 360, 170, false, false);
INSERT INTO public.moon VALUES (21, 'Proteus', 7, 1, 210, true, false);
INSERT INTO public.moon VALUES (22, 'Charon', 8, 6, 606, true, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 6371, true, true, 'Terrestrial', 149.60, 'Only planet known to support life');
INSERT INTO public.planet VALUES (2, 'Mars', 1, 3389, true, false, 'Terrestrial', 227.90, 'Red planet with polar ice caps');
INSERT INTO public.planet VALUES (3, 'Venus', 1, 6052, true, false, 'Terrestrial', 108.20, 'Hottest planet in the Solar System');
INSERT INTO public.planet VALUES (4, 'Jupiter', 1, 69911, true, false, 'Gas Giant', 778.50, 'Largest planet in the Solar System');
INSERT INTO public.planet VALUES (5, 'Saturn', 1, 58232, true, false, 'Gas Giant', 1434.00, 'Planet with prominent ring system');
INSERT INTO public.planet VALUES (6, 'Uranus', 1, 25362, true, false, 'Ice Giant', 2871.00, 'Planet tilted on its side');
INSERT INTO public.planet VALUES (7, 'Neptune', 1, 24622, true, false, 'Ice Giant', 4495.00, 'Farthest planet from the Sun');
INSERT INTO public.planet VALUES (8, 'Mercury', 1, 2440, false, false, 'Terrestrial', 57.90, 'Smallest planet in the Solar System');
INSERT INTO public.planet VALUES (9, 'Proxima b', 2, 6000, true, true, 'Terrestrial', 0.05, 'Exoplanet in habitable zone');
INSERT INTO public.planet VALUES (10, 'Sirius b', 4, 12000, false, false, 'Gas Giant', 0.08, 'Exoplanet orbiting Sirius A');
INSERT INTO public.planet VALUES (11, 'Betelgeuse b', 5, 80000, true, false, 'Gas Giant', 1.20, 'Exoplanet around red supergiant');
INSERT INTO public.planet VALUES (12, 'Vega b', 6, 50000, true, false, 'Gas Giant', 0.10, 'Exoplanet orbiting Vega');
INSERT INTO public.planet VALUES (13, 'Andromeda Planet 1', 7, 7000, true, true, 'Terrestrial', 0.90, 'Habitable exoplanet in Andromeda');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 5778, 1.00, true, 4600);
INSERT INTO public.star VALUES (2, 'Alpha Centauri A', 1, 5790, 1.10, true, 4800);
INSERT INTO public.star VALUES (3, 'Alpha Centauri B', 1, 5260, 0.91, true, 4800);
INSERT INTO public.star VALUES (4, 'Sirius A', 1, 9940, 2.06, true, 200);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 1, 3500, 16.50, false, 800);
INSERT INTO public.star VALUES (6, 'Vega', 1, 9602, 2.14, true, 455);
INSERT INTO public.star VALUES (7, 'Andromeda Star 1', 2, 6000, 1.20, true, 5000);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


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

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id) ON DELETE CASCADE;


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id) ON DELETE CASCADE;


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

