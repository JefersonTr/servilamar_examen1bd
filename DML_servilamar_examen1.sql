--
-- PostgreSQL database dump
--

\restrict XORKjVh5Uq6aRLTRfgsoM4WgfsNdLdHaefw9NMbHTYiTfdC8H071KdMMslopy2Q

-- Dumped from database version 14.23 (Debian 14.23-1.pgdg13+1)
-- Dumped by pg_dump version 14.22

-- Started on 2026-05-26 04:24:38 UTC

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
-- TOC entry 3452 (class 0 OID 16506)
-- Dependencies: 210
-- Data for Name: ciudad; Type: TABLE DATA; Schema: public; Owner: ulimar
--

COPY public.ciudad (ciudad_id, nombre_ciudad, codigo_postal) FROM stdin;
1	Cali	760001
2	Bogota	110111
3	medellin	050001
4	Barranquilla	128790
5	Cartagena	089453
6	Bucaramanga	928028
7	Ibague	279493
8	Monteria	179291
9	Cartago	027361
10	Tunja	262839
\.


--
-- TOC entry 3454 (class 0 OID 16513)
-- Dependencies: 212
-- Data for Name: tipousuario; Type: TABLE DATA; Schema: public; Owner: ulimar
--

COPY public.tipousuario (id_tipo, nombre_tipo) FROM stdin;
1	Cliente
2	Proveedor
3	Empleado
\.


--
-- TOC entry 3464 (class 0 OID 16633)
-- Dependencies: 222
-- Data for Name: usuario; Type: TABLE DATA; Schema: public; Owner: ulimar
--

COPY public.usuario (usuario_id, nombre, apellido, condicion, ciudad_id, id_tipo) FROM stdin;
1	Carlos	Pérez	Adulto mayor	1	1
2	Ana	Gomez	Emberazo	1	3
3	Luis	Rodriguez	\N	2	2
4	Marta	Sánchez	Silla de ruedas	3	1
5	Kevin	Martínez	\N	1	3
6	Sofía	Castro	Adulto Mayor	2	1
7	Jorge	Ruiz	\N	3	2
8	Elena	Mora	Embarazo	1	1
9	Ricardo	López	\N	2	3
10	Beatriz	Díaz	\N	3	1
\.


--
-- TOC entry 3466 (class 0 OID 16657)
-- Dependencies: 224
-- Data for Name: empleado; Type: TABLE DATA; Schema: public; Owner: ulimar
--

COPY public.empleado (empleado_id, usuario_id, cargo, departamento) FROM stdin;
4	1	Recepcionista	Entradas
5	2	Asistente	Ventas
6	3	Supervisor	Operaciones
11	10	Recepcionista	Entradas
12	9	Asistente	Ventas
13	5	Supervisor	Operaciones
14	4	Técnico	Mantenimiento
15	6	Seguridad	Prevención
16	7	Cajero	Tesorería
17	8	Auxiliar	Limpieza
\.


--
-- TOC entry 3456 (class 0 OID 16520)
-- Dependencies: 214
-- Data for Name: mediocontacto; Type: TABLE DATA; Schema: public; Owner: ulimar
--

COPY public.mediocontacto (medio_id, nombre_medio) FROM stdin;
1	Email
2	WhatsApp
3	SMS
4	Telefono
\.


--
-- TOC entry 3462 (class 0 OID 16593)
-- Dependencies: 220
-- Data for Name: notificacion; Type: TABLE DATA; Schema: public; Owner: ulimar
--

COPY public.notificacion (notificacion_id, usuario_id, medio_id, mensaje, fecha_envio, estado) FROM stdin;
1	1	1	Turno confirmado para el 01/11 a las 08:00. Enviado a carlos@email.com	2026-05-23 23:38:35.071027	Enviado
2	1	2	Turno confirmado para el 01/11 a las 08:00. Enviado a +573001112233	2026-05-23 23:38:35.071027	Leído
3	2	3	Su turno en Consultoría está listo. SMS enviado al +573104445566	2026-05-23 23:38:35.071027	Enviado
4	1	1	Su turno ha sido asignado	2026-05-24 00:13:17.419536	Enviado
5	2	2	Recordatorio de turno en 10 min	2026-05-24 00:13:17.419536	Leído
6	3	3	Turno cancelado por falta de personal	2026-05-24 00:13:17.419536	Fallido
7	4	1	Bienvenido a Servilimar	2026-05-24 00:13:17.419536	Enviado
8	5	2	Su turno es el #5	2026-05-24 00:13:17.419536	Leído
9	6	3	Por favor acérquese a la caja 2	2026-05-24 00:13:17.419536	Enviado
10	7	1	Encuesta de satisfacción	2026-05-24 00:13:17.419536	Enviado
\.


--
-- TOC entry 3458 (class 0 OID 16527)
-- Dependencies: 216
-- Data for Name: servicio; Type: TABLE DATA; Schema: public; Owner: ulimar
--

COPY public.servicio (servicio_id, nombre, descripcion, estado) FROM stdin;
1	Despacho	Envio de mercancia pesada	Activo
2	Atención al cliente	Consultas generales	Activo
3	Consultoria	Asesoria técnica especializada	Activo
4	Recepción	Recibo de articulos y documentos	Activo
5	Caja Rápida	Pagos menores a 5 artículos	Activo
6	Devoluciones	Trámite de garantía	Activo
7	Créditos	Apertura de cuentas	Activo
8	Soporte Técnico	Reparación de equipos	Activo
9	Información	Guía al visitante	Activo
10	Entrega Pedidos	Recogida de compras online	Activo
\.


--
-- TOC entry 3460 (class 0 OID 16570)
-- Dependencies: 218
-- Data for Name: turno; Type: TABLE DATA; Schema: public; Owner: ulimar
--

COPY public.turno (turno_id, fecha, hora_inicio, hora_fin, estado, usuario_id, servicio_id, empleado_id) FROM stdin;
1	2026-05-23	08:00:00	08:30:00	Finalizado	1	2	3
2	2026-05-23	08:30:00	09:00:00	Finalizado	2	1	3
3	2026-05-23	09:00:00	09:30:00	En Curso	3	3	1
4	2026-05-23	09:30:00	10:00:00	Pendiente	4	4	2
5	2026-05-23	10:00:00	10:30:00	Pendiente	5	5	4
6	2026-05-23	10:30:00	11:00:00	Pendiente	6	6	5
7	2026-05-23	11:00:00	11:30:00	Cancelado	7	7	6
8	2026-05-23	11:30:00	12:00:00	Pendiente	8	8	7
9	2026-05-23	12:00:00	12:30:00	Pendiente	9	9	8
10	2026-05-23	12:30:00	13:00:00	Pendiente	10	10	9
\.


--
-- TOC entry 3472 (class 0 OID 0)
-- Dependencies: 209
-- Name: ciudad_ciudad_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ulimar
--

SELECT pg_catalog.setval('public.ciudad_ciudad_id_seq', 10, true);


--
-- TOC entry 3473 (class 0 OID 0)
-- Dependencies: 223
-- Name: empleado_empleado_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ulimar
--

SELECT pg_catalog.setval('public.empleado_empleado_id_seq', 17, true);


--
-- TOC entry 3474 (class 0 OID 0)
-- Dependencies: 213
-- Name: mediocontacto_medio_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ulimar
--

SELECT pg_catalog.setval('public.mediocontacto_medio_id_seq', 4, true);


--
-- TOC entry 3475 (class 0 OID 0)
-- Dependencies: 219
-- Name: notificacion_notificacion_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ulimar
--

SELECT pg_catalog.setval('public.notificacion_notificacion_id_seq', 13, true);


--
-- TOC entry 3476 (class 0 OID 0)
-- Dependencies: 215
-- Name: servicio_servicio_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ulimar
--

SELECT pg_catalog.setval('public.servicio_servicio_id_seq', 10, true);


--
-- TOC entry 3477 (class 0 OID 0)
-- Dependencies: 211
-- Name: tipousuario_id_tipo_seq; Type: SEQUENCE SET; Schema: public; Owner: ulimar
--

SELECT pg_catalog.setval('public.tipousuario_id_tipo_seq', 3, true);


--
-- TOC entry 3478 (class 0 OID 0)
-- Dependencies: 217
-- Name: turno_turno_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ulimar
--

SELECT pg_catalog.setval('public.turno_turno_id_seq', 10, true);


--
-- TOC entry 3479 (class 0 OID 0)
-- Dependencies: 221
-- Name: usuario_usuario_id_seq; Type: SEQUENCE SET; Schema: public; Owner: ulimar
--

SELECT pg_catalog.setval('public.usuario_usuario_id_seq', 10, true);


-- Completed on 2026-05-26 04:24:38 UTC

--
-- PostgreSQL database dump complete
--

\unrestrict XORKjVh5Uq6aRLTRfgsoM4WgfsNdLdHaefw9NMbHTYiTfdC8H071KdMMslopy2Q

