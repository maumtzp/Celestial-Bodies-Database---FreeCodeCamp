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
    description text,
    has_life boolean,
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
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer,
    description text,
    color character varying(20),
    is_spherical boolean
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
    name character varying(30) NOT NULL,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years integer,
    distance_from_earth integer,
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    distance_from_earth numeric,
    age_in_millions integer,
    radius integer,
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
-- Name: star_wars; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_wars (
    star_wars_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    side text,
    has_life boolean
);


ALTER TABLE public.star_wars OWNER TO freecodecamp;

--
-- Name: star_wars_sw_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_wars_sw_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_wars_sw_id_seq OWNER TO freecodecamp;

--
-- Name: star_wars_sw_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_wars_sw_id_seq OWNED BY public.star_wars.star_wars_id;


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
-- Name: star_wars star_wars_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_wars ALTER COLUMN star_wars_id SET DEFAULT nextval('public.star_wars_sw_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Brabus', 'Lowkey massive, purple color', false, 367000);
INSERT INTO public.galaxy VALUES (2, 'Milky Way', 'Great place to live in', true, 89);
INSERT INTO public.galaxy VALUES (3, 'Andromeda', 'Could have life, chill neighbors', false, 91);
INSERT INTO public.galaxy VALUES (4, 'Sky', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (5, 'Aether', NULL, NULL, NULL);
INSERT INTO public.galaxy VALUES (6, 'Nether', NULL, NULL, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (2, 'the moon', 13, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (3, 'the moon2', 14, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (4, 'the moon3', 15, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (5, 'the moon4', 16, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (6, 'the moon5', 17, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (7, 'the moon6', 18, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (8, 'the moon7', 19, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (9, 'the moon8', 20, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (10, 'the moon9', 21, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (11, 'the moon10', 22, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (12, 'the moon11', 23, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (13, 'the moon12', 24, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (14, 'the moon13', 13, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (15, 'the moon14', 14, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (16, 'the moon15', 15, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (17, 'the moon16', 16, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (18, 'the moon17', 17, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (19, 'the moon18', 18, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (20, 'the moon19', 19, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (21, 'the moon20', 20, NULL, NULL, NULL);
INSERT INTO public.moon VALUES (22, 'the moon21', 21, NULL, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (13, 'Earth', NULL, NULL, NULL, NULL, 1);
INSERT INTO public.planet VALUES (14, 'Mars', NULL, NULL, NULL, NULL, 1);
INSERT INTO public.planet VALUES (15, 'Venus', NULL, NULL, NULL, NULL, 2);
INSERT INTO public.planet VALUES (16, 'Saturn', NULL, NULL, NULL, NULL, 3);
INSERT INTO public.planet VALUES (17, 'FLRDSMDFR', NULL, NULL, NULL, NULL, 5);
INSERT INTO public.planet VALUES (18, 'QQQ', NULL, NULL, NULL, NULL, 3);
INSERT INTO public.planet VALUES (19, '67planet', NULL, NULL, NULL, NULL, 3);
INSERT INTO public.planet VALUES (20, 'pln3', NULL, NULL, NULL, NULL, 5);
INSERT INTO public.planet VALUES (21, 'pln4', NULL, NULL, NULL, NULL, 2);
INSERT INTO public.planet VALUES (22, 'naboo', NULL, NULL, NULL, NULL, 6);
INSERT INTO public.planet VALUES (23, 'earth98', NULL, NULL, NULL, NULL, 2);
INSERT INTO public.planet VALUES (24, 'whaazaa', NULL, NULL, NULL, NULL, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Warm and shiny', 1004, 1738, 785, 2);
INSERT INTO public.star VALUES (2, 'star1', 'chill', 8, 4, 7854, 1);
INSERT INTO public.star VALUES (3, 'star67', 'hehe', 7183, 1, 81, 1);
INSERT INTO public.star VALUES (4, 'star75', 'crazy big', 926, 587, 5476, 3);
INSERT INTO public.star VALUES (5, 'star444', 'yello', 7895, 254, 10, 1);
INSERT INTO public.star VALUES (6, 'star war', 'far far away', 87, 85, 95, 3);


--
-- Data for Name: star_wars; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_wars VALUES (1, 'Coruscant', NULL, NULL, NULL);
INSERT INTO public.star_wars VALUES (2, 'Alderaan', NULL, NULL, NULL);
INSERT INTO public.star_wars VALUES (3, 'Endor', NULL, NULL, NULL);
INSERT INTO public.star_wars VALUES (4, 'Kashyyk', NULL, NULL, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 24, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: star_wars_sw_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_wars_sw_id_seq', 4, true);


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
-- Name: star_wars star_wars_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_wars
    ADD CONSTRAINT star_wars_name_key UNIQUE (name);


--
-- Name: star_wars star_wars_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_wars
    ADD CONSTRAINT star_wars_pkey PRIMARY KEY (star_wars_id);


--
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

