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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (3, 'user_1768620354540', 2, 450);
INSERT INTO public.users VALUES (40, 'ray', 2, 10);
INSERT INTO public.users VALUES (15, 'user_1768620914141', 2, 522);
INSERT INTO public.users VALUES (2, 'user_1768620354541', 5, 315);
INSERT INTO public.users VALUES (14, 'user_1768620914142', 5, 380);
INSERT INTO public.users VALUES (5, 'user_1768620379424', 2, 172);
INSERT INTO public.users VALUES (29, 'user_1768621700329', 2, 742);
INSERT INTO public.users VALUES (4, 'user_1768620379425', 5, 113);
INSERT INTO public.users VALUES (28, 'user_1768621700330', 5, 97);
INSERT INTO public.users VALUES (17, 'user_1768620994398', 2, 555);
INSERT INTO public.users VALUES (7, 'user_1768620391686', 2, 536);
INSERT INTO public.users VALUES (44, 'user_1768622298541', 2, 352);
INSERT INTO public.users VALUES (6, 'user_1768620391687', 5, 321);
INSERT INTO public.users VALUES (16, 'user_1768620994399', 5, 12);
INSERT INTO public.users VALUES (43, 'user_1768622298542', 5, 20);
INSERT INTO public.users VALUES (9, 'user_1768620455194', 2, 423);
INSERT INTO public.users VALUES (8, 'user_1768620455195', 5, 274);
INSERT INTO public.users VALUES (19, 'user_1768621323941', 2, 195);
INSERT INTO public.users VALUES (31, 'user_1768621749599', 2, 330);
INSERT INTO public.users VALUES (18, 'user_1768621323942', 5, 314);
INSERT INTO public.users VALUES (11, 'user_1768620706000', 2, 192);
INSERT INTO public.users VALUES (10, 'user_1768620706001', 5, 49);
INSERT INTO public.users VALUES (30, 'user_1768621749600', 5, 58);
INSERT INTO public.users VALUES (13, 'user_1768620815390', 2, 936);
INSERT INTO public.users VALUES (21, 'user_1768621465285', 2, 625);
INSERT INTO public.users VALUES (46, 'user_1768622307141', 2, 375);
INSERT INTO public.users VALUES (12, 'user_1768620815391', 5, 63);
INSERT INTO public.users VALUES (33, 'user_1768621767022', 2, 319);
INSERT INTO public.users VALUES (20, 'user_1768621465286', 5, 113);
INSERT INTO public.users VALUES (45, 'user_1768622307142', 5, 52);
INSERT INTO public.users VALUES (32, 'user_1768621767023', 5, 106);
INSERT INTO public.users VALUES (1, 'dicky', 4, 10);
INSERT INTO public.users VALUES (23, 'user_1768621490966', 2, 65);
INSERT INTO public.users VALUES (22, 'user_1768621490967', 5, 148);
INSERT INTO public.users VALUES (25, 'user_1768621609123', 2, 335);
INSERT INTO public.users VALUES (35, 'user_1768621810004', 2, 388);
INSERT INTO public.users VALUES (24, 'user_1768621609124', 5, 111);
INSERT INTO public.users VALUES (34, 'user_1768621810005', 5, 31);
INSERT INTO public.users VALUES (27, 'user_1768621629650', 2, 397);
INSERT INTO public.users VALUES (48, 'user_1768622393350', 2, 315);
INSERT INTO public.users VALUES (26, 'user_1768621629651', 5, 450);
INSERT INTO public.users VALUES (37, 'user_1768621938024', 2, 239);
INSERT INTO public.users VALUES (47, 'user_1768622393351', 5, 17);
INSERT INTO public.users VALUES (36, 'user_1768621938025', 5, 208);
INSERT INTO public.users VALUES (39, 'user_1768621980091', 2, 53);
INSERT INTO public.users VALUES (38, 'user_1768621980092', 5, 35);
INSERT INTO public.users VALUES (42, 'user_1768622100816', 2, 178);
INSERT INTO public.users VALUES (41, 'user_1768622100817', 5, 159);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 48, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

