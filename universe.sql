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
    name character varying(30) NOT NULL,
    galaxy_description text,
    galaxy_type character varying(30),
    age_in_million_years integer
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
    name character varying(30) NOT NULL,
    moon_id integer NOT NULL,
    moon_description text,
    planet_id integer,
    moon_distance_from_planet numeric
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
    name character varying(30) NOT NULL,
    has_life boolean,
    description text,
    planet_id integer NOT NULL,
    distance_from_earth double precision,
    planet_age_in_million_years integer,
    star_id integer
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
-- Name: planet_types; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_types (
    planet_types_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer
);


ALTER TABLE public.planet_types OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_types_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_types_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_types_planet_type_id_seq OWNED BY public.planet_types.planet_types_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(30) NOT NULL,
    star_id integer NOT NULL,
    star_description text,
    is_dwarf_star boolean,
    galaxy_id integer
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
-- Name: planet_types planet_types_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types ALTER COLUMN planet_types_id SET DEFAULT nextval('public.planet_types_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'milky way', 'our home system galaxy', 'spiral', 1000);
INSERT INTO public.galaxy VALUES (2, 'andromeda', 'largest known galaxy in the universe', 'elliptical', 2000);
INSERT INTO public.galaxy VALUES (3, 'pinwheel', 'it looks like a pinwheel', 'pinwheel', 200);
INSERT INTO public.galaxy VALUES (4, 'whirlpool', 'it does look like a whirlpool', 'spiral', 300);
INSERT INTO public.galaxy VALUES (5, 'tadpole', 'it looks like a tadpole', 'irregular', 400);
INSERT INTO public.galaxy VALUES (6, 'sombrero', 'it looks like a hat', 'spherical', 250);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES ('Moon', 1, 'Earths only natural satellite', 3, NULL);
INSERT INTO public.moon VALUES ('Phobos', 2, 'Larger moon of Mars', 4, NULL);
INSERT INTO public.moon VALUES ('Deimos', 3, 'Smaller moon of Mars', 4, NULL);
INSERT INTO public.moon VALUES ('Hermes', 4, 'Hypothetical captured moon of Mercury', 1, NULL);
INSERT INTO public.moon VALUES ('Aphrodite', 5, 'Fictional Venusian moon', 2, NULL);
INSERT INTO public.moon VALUES ('Io', 6, 'Volcanically active moon', 3, NULL);
INSERT INTO public.moon VALUES ('Europa', 7, 'Icy moon with subsurface ocean', 3, NULL);
INSERT INTO public.moon VALUES ('Ganymede', 8, 'Largest moon in solar system', 3, NULL);
INSERT INTO public.moon VALUES ('Callisto', 9, 'Heavily cratered moon', 3, NULL);
INSERT INTO public.moon VALUES ('Titania', 10, 'Large icy moon', 5, NULL);
INSERT INTO public.moon VALUES ('Rhea', 11, 'Second largest moon of system', 5, NULL);
INSERT INTO public.moon VALUES ('Iapetus', 12, 'Moon with dark and bright hemispheres', 5, NULL);
INSERT INTO public.moon VALUES ('Dione', 13, 'Icy cratered moon', 5, NULL);
INSERT INTO public.moon VALUES ('Oberon', 14, 'Outer icy moon', 6, NULL);
INSERT INTO public.moon VALUES ('Titan', 15, 'Dense atmosphere moon', 6, NULL);
INSERT INTO public.moon VALUES ('Triton', 16, 'Retrograde orbiting moon', 7, NULL);
INSERT INTO public.moon VALUES ('Nereid', 17, 'Highly eccentric orbit moon', 7, NULL);
INSERT INTO public.moon VALUES ('Andro I-A', 18, 'Moon of Andromeda planet', 9, NULL);
INSERT INTO public.moon VALUES ('Pinwheel Luna', 19, 'Captured irregular moon', 11, NULL);
INSERT INTO public.moon VALUES ('Whirlpool Echo', 20, 'Dark rocky moon', 13, NULL);
INSERT INTO public.moon VALUES ('Sombrero Minor', 21, 'Small outer moon', 12, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Mercury', false, 'Closest planet to the Sun', 1, 0, 4500, 1);
INSERT INTO public.planet VALUES ('Venus', false, 'Hottest planet due to greenhouse effect', 2, 1e-05, 4500, 1);
INSERT INTO public.planet VALUES ('Earth', true, 'Our home planet with life', 3, 0, 4500, 1);
INSERT INTO public.planet VALUES ('Mars', false, 'Known as the Red Planet', 4, 2e-05, 4500, 1);
INSERT INTO public.planet VALUES ('Proxima b', false, 'Exoplanet orbiting Proxima Centauri', 5, 4.24, 4800, 2);
INSERT INTO public.planet VALUES ('Sirius b', false, 'White dwarf companion planet system', 6, 8.6, 300, 3);
INSERT INTO public.planet VALUES ('Betelgeuse I', false, 'Large gas giant orbiting red supergiant', 7, 642.5, 10, 4);
INSERT INTO public.planet VALUES ('Rigel Prime', false, 'Hot gas planet near blue supergiant', 8, 860, 8, 5);
INSERT INTO public.planet VALUES ('Andromeda Alpha I', false, 'Rocky exoplanet in Andromeda', 9, 2537000, 2000, 6);
INSERT INTO public.planet VALUES ('Andromeda Beta I', false, 'Ice giant planet', 10, 2538000, 1800, 7);
INSERT INTO public.planet VALUES ('Pinwheel World A', false, 'Young gas planet in spiral arm', 11, 21000000, 500, 8);
INSERT INTO public.planet VALUES ('Pinwheel World B', false, 'Forming terrestrial planet', 12, 21010000, 450, 9);
INSERT INTO public.planet VALUES ('Whirlpool X', false, 'Dense rocky planet in core region', 13, 23000000, 700, 10);


--
-- Data for Name: planet_types; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_types VALUES (1, 'Terrestrial', 3);
INSERT INTO public.planet_types VALUES (2, 'Gas Giant', 7);
INSERT INTO public.planet_types VALUES (3, 'Ice Giant', 10);
INSERT INTO public.planet_types VALUES (4, 'Dwarf Planet', 5);
INSERT INTO public.planet_types VALUES (5, 'Lava Planet', 8);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('Sun', 1, 'Star at the center of the Solar System', false, 1);
INSERT INTO public.star VALUES ('Proxima Centauri', 2, 'Nearest known star to the Sun', true, 1);
INSERT INTO public.star VALUES ('Sirius', 3, 'Brightest star in the night sky', false, 1);
INSERT INTO public.star VALUES ('Andromeda Alpha-1', 4, 'Bright star in Andromeda galaxy', false, 2);
INSERT INTO public.star VALUES ('Andromeda Beta-2', 5, 'Massive blue star', false, 2);
INSERT INTO public.star VALUES ('Pinwheel Star A', 6, 'Spiral arm star in Pinwheel galaxy', false, 3);
INSERT INTO public.star VALUES ('Pinwheel Star B', 7, 'Young hot star in outer arm', false, 3);
INSERT INTO public.star VALUES ('Whirlpool Core Star', 8, 'Star near galactic center', false, 4);
INSERT INTO public.star VALUES ('Whirlpool Outer Star', 9, 'Cool dwarf star in outer region', true, 4);
INSERT INTO public.star VALUES ('Tadpole Star A', 10, 'Irregular galaxy star', false, 5);
INSERT INTO public.star VALUES ('Tadpole Star B', 11, 'Formed from stellar collision region', false, 5);
INSERT INTO public.star VALUES ('Sombrero Bright Star', 12, 'Bright star in halo region', false, 6);
INSERT INTO public.star VALUES ('Sombrero Dwarf Star', 13, 'Small red dwarf in outer disk', true, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: planet_types_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_types_planet_type_id_seq', 5, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 13, true);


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
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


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
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: planet_types planet_types_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_pkey PRIMARY KEY (planet_types_id);


--
-- Name: planet_types set; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT set UNIQUE (name);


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
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: moon planet_moon_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT planet_moon_fk FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_fk FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: planet_types planet_types_planet_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_types
    ADD CONSTRAINT planet_types_planet_fk FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_fk FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

