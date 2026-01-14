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
-- Name: freecodecamp; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.freecodecamp (
    freecodecamp_id integer NOT NULL,
    description text NOT NULL,
    lightyears numeric(10,2),
    size integer,
    distance integer,
    name character varying(30) NOT NULL,
    far boolean DEFAULT true,
    visible boolean DEFAULT false
);


ALTER TABLE public.freecodecamp OWNER TO freecodecamp;

--
-- Name: freecodecamp_freecodecamp_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.freecodecamp_freecodecamp_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.freecodecamp_freecodecamp_id_seq OWNER TO freecodecamp;

--
-- Name: freecodecamp_freecodecamp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.freecodecamp_freecodecamp_id_seq OWNED BY public.freecodecamp.freecodecamp_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    size integer,
    distance integer,
    lightyears numeric(10,2),
    description text NOT NULL,
    visible boolean DEFAULT false,
    far boolean DEFAULT true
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
    planet_id integer,
    name character varying(30) NOT NULL,
    size integer,
    distance integer,
    lightyears numeric(10,2),
    description text NOT NULL,
    far boolean DEFAULT true,
    visible boolean DEFAULT false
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
    star_id integer,
    description text NOT NULL,
    lightyears numeric(10,2),
    distance integer,
    size integer,
    name character varying(30) NOT NULL,
    far boolean DEFAULT true,
    visible boolean DEFAULT false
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
    galaxy_id integer,
    name character varying(30) NOT NULL,
    size integer,
    distance integer,
    lightyears numeric(10,2),
    description text NOT NULL,
    far boolean DEFAULT true,
    visible boolean DEFAULT false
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
-- Name: freecodecamp freecodecamp_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.freecodecamp ALTER COLUMN freecodecamp_id SET DEFAULT nextval('public.freecodecamp_freecodecamp_id_seq'::regclass);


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
-- Data for Name: freecodecamp; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.freecodecamp VALUES (1, 'System', NULL, NULL, NULL, 'Solar system', true, false);
INSERT INTO public.freecodecamp VALUES (2, 'Galaxy', NULL, NULL, NULL, 'Milky way', true, false);
INSERT INTO public.freecodecamp VALUES (3, 'Galaxy cluster', NULL, NULL, NULL, 'Anx-33', true, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Antwerp', NULL, NULL, NULL, 'City', false, true);
INSERT INTO public.galaxy VALUES (2, 'Antwerp1', NULL, NULL, NULL, 'City', false, true);
INSERT INTO public.galaxy VALUES (3, 'Antwerp12', NULL, NULL, NULL, 'City', false, true);
INSERT INTO public.galaxy VALUES (4, 'Antwerp123', NULL, NULL, NULL, 'City', false, true);
INSERT INTO public.galaxy VALUES (5, 'Antwerp1234', NULL, NULL, NULL, 'City', false, true);
INSERT INTO public.galaxy VALUES (6, 'Antwerp12345', NULL, NULL, NULL, 'City', false, true);
INSERT INTO public.galaxy VALUES (7, 'Antwerp123456', NULL, NULL, NULL, 'City', false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 'Earth', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (2, 1, 'Earth1', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (3, 1, 'Earth12', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (4, 1, 'Earth123', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (5, 1, 'Earth1234', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (6, 1, 'Earth12345', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (7, 1, 'Earth123456', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (8, 1, 'Earth1234567', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (9, 1, 'Earth12345678', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (10, 1, 'Earth123456789', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (11, 1, 'Earth12345678910', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (12, 1, 'Earth1234567891011', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (13, 1, 'Earth123456789101112', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (14, 1, 'Earth12345678910111213', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (15, 1, 'Earth1234567891011121314', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (16, 1, 'Earth123456789101112131415', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (17, 1, 'Earth12345678910111213141516', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (18, 1, 'Earth1234567891011121314151617', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (19, 1, 'Earth12345678910e', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (20, 1, 'Earth12345678910er', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (21, 1, 'Earth12345678910era', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (22, 1, 'Earth12345678910eraf', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (23, 1, 'Earth12345678910erafg', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (24, 1, 'Earth12345678910erafgj', NULL, NULL, NULL, 'Planet', true, false);
INSERT INTO public.moon VALUES (25, 1, 'Earth12345678910erafgjt', NULL, NULL, NULL, 'Planet', true, false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Continent', NULL, NULL, NULL, 'Europe', true, false);
INSERT INTO public.planet VALUES (2, 1, 'Continent', NULL, NULL, NULL, 'Europe1', true, false);
INSERT INTO public.planet VALUES (3, 1, 'Continent', NULL, NULL, NULL, 'Europe12', true, false);
INSERT INTO public.planet VALUES (4, 1, 'Continent', NULL, NULL, NULL, 'Europe123', true, false);
INSERT INTO public.planet VALUES (5, 1, 'Continent', NULL, NULL, NULL, 'Europe1234', true, false);
INSERT INTO public.planet VALUES (6, 1, 'Continent', NULL, NULL, NULL, 'Europe12345', true, false);
INSERT INTO public.planet VALUES (7, 1, 'Continent', NULL, NULL, NULL, 'Europe123456', true, false);
INSERT INTO public.planet VALUES (8, 1, 'Continent', NULL, NULL, NULL, 'Europe1234567', true, false);
INSERT INTO public.planet VALUES (9, 1, 'Continent', NULL, NULL, NULL, 'Europe12345678', true, false);
INSERT INTO public.planet VALUES (10, 1, 'Continent', NULL, NULL, NULL, 'Europe123456789', true, false);
INSERT INTO public.planet VALUES (11, 1, 'Continent', NULL, NULL, NULL, 'Europe12345678910', true, false);
INSERT INTO public.planet VALUES (12, 1, 'Continent', NULL, NULL, NULL, 'Europe1234567891011', true, false);
INSERT INTO public.planet VALUES (13, 1, 'Continent', NULL, NULL, NULL, 'Europe123456789101112', true, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Germany', NULL, NULL, NULL, 'Country', true, false);
INSERT INTO public.star VALUES (2, 1, 'Germany1', NULL, NULL, NULL, 'Country', true, false);
INSERT INTO public.star VALUES (3, 1, 'Germany12', NULL, NULL, NULL, 'Country', true, false);
INSERT INTO public.star VALUES (4, 1, 'Germany123', NULL, NULL, NULL, 'Country', true, false);
INSERT INTO public.star VALUES (5, 1, 'Germany1234', NULL, NULL, NULL, 'Country', true, false);
INSERT INTO public.star VALUES (6, 1, 'Germany12345', NULL, NULL, NULL, 'Country', true, false);
INSERT INTO public.star VALUES (7, 1, 'Germany123456', NULL, NULL, NULL, 'Country', true, false);


--
-- Name: freecodecamp_freecodecamp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.freecodecamp_freecodecamp_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 25, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: freecodecamp freecodecamp_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.freecodecamp
    ADD CONSTRAINT freecodecamp_name_key UNIQUE (name);


--
-- Name: freecodecamp freecodecamp_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.freecodecamp
    ADD CONSTRAINT freecodecamp_pkey PRIMARY KEY (freecodecamp_id);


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

