--
-- PostgreSQL database dump
--

\restrict gq9YO66HZC1sCWsbUdQRyeuOOrs5u0rfhngD4nrbdOgZ8Q6RT9y7BL3d9dPTRjO

-- Dumped from database version 14.23 (Debian 14.23-1.pgdg13+1)
-- Dumped by pg_dump version 14.22

-- Started on 2026-05-26 04:15:32 UTC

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
-- TOC entry 210 (class 1259 OID 16506)
-- Name: ciudad; Type: TABLE; Schema: public; Owner: ulimar
--

CREATE TABLE public.ciudad (
    ciudad_id integer NOT NULL,
    nombre_ciudad character varying(100) NOT NULL,
    codigo_postal character varying(20)
);


ALTER TABLE public.ciudad OWNER TO ulimar;

--
-- TOC entry 209 (class 1259 OID 16505)
-- Name: ciudad_ciudad_id_seq; Type: SEQUENCE; Schema: public; Owner: ulimar
--

CREATE SEQUENCE public.ciudad_ciudad_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.ciudad_ciudad_id_seq OWNER TO ulimar;

--
-- TOC entry 3467 (class 0 OID 0)
-- Dependencies: 209
-- Name: ciudad_ciudad_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: ulimar
--

ALTER SEQUENCE public.ciudad_ciudad_id_seq OWNED BY public.ciudad.ciudad_id;


--
-- TOC entry 224 (class 1259 OID 16657)
-- Name: empleado; Type: TABLE; Schema: public; Owner: ulimar
--

CREATE TABLE public.empleado (
    empleado_id integer NOT NULL,
    usuario_id integer,
    cargo character varying(100),
    departamento character varying(100)
);


ALTER TABLE public.empleado OWNER TO ulimar;

--
-- TOC entry 223 (class 1259 OID 16656)
-- Name: empleado_empleado_id_seq; Type: SEQUENCE; Schema: public; Owner: ulimar
--

CREATE SEQUENCE public.empleado_empleado_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.empleado_empleado_id_seq OWNER TO ulimar;

--
-- TOC entry 3468 (class 0 OID 0)
-- Dependencies: 223
-- Name: empleado_empleado_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: ulimar
--

ALTER SEQUENCE public.empleado_empleado_id_seq OWNED BY public.empleado.empleado_id;


--
-- TOC entry 214 (class 1259 OID 16520)
-- Name: mediocontacto; Type: TABLE; Schema: public; Owner: ulimar
--

CREATE TABLE public.mediocontacto (
    medio_id integer NOT NULL,
    nombre_medio character varying(50) NOT NULL
);


ALTER TABLE public.mediocontacto OWNER TO ulimar;

--
-- TOC entry 213 (class 1259 OID 16519)
-- Name: mediocontacto_medio_id_seq; Type: SEQUENCE; Schema: public; Owner: ulimar
--

CREATE SEQUENCE public.mediocontacto_medio_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.mediocontacto_medio_id_seq OWNER TO ulimar;

--
-- TOC entry 3469 (class 0 OID 0)
-- Dependencies: 213
-- Name: mediocontacto_medio_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: ulimar
--

ALTER SEQUENCE public.mediocontacto_medio_id_seq OWNED BY public.mediocontacto.medio_id;


--
-- TOC entry 220 (class 1259 OID 16593)
-- Name: notificacion; Type: TABLE; Schema: public; Owner: ulimar
--

CREATE TABLE public.notificacion (
    notificacion_id integer NOT NULL,
    usuario_id integer,
    medio_id integer,
    mensaje text,
    fecha_envio timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    estado character varying(20)
);


ALTER TABLE public.notificacion OWNER TO ulimar;

--
-- TOC entry 219 (class 1259 OID 16592)
-- Name: notificacion_notificacion_id_seq; Type: SEQUENCE; Schema: public; Owner: ulimar
--

CREATE SEQUENCE public.notificacion_notificacion_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.notificacion_notificacion_id_seq OWNER TO ulimar;

--
-- TOC entry 3470 (class 0 OID 0)
-- Dependencies: 219
-- Name: notificacion_notificacion_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: ulimar
--

ALTER SEQUENCE public.notificacion_notificacion_id_seq OWNED BY public.notificacion.notificacion_id;


--
-- TOC entry 216 (class 1259 OID 16527)
-- Name: servicio; Type: TABLE; Schema: public; Owner: ulimar
--

CREATE TABLE public.servicio (
    servicio_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    descripcion text,
    estado character varying(20) DEFAULT 'Activo'::character varying
);


ALTER TABLE public.servicio OWNER TO ulimar;

--
-- TOC entry 215 (class 1259 OID 16526)
-- Name: servicio_servicio_id_seq; Type: SEQUENCE; Schema: public; Owner: ulimar
--

CREATE SEQUENCE public.servicio_servicio_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.servicio_servicio_id_seq OWNER TO ulimar;

--
-- TOC entry 3471 (class 0 OID 0)
-- Dependencies: 215
-- Name: servicio_servicio_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: ulimar
--

ALTER SEQUENCE public.servicio_servicio_id_seq OWNED BY public.servicio.servicio_id;


--
-- TOC entry 212 (class 1259 OID 16513)
-- Name: tipousuario; Type: TABLE; Schema: public; Owner: ulimar
--

CREATE TABLE public.tipousuario (
    id_tipo integer NOT NULL,
    nombre_tipo character varying(50) NOT NULL
);


ALTER TABLE public.tipousuario OWNER TO ulimar;

--
-- TOC entry 211 (class 1259 OID 16512)
-- Name: tipousuario_id_tipo_seq; Type: SEQUENCE; Schema: public; Owner: ulimar
--

CREATE SEQUENCE public.tipousuario_id_tipo_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.tipousuario_id_tipo_seq OWNER TO ulimar;

--
-- TOC entry 3472 (class 0 OID 0)
-- Dependencies: 211
-- Name: tipousuario_id_tipo_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: ulimar
--

ALTER SEQUENCE public.tipousuario_id_tipo_seq OWNED BY public.tipousuario.id_tipo;


--
-- TOC entry 218 (class 1259 OID 16570)
-- Name: turno; Type: TABLE; Schema: public; Owner: ulimar
--

CREATE TABLE public.turno (
    turno_id integer NOT NULL,
    fecha date NOT NULL,
    hora_inicio time without time zone NOT NULL,
    hora_fin time without time zone NOT NULL,
    estado character varying(50) DEFAULT 'pendiente'::character varying,
    usuario_id integer,
    servicio_id integer,
    empleado_id integer
);


ALTER TABLE public.turno OWNER TO ulimar;

--
-- TOC entry 217 (class 1259 OID 16569)
-- Name: turno_turno_id_seq; Type: SEQUENCE; Schema: public; Owner: ulimar
--

CREATE SEQUENCE public.turno_turno_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.turno_turno_id_seq OWNER TO ulimar;

--
-- TOC entry 3473 (class 0 OID 0)
-- Dependencies: 217
-- Name: turno_turno_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: ulimar
--

ALTER SEQUENCE public.turno_turno_id_seq OWNED BY public.turno.turno_id;


--
-- TOC entry 222 (class 1259 OID 16633)
-- Name: usuario; Type: TABLE; Schema: public; Owner: ulimar
--

CREATE TABLE public.usuario (
    usuario_id integer NOT NULL,
    nombre character varying(100) NOT NULL,
    apellido character varying(100) NOT NULL,
    condicion text,
    ciudad_id integer,
    id_tipo integer
);


ALTER TABLE public.usuario OWNER TO ulimar;

--
-- TOC entry 221 (class 1259 OID 16632)
-- Name: usuario_usuario_id_seq; Type: SEQUENCE; Schema: public; Owner: ulimar
--

CREATE SEQUENCE public.usuario_usuario_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.usuario_usuario_id_seq OWNER TO ulimar;

--
-- TOC entry 3474 (class 0 OID 0)
-- Dependencies: 221
-- Name: usuario_usuario_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: ulimar
--

ALTER SEQUENCE public.usuario_usuario_id_seq OWNED BY public.usuario.usuario_id;


--
-- TOC entry 3289 (class 2604 OID 16509)
-- Name: ciudad ciudad_id; Type: DEFAULT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.ciudad ALTER COLUMN ciudad_id SET DEFAULT nextval('public.ciudad_ciudad_id_seq'::regclass);


--
-- TOC entry 3299 (class 2604 OID 16660)
-- Name: empleado empleado_id; Type: DEFAULT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.empleado ALTER COLUMN empleado_id SET DEFAULT nextval('public.empleado_empleado_id_seq'::regclass);


--
-- TOC entry 3291 (class 2604 OID 16523)
-- Name: mediocontacto medio_id; Type: DEFAULT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.mediocontacto ALTER COLUMN medio_id SET DEFAULT nextval('public.mediocontacto_medio_id_seq'::regclass);


--
-- TOC entry 3296 (class 2604 OID 16596)
-- Name: notificacion notificacion_id; Type: DEFAULT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.notificacion ALTER COLUMN notificacion_id SET DEFAULT nextval('public.notificacion_notificacion_id_seq'::regclass);


--
-- TOC entry 3292 (class 2604 OID 16530)
-- Name: servicio servicio_id; Type: DEFAULT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.servicio ALTER COLUMN servicio_id SET DEFAULT nextval('public.servicio_servicio_id_seq'::regclass);


--
-- TOC entry 3290 (class 2604 OID 16516)
-- Name: tipousuario id_tipo; Type: DEFAULT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.tipousuario ALTER COLUMN id_tipo SET DEFAULT nextval('public.tipousuario_id_tipo_seq'::regclass);


--
-- TOC entry 3294 (class 2604 OID 16573)
-- Name: turno turno_id; Type: DEFAULT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.turno ALTER COLUMN turno_id SET DEFAULT nextval('public.turno_turno_id_seq'::regclass);


--
-- TOC entry 3298 (class 2604 OID 16636)
-- Name: usuario usuario_id; Type: DEFAULT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.usuario ALTER COLUMN usuario_id SET DEFAULT nextval('public.usuario_usuario_id_seq'::regclass);


--
-- TOC entry 3301 (class 2606 OID 16511)
-- Name: ciudad ciudad_pkey; Type: CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.ciudad
    ADD CONSTRAINT ciudad_pkey PRIMARY KEY (ciudad_id);


--
-- TOC entry 3315 (class 2606 OID 16662)
-- Name: empleado empleado_pkey; Type: CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT empleado_pkey PRIMARY KEY (empleado_id);


--
-- TOC entry 3317 (class 2606 OID 16664)
-- Name: empleado empleado_usuario_id_key; Type: CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT empleado_usuario_id_key UNIQUE (usuario_id);


--
-- TOC entry 3305 (class 2606 OID 16525)
-- Name: mediocontacto mediocontacto_pkey; Type: CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.mediocontacto
    ADD CONSTRAINT mediocontacto_pkey PRIMARY KEY (medio_id);


--
-- TOC entry 3311 (class 2606 OID 16601)
-- Name: notificacion notificacion_pkey; Type: CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.notificacion
    ADD CONSTRAINT notificacion_pkey PRIMARY KEY (notificacion_id);


--
-- TOC entry 3307 (class 2606 OID 16535)
-- Name: servicio servicio_pkey; Type: CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.servicio
    ADD CONSTRAINT servicio_pkey PRIMARY KEY (servicio_id);


--
-- TOC entry 3303 (class 2606 OID 16518)
-- Name: tipousuario tipousuario_pkey; Type: CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.tipousuario
    ADD CONSTRAINT tipousuario_pkey PRIMARY KEY (id_tipo);


--
-- TOC entry 3309 (class 2606 OID 16576)
-- Name: turno turno_pkey; Type: CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.turno
    ADD CONSTRAINT turno_pkey PRIMARY KEY (turno_id);


--
-- TOC entry 3313 (class 2606 OID 16640)
-- Name: usuario usuario_pkey; Type: CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT usuario_pkey PRIMARY KEY (usuario_id);


--
-- TOC entry 3322 (class 2606 OID 16665)
-- Name: empleado fk_empleado_usuario; Type: FK CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.empleado
    ADD CONSTRAINT fk_empleado_usuario FOREIGN KEY (usuario_id) REFERENCES public.usuario(usuario_id) ON DELETE CASCADE;


--
-- TOC entry 3319 (class 2606 OID 16607)
-- Name: notificacion fk_notificacion_medio; Type: FK CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.notificacion
    ADD CONSTRAINT fk_notificacion_medio FOREIGN KEY (medio_id) REFERENCES public.mediocontacto(medio_id);


--
-- TOC entry 3318 (class 2606 OID 16582)
-- Name: turno fk_turno_servicio; Type: FK CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.turno
    ADD CONSTRAINT fk_turno_servicio FOREIGN KEY (servicio_id) REFERENCES public.servicio(servicio_id);


--
-- TOC entry 3320 (class 2606 OID 16641)
-- Name: usuario fk_usuario_ciudad; Type: FK CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT fk_usuario_ciudad FOREIGN KEY (ciudad_id) REFERENCES public.ciudad(ciudad_id);


--
-- TOC entry 3321 (class 2606 OID 16670)
-- Name: usuario fk_usuario_tipo; Type: FK CONSTRAINT; Schema: public; Owner: ulimar
--

ALTER TABLE ONLY public.usuario
    ADD CONSTRAINT fk_usuario_tipo FOREIGN KEY (id_tipo) REFERENCES public.tipousuario(id_tipo);


-- Completed on 2026-05-26 04:15:33 UTC

--
-- PostgreSQL database dump complete
--

\unrestrict gq9YO66HZC1sCWsbUdQRyeuOOrs5u0rfhngD4nrbdOgZ8Q6RT9y7BL3d9dPTRjO

