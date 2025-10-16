--
-- PostgreSQL database dump
--

\restrict DGAf3dKR3ezwjsJhTexi60qtgvakrzSKHjynmvOjpYh9lcFx6cZy4246VmFQisU

-- Dumped from database version 17.6 (Debian 17.6-1.pgdg13+1)
-- Dumped by pg_dump version 17.6

-- Started on 2025-10-16 12:24:02 UTC

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 3536 (class 1262 OID 16389)
-- Name: viveros; Type: DATABASE; Schema: -; Owner: mi_usuario
--

CREATE DATABASE viveros WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'en_US.utf8';


ALTER DATABASE viveros OWNER TO mi_usuario;

\unrestrict DGAf3dKR3ezwjsJhTexi60qtgvakrzSKHjynmvOjpYh9lcFx6cZy4246VmFQisU
\connect viveros
\restrict DGAf3dKR3ezwjsJhTexi60qtgvakrzSKHjynmvOjpYh9lcFx6cZy4246VmFQisU

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 223 (class 1259 OID 16416)
-- Name: almacenaje_zona_producto; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.almacenaje_zona_producto (
    zona_id integer NOT NULL,
    producto_id integer NOT NULL,
    stock integer DEFAULT 0 NOT NULL,
    CONSTRAINT almacenaje_zona_producto_stock_check CHECK ((stock >= 0))
);


ALTER TABLE public.almacenaje_zona_producto OWNER TO mi_usuario;

--
-- TOC entry 230 (class 1259 OID 16481)
-- Name: cliente_plus; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.cliente_plus (
    id integer NOT NULL,
    dni character varying(20) NOT NULL,
    nombre character varying(100) NOT NULL,
    fecha_ingreso date NOT NULL
);


ALTER TABLE public.cliente_plus OWNER TO mi_usuario;

--
-- TOC entry 229 (class 1259 OID 16480)
-- Name: cliente_plus_id_seq; Type: SEQUENCE; Schema: public; Owner: mi_usuario
--

CREATE SEQUENCE public.cliente_plus_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cliente_plus_id_seq OWNER TO mi_usuario;

--
-- TOC entry 3537 (class 0 OID 0)
-- Dependencies: 229
-- Name: cliente_plus_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mi_usuario
--

ALTER SEQUENCE public.cliente_plus_id_seq OWNED BY public.cliente_plus.id;


--
-- TOC entry 225 (class 1259 OID 16434)
-- Name: empleado; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.empleado (
    id integer NOT NULL,
    dni character varying(20) NOT NULL,
    nombre character varying(100) NOT NULL,
    fecha_nacimiento date NOT NULL,
    fecha_ingreso date NOT NULL,
    fecha_fin date,
    CONSTRAINT empleado_check CHECK ((fecha_ingreso > fecha_nacimiento)),
    CONSTRAINT empleado_check1 CHECK ((fecha_ingreso >= (fecha_nacimiento + '18 years'::interval))),
    CONSTRAINT empleado_check2 CHECK (((fecha_fin IS NULL) OR (fecha_fin >= fecha_ingreso)))
);


ALTER TABLE public.empleado OWNER TO mi_usuario;

--
-- TOC entry 224 (class 1259 OID 16433)
-- Name: empleado_id_seq; Type: SEQUENCE; Schema: public; Owner: mi_usuario
--

CREATE SEQUENCE public.empleado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.empleado_id_seq OWNER TO mi_usuario;

--
-- TOC entry 3538 (class 0 OID 0)
-- Dependencies: 224
-- Name: empleado_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mi_usuario
--

ALTER SEQUENCE public.empleado_id_seq OWNED BY public.empleado.id;


--
-- TOC entry 228 (class 1259 OID 16461)
-- Name: empleado_zona_historial; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.empleado_zona_historial (
    id integer NOT NULL,
    empleado_id integer NOT NULL,
    zona_id integer,
    fecha_asignacion date NOT NULL,
    fecha_finalizacion date NOT NULL,
    valoracion_zona integer NOT NULL,
    valoracion_empleado integer NOT NULL,
    CONSTRAINT empleado_zona_historial_check CHECK ((fecha_finalizacion >= fecha_asignacion)),
    CONSTRAINT empleado_zona_historial_valoracion_empleado_check CHECK (((valoracion_empleado >= 1) AND (valoracion_empleado <= 10))),
    CONSTRAINT empleado_zona_historial_valoracion_zona_check CHECK (((valoracion_zona >= 1) AND (valoracion_zona <= 10)))
);


ALTER TABLE public.empleado_zona_historial OWNER TO mi_usuario;

--
-- TOC entry 227 (class 1259 OID 16460)
-- Name: empleado_zona_historial_id_seq; Type: SEQUENCE; Schema: public; Owner: mi_usuario
--

CREATE SEQUENCE public.empleado_zona_historial_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.empleado_zona_historial_id_seq OWNER TO mi_usuario;

--
-- TOC entry 3539 (class 0 OID 0)
-- Dependencies: 227
-- Name: empleado_zona_historial_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mi_usuario
--

ALTER SEQUENCE public.empleado_zona_historial_id_seq OWNED BY public.empleado_zona_historial.id;


--
-- TOC entry 232 (class 1259 OID 16490)
-- Name: pedido; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.pedido (
    id integer NOT NULL,
    cliente_id integer NOT NULL,
    empleado_id integer NOT NULL,
    fecha_pedido date DEFAULT CURRENT_DATE NOT NULL
);


ALTER TABLE public.pedido OWNER TO mi_usuario;

--
-- TOC entry 231 (class 1259 OID 16489)
-- Name: pedido_id_seq; Type: SEQUENCE; Schema: public; Owner: mi_usuario
--

CREATE SEQUENCE public.pedido_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pedido_id_seq OWNER TO mi_usuario;

--
-- TOC entry 3540 (class 0 OID 0)
-- Dependencies: 231
-- Name: pedido_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mi_usuario
--

ALTER SEQUENCE public.pedido_id_seq OWNED BY public.pedido.id;


--
-- TOC entry 233 (class 1259 OID 16507)
-- Name: pedido_producto; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.pedido_producto (
    pedido_id integer NOT NULL,
    producto_id integer NOT NULL,
    cantidad integer NOT NULL,
    precio_unitario numeric(10,2) NOT NULL,
    CONSTRAINT pedido_producto_cantidad_check CHECK ((cantidad > 0)),
    CONSTRAINT pedido_producto_precio_unitario_check CHECK ((precio_unitario >= (0)::numeric))
);


ALTER TABLE public.pedido_producto OWNER TO mi_usuario;

--
-- TOC entry 222 (class 1259 OID 16410)
-- Name: producto; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.producto (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    precio numeric(10,2) NOT NULL
);


ALTER TABLE public.producto OWNER TO mi_usuario;

--
-- TOC entry 221 (class 1259 OID 16409)
-- Name: producto_id_seq; Type: SEQUENCE; Schema: public; Owner: mi_usuario
--

CREATE SEQUENCE public.producto_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.producto_id_seq OWNER TO mi_usuario;

--
-- TOC entry 3541 (class 0 OID 0)
-- Dependencies: 221
-- Name: producto_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mi_usuario
--

ALTER SEQUENCE public.producto_id_seq OWNED BY public.producto.id;


--
-- TOC entry 226 (class 1259 OID 16445)
-- Name: trabaja_empleado_zona; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.trabaja_empleado_zona (
    empleado_id integer NOT NULL,
    zona_id integer NOT NULL,
    fecha_asignacion date NOT NULL
);


ALTER TABLE public.trabaja_empleado_zona OWNER TO mi_usuario;

--
-- TOC entry 218 (class 1259 OID 16391)
-- Name: vivero; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.vivero (
    id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    latitud numeric(9,6) NOT NULL,
    longitud numeric(9,6) NOT NULL
);


ALTER TABLE public.vivero OWNER TO mi_usuario;

--
-- TOC entry 217 (class 1259 OID 16390)
-- Name: vivero_id_seq; Type: SEQUENCE; Schema: public; Owner: mi_usuario
--

CREATE SEQUENCE public.vivero_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vivero_id_seq OWNER TO mi_usuario;

--
-- TOC entry 3542 (class 0 OID 0)
-- Dependencies: 217
-- Name: vivero_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mi_usuario
--

ALTER SEQUENCE public.vivero_id_seq OWNED BY public.vivero.id;


--
-- TOC entry 220 (class 1259 OID 16398)
-- Name: zona; Type: TABLE; Schema: public; Owner: mi_usuario
--

CREATE TABLE public.zona (
    id integer NOT NULL,
    vivero_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    latitud numeric(9,6) NOT NULL,
    longitud numeric(9,6) NOT NULL
);


ALTER TABLE public.zona OWNER TO mi_usuario;

--
-- TOC entry 219 (class 1259 OID 16397)
-- Name: zona_id_seq; Type: SEQUENCE; Schema: public; Owner: mi_usuario
--

CREATE SEQUENCE public.zona_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.zona_id_seq OWNER TO mi_usuario;

--
-- TOC entry 3543 (class 0 OID 0)
-- Dependencies: 219
-- Name: zona_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: mi_usuario
--

ALTER SEQUENCE public.zona_id_seq OWNED BY public.zona.id;


--
-- TOC entry 3322 (class 2604 OID 16484)
-- Name: cliente_plus id; Type: DEFAULT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.cliente_plus ALTER COLUMN id SET DEFAULT nextval('public.cliente_plus_id_seq'::regclass);


--
-- TOC entry 3320 (class 2604 OID 16437)
-- Name: empleado id; Type: DEFAULT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.empleado ALTER COLUMN id SET DEFAULT nextval('public.empleado_id_seq'::regclass);


--
-- TOC entry 3321 (class 2604 OID 16464)
-- Name: empleado_zona_historial id; Type: DEFAULT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.empleado_zona_historial ALTER COLUMN id SET DEFAULT nextval('public.empleado_zona_historial_id_seq'::regclass);


--
-- TOC entry 3323 (class 2604 OID 16493)
-- Name: pedido id; Type: DEFAULT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.pedido ALTER COLUMN id SET DEFAULT nextval('public.pedido_id_seq'::regclass);


--
-- TOC entry 3318 (class 2604 OID 16413)
-- Name: producto id; Type: DEFAULT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.producto ALTER COLUMN id SET DEFAULT nextval('public.producto_id_seq'::regclass);


--
-- TOC entry 3316 (class 2604 OID 16394)
-- Name: vivero id; Type: DEFAULT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.vivero ALTER COLUMN id SET DEFAULT nextval('public.vivero_id_seq'::regclass);


--
-- TOC entry 3317 (class 2604 OID 16401)
-- Name: zona id; Type: DEFAULT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.zona ALTER COLUMN id SET DEFAULT nextval('public.zona_id_seq'::regclass);


--
-- TOC entry 3520 (class 0 OID 16416)
-- Dependencies: 223
-- Data for Name: almacenaje_zona_producto; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--

INSERT INTO public.almacenaje_zona_producto VALUES (31, 11, 50);
INSERT INTO public.almacenaje_zona_producto VALUES (31, 12, 30);
INSERT INTO public.almacenaje_zona_producto VALUES (32, 13, 40);
INSERT INTO public.almacenaje_zona_producto VALUES (32, 14, 25);
INSERT INTO public.almacenaje_zona_producto VALUES (33, 15, 60);
INSERT INTO public.almacenaje_zona_producto VALUES (33, 16, 20);
INSERT INTO public.almacenaje_zona_producto VALUES (34, 17, 35);
INSERT INTO public.almacenaje_zona_producto VALUES (35, 18, 45);
INSERT INTO public.almacenaje_zona_producto VALUES (36, 19, 55);
INSERT INTO public.almacenaje_zona_producto VALUES (37, 20, 15);


--
-- TOC entry 3527 (class 0 OID 16481)
-- Dependencies: 230
-- Data for Name: cliente_plus; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--

INSERT INTO public.cliente_plus VALUES (1, '11111111A', 'Cliente 1', '2019-01-10');
INSERT INTO public.cliente_plus VALUES (2, '22222222B', 'Cliente 2', '2020-02-12');
INSERT INTO public.cliente_plus VALUES (3, '33333333C', 'Cliente 3', '2018-03-15');
INSERT INTO public.cliente_plus VALUES (4, '44444444D', 'Cliente 4', '2021-04-20');
INSERT INTO public.cliente_plus VALUES (5, '55555555E', 'Cliente 5', '2019-05-05');
INSERT INTO public.cliente_plus VALUES (6, '66666666F', 'Cliente 6', '2020-06-10');
INSERT INTO public.cliente_plus VALUES (7, '77777777G', 'Cliente 7', '2018-07-25');
INSERT INTO public.cliente_plus VALUES (8, '88888888H', 'Cliente 8', '2021-08-30');
INSERT INTO public.cliente_plus VALUES (9, '99999999I', 'Cliente 9', '2019-09-12');
INSERT INTO public.cliente_plus VALUES (10, '00000000J', 'Cliente 10', '2020-10-01');


--
-- TOC entry 3522 (class 0 OID 16434)
-- Dependencies: 225
-- Data for Name: empleado; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--

INSERT INTO public.empleado VALUES (11, '12345678A', 'Juan Pérez', '1985-03-15', '2010-01-10', NULL);
INSERT INTO public.empleado VALUES (12, '23456789B', 'Ana Gómez', '1990-07-22', '2012-05-12', NULL);
INSERT INTO public.empleado VALUES (13, '34567890C', 'Luis Torres', '1982-11-05', '2008-09-01', NULL);
INSERT INTO public.empleado VALUES (14, '45678901D', 'María López', '1995-02-18', '2015-03-20', NULL);
INSERT INTO public.empleado VALUES (15, '56789012E', 'Carlos Ruiz', '1988-12-30', '2011-07-15', NULL);
INSERT INTO public.empleado VALUES (16, '67890123F', 'Laura Díaz', '1992-06-10', '2014-08-01', NULL);
INSERT INTO public.empleado VALUES (17, '78901234G', 'Miguel Sánchez', '1980-04-25', '2005-02-10', NULL);
INSERT INTO public.empleado VALUES (18, '89012345H', 'Sofía Morales', '1993-09-12', '2016-06-05', NULL);
INSERT INTO public.empleado VALUES (19, '90123456I', 'Diego Fernández', '1987-01-07', '2010-10-10', NULL);
INSERT INTO public.empleado VALUES (20, '01234567J', 'Lucía Herrera', '1991-05-20', '2013-11-11', NULL);


--
-- TOC entry 3525 (class 0 OID 16461)
-- Dependencies: 228
-- Data for Name: empleado_zona_historial; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--

INSERT INTO public.empleado_zona_historial VALUES (1, 11, 31, '2010-01-10', '2015-01-10', 8, 9);
INSERT INTO public.empleado_zona_historial VALUES (2, 12, 32, '2012-05-12', '2017-05-12', 7, 8);
INSERT INTO public.empleado_zona_historial VALUES (3, 13, 33, '2008-09-01', '2013-09-01', 9, 7);
INSERT INTO public.empleado_zona_historial VALUES (4, 14, 34, '2015-03-20', '2020-03-20', 6, 8);
INSERT INTO public.empleado_zona_historial VALUES (5, 15, 35, '2011-07-15', '2016-07-15', 8, 9);
INSERT INTO public.empleado_zona_historial VALUES (6, 16, 36, '2014-08-01', '2019-08-01', 7, 7);
INSERT INTO public.empleado_zona_historial VALUES (7, 17, 37, '2005-02-10', '2010-02-10', 8, 6);
INSERT INTO public.empleado_zona_historial VALUES (8, 18, 38, '2016-06-05', '2021-06-05', 9, 9);
INSERT INTO public.empleado_zona_historial VALUES (9, 19, 39, '2010-10-10', '2015-10-10', 7, 8);
INSERT INTO public.empleado_zona_historial VALUES (10, 20, 40, '2013-11-11', '2018-11-11', 6, 7);


--
-- TOC entry 3529 (class 0 OID 16490)
-- Dependencies: 232
-- Data for Name: pedido; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--



--
-- TOC entry 3530 (class 0 OID 16507)
-- Dependencies: 233
-- Data for Name: pedido_producto; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--



--
-- TOC entry 3519 (class 0 OID 16410)
-- Dependencies: 222
-- Data for Name: producto; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--

INSERT INTO public.producto VALUES (11, 'Planta A', 10.50);
INSERT INTO public.producto VALUES (12, 'Planta B', 15.75);
INSERT INTO public.producto VALUES (13, 'Planta C', 8.20);
INSERT INTO public.producto VALUES (14, 'Planta D', 12.00);
INSERT INTO public.producto VALUES (15, 'Planta E', 9.50);
INSERT INTO public.producto VALUES (16, 'Planta F', 14.30);
INSERT INTO public.producto VALUES (17, 'Planta G', 7.80);
INSERT INTO public.producto VALUES (18, 'Planta H', 11.25);
INSERT INTO public.producto VALUES (19, 'Planta I', 13.10);
INSERT INTO public.producto VALUES (20, 'Planta J', 6.90);


--
-- TOC entry 3523 (class 0 OID 16445)
-- Dependencies: 226
-- Data for Name: trabaja_empleado_zona; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--

INSERT INTO public.trabaja_empleado_zona VALUES (11, 31, '2010-01-10');
INSERT INTO public.trabaja_empleado_zona VALUES (12, 32, '2012-05-12');
INSERT INTO public.trabaja_empleado_zona VALUES (13, 33, '2008-09-01');
INSERT INTO public.trabaja_empleado_zona VALUES (14, 34, '2015-03-20');
INSERT INTO public.trabaja_empleado_zona VALUES (15, 35, '2011-07-15');
INSERT INTO public.trabaja_empleado_zona VALUES (16, 36, '2014-08-01');
INSERT INTO public.trabaja_empleado_zona VALUES (17, 37, '2005-02-10');
INSERT INTO public.trabaja_empleado_zona VALUES (18, 38, '2016-06-05');
INSERT INTO public.trabaja_empleado_zona VALUES (19, 39, '2010-10-10');
INSERT INTO public.trabaja_empleado_zona VALUES (20, 40, '2013-11-11');


--
-- TOC entry 3515 (class 0 OID 16391)
-- Dependencies: 218
-- Data for Name: vivero; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--

INSERT INTO public.vivero VALUES (21, 'Vivero Central', -34.603722, -58.381592);
INSERT INTO public.vivero VALUES (22, 'Vivero Norte', -34.590000, -58.370000);
INSERT INTO public.vivero VALUES (23, 'Vivero Sur', -34.620000, -58.390000);
INSERT INTO public.vivero VALUES (24, 'Vivero Este', -34.610000, -58.380000);
INSERT INTO public.vivero VALUES (25, 'Vivero Oeste', -34.605000, -58.395000);
INSERT INTO public.vivero VALUES (26, 'Vivero Valle', -34.615000, -58.385000);
INSERT INTO public.vivero VALUES (27, 'Vivero Monte', -34.600000, -58.375000);
INSERT INTO public.vivero VALUES (28, 'Vivero Lago', -34.608000, -58.392000);
INSERT INTO public.vivero VALUES (29, 'Vivero Bosque', -34.612000, -58.378000);
INSERT INTO public.vivero VALUES (30, 'Vivero Prado', -34.607000, -58.382000);


--
-- TOC entry 3517 (class 0 OID 16398)
-- Dependencies: 220
-- Data for Name: zona; Type: TABLE DATA; Schema: public; Owner: mi_usuario
--

INSERT INTO public.zona VALUES (31, 21, 'Zona A', -34.603800, -58.381600);
INSERT INTO public.zona VALUES (32, 21, 'Zona B', -34.603900, -58.381700);
INSERT INTO public.zona VALUES (33, 22, 'Zona C', -34.590100, -58.370100);
INSERT INTO public.zona VALUES (34, 22, 'Zona D', -34.590200, -58.370200);
INSERT INTO public.zona VALUES (35, 23, 'Zona E', -34.620100, -58.390100);
INSERT INTO public.zona VALUES (36, 23, 'Zona F', -34.620200, -58.390200);
INSERT INTO public.zona VALUES (37, 24, 'Zona G', -34.610100, -58.380100);
INSERT INTO public.zona VALUES (38, 25, 'Zona H', -34.605100, -58.395100);
INSERT INTO public.zona VALUES (39, 26, 'Zona I', -34.615100, -58.385100);
INSERT INTO public.zona VALUES (40, 27, 'Zona J', -34.600100, -58.375100);


--
-- TOC entry 3544 (class 0 OID 0)
-- Dependencies: 229
-- Name: cliente_plus_id_seq; Type: SEQUENCE SET; Schema: public; Owner: mi_usuario
--

SELECT pg_catalog.setval('public.cliente_plus_id_seq', 10, true);


--
-- TOC entry 3545 (class 0 OID 0)
-- Dependencies: 224
-- Name: empleado_id_seq; Type: SEQUENCE SET; Schema: public; Owner: mi_usuario
--

SELECT pg_catalog.setval('public.empleado_id_seq', 20, true);


--
-- TOC entry 3546 (class 0 OID 0)
-- Dependencies: 227
-- Name: empleado_zona_historial_id_seq; Type: SEQUENCE SET; Schema: public; Owner: mi_usuario
--

SELECT pg_catalog.setval('public.empleado_zona_historial_id_seq', 10, true);


--
-- TOC entry 3547 (class 0 OID 0)
-- Dependencies: 231
-- Name: pedido_id_seq; Type: SEQUENCE SET; Schema: public; Owner: mi_usuario
--

SELECT pg_catalog.setval('public.pedido_id_seq', 1, false);


--
-- TOC entry 3548 (class 0 OID 0)
-- Dependencies: 221
-- Name: producto_id_seq; Type: SEQUENCE SET; Schema: public; Owner: mi_usuario
--

SELECT pg_catalog.setval('public.producto_id_seq', 20, true);


--
-- TOC entry 3549 (class 0 OID 0)
-- Dependencies: 217
-- Name: vivero_id_seq; Type: SEQUENCE SET; Schema: public; Owner: mi_usuario
--

SELECT pg_catalog.setval('public.vivero_id_seq', 30, true);


--
-- TOC entry 3550 (class 0 OID 0)
-- Dependencies: 219
-- Name: zona_id_seq; Type: SEQUENCE SET; Schema: public; Owner: mi_usuario
--

SELECT pg_catalog.setval('public.zona_id_seq', 40, true);


--
-- TOC entry 3341 (class 2606 OID 16422)
-- Name: almacenaje_zona_producto almacenaje_zona_producto_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.almacenaje_zona_producto
    ADD CONSTRAINT almacenaje_zona_producto_pkey PRIMARY KEY (zona_id, producto_id);


--
-- TOC entry 3351 (class 2606 OID 16488)
-- Name: cliente_plus cliente_plus_dni_key; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.cliente_plus
    ADD CONSTRAINT cliente_plus_dni_key UNIQUE (dni);


--
-- TOC entry 3353 (class 2606 OID 16486)
-- Name: cliente_plus cliente_plus_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.cliente_plus
    ADD CONSTRAINT cliente_plus_pkey PRIMARY KEY (id);


--
-- TOC entry 3343 (class 2606 OID 16444)
-- Name: empleado empleado_dni_key; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT empleado_dni_key UNIQUE (dni);


--
-- TOC entry 3345 (class 2606 OID 16442)
-- Name: empleado empleado_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT empleado_pkey PRIMARY KEY (id);


--
-- TOC entry 3349 (class 2606 OID 16469)
-- Name: empleado_zona_historial empleado_zona_historial_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.empleado_zona_historial
    ADD CONSTRAINT empleado_zona_historial_pkey PRIMARY KEY (id);


--
-- TOC entry 3355 (class 2606 OID 16496)
-- Name: pedido pedido_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_pkey PRIMARY KEY (id);


--
-- TOC entry 3357 (class 2606 OID 16513)
-- Name: pedido_producto pedido_producto_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.pedido_producto
    ADD CONSTRAINT pedido_producto_pkey PRIMARY KEY (pedido_id, producto_id);


--
-- TOC entry 3339 (class 2606 OID 16415)
-- Name: producto producto_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.producto
    ADD CONSTRAINT producto_pkey PRIMARY KEY (id);


--
-- TOC entry 3347 (class 2606 OID 16449)
-- Name: trabaja_empleado_zona trabaja_empleado_zona_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.trabaja_empleado_zona
    ADD CONSTRAINT trabaja_empleado_zona_pkey PRIMARY KEY (empleado_id);


--
-- TOC entry 3335 (class 2606 OID 16396)
-- Name: vivero vivero_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.vivero
    ADD CONSTRAINT vivero_pkey PRIMARY KEY (id);


--
-- TOC entry 3337 (class 2606 OID 16403)
-- Name: zona zona_pkey; Type: CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.zona
    ADD CONSTRAINT zona_pkey PRIMARY KEY (id);


--
-- TOC entry 3359 (class 2606 OID 16428)
-- Name: almacenaje_zona_producto almacenaje_zona_producto_producto_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.almacenaje_zona_producto
    ADD CONSTRAINT almacenaje_zona_producto_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES public.producto(id) ON DELETE CASCADE;


--
-- TOC entry 3360 (class 2606 OID 16423)
-- Name: almacenaje_zona_producto almacenaje_zona_producto_zona_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.almacenaje_zona_producto
    ADD CONSTRAINT almacenaje_zona_producto_zona_id_fkey FOREIGN KEY (zona_id) REFERENCES public.zona(id) ON DELETE CASCADE;


--
-- TOC entry 3363 (class 2606 OID 16470)
-- Name: empleado_zona_historial empleado_zona_historial_empleado_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.empleado_zona_historial
    ADD CONSTRAINT empleado_zona_historial_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES public.empleado(id) ON DELETE CASCADE;


--
-- TOC entry 3364 (class 2606 OID 16475)
-- Name: empleado_zona_historial empleado_zona_historial_zona_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.empleado_zona_historial
    ADD CONSTRAINT empleado_zona_historial_zona_id_fkey FOREIGN KEY (zona_id) REFERENCES public.zona(id) ON DELETE SET NULL;


--
-- TOC entry 3365 (class 2606 OID 16497)
-- Name: pedido pedido_cliente_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.cliente_plus(id) ON DELETE CASCADE;


--
-- TOC entry 3366 (class 2606 OID 16502)
-- Name: pedido pedido_empleado_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.pedido
    ADD CONSTRAINT pedido_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES public.empleado(id) ON DELETE SET NULL;


--
-- TOC entry 3367 (class 2606 OID 16514)
-- Name: pedido_producto pedido_producto_pedido_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.pedido_producto
    ADD CONSTRAINT pedido_producto_pedido_id_fkey FOREIGN KEY (pedido_id) REFERENCES public.pedido(id) ON DELETE CASCADE;


--
-- TOC entry 3368 (class 2606 OID 16519)
-- Name: pedido_producto pedido_producto_producto_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.pedido_producto
    ADD CONSTRAINT pedido_producto_producto_id_fkey FOREIGN KEY (producto_id) REFERENCES public.producto(id) ON DELETE CASCADE;


--
-- TOC entry 3361 (class 2606 OID 16450)
-- Name: trabaja_empleado_zona trabaja_empleado_zona_empleado_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.trabaja_empleado_zona
    ADD CONSTRAINT trabaja_empleado_zona_empleado_id_fkey FOREIGN KEY (empleado_id) REFERENCES public.empleado(id) ON DELETE CASCADE;


--
-- TOC entry 3362 (class 2606 OID 16455)
-- Name: trabaja_empleado_zona trabaja_empleado_zona_zona_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.trabaja_empleado_zona
    ADD CONSTRAINT trabaja_empleado_zona_zona_id_fkey FOREIGN KEY (zona_id) REFERENCES public.zona(id) ON DELETE CASCADE;


--
-- TOC entry 3358 (class 2606 OID 16404)
-- Name: zona zona_vivero_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: mi_usuario
--

ALTER TABLE ONLY public.zona
    ADD CONSTRAINT zona_vivero_id_fkey FOREIGN KEY (vivero_id) REFERENCES public.vivero(id) ON DELETE CASCADE;


-- Completed on 2025-10-16 12:24:02 UTC

--
-- PostgreSQL database dump complete
--

\unrestrict DGAf3dKR3ezwjsJhTexi60qtgvakrzSKHjynmvOjpYh9lcFx6cZy4246VmFQisU

