-- DATOS DE PRUEBA. No son viajes registrados en RíoRutas.
-- No ejecutar en producción. Solo sirve si faltan filas para ensayar T07.
-- Tablas supuestas por ml/exportar.sql: ruta, embarcacion y viaje.
-- Si viaje no tiene sentido o temporada, aplicar antes ml/migracion_sentido_temporada.sql.
START TRANSACTION;

INSERT INTO embarcacion (tipo)
SELECT 'lancha' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM embarcacion WHERE tipo = 'lancha');
INSERT INTO embarcacion (tipo)
SELECT 'rapido' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM embarcacion WHERE tipo = 'rapido');
INSERT INTO embarcacion (tipo)
SELECT 'ferry' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM embarcacion WHERE tipo = 'ferry');

INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Caballococha', 'Iquitos', 310 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Caballococha' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Caballococha', 'Pevas', 160 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Caballococha' AND destino = 'Pevas');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Caballococha', 'Santa Rosa', 130 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Caballococha' AND destino = 'Santa Rosa');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Contamana', 'Iquitos', 680 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Contamana' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Contamana', 'Pucallpa', 450 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Contamana' AND destino = 'Pucallpa');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Contamana', 'Requena', 500 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Contamana' AND destino = 'Requena');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Indiana', 'Iquitos', 48 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Indiana' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Caballococha', 310 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Caballococha');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Contamana', 680 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Contamana');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Indiana', 48 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Indiana');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Jenaro Herrera', 220 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Jenaro Herrera');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Lagunas', 320 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Lagunas');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Mazán', 38 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Mazán');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Nauta', 113 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Nauta');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Pevas', 155 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Pevas');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Pucallpa', 1120 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Pucallpa');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Requena', 180 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Requena');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'San Lorenzo', 270 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'San Lorenzo');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Santa Rosa', 240 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Santa Rosa');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Tamshiyacu', 32 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Tamshiyacu');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Iquitos', 'Yurimaguas', 530 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Iquitos' AND destino = 'Yurimaguas');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Jenaro Herrera', 'Iquitos', 220 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Jenaro Herrera' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Lagunas', 'Iquitos', 320 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Lagunas' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Lagunas', 'Yurimaguas', 210 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Lagunas' AND destino = 'Yurimaguas');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Mazán', 'Iquitos', 38 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Mazán' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Nauta', 'Iquitos', 113 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Nauta' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Nauta', 'Requena', 95 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Nauta' AND destino = 'Requena');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Pevas', 'Caballococha', 160 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Pevas' AND destino = 'Caballococha');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Pevas', 'Iquitos', 155 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Pevas' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Pucallpa', 'Contamana', 450 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Pucallpa' AND destino = 'Contamana');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Pucallpa', 'Iquitos', 1120 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Pucallpa' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Requena', 'Contamana', 500 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Requena' AND destino = 'Contamana');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Requena', 'Iquitos', 180 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Requena' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Requena', 'Nauta', 95 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Requena' AND destino = 'Nauta');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'San Lorenzo', 'Iquitos', 270 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'San Lorenzo' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Santa Rosa', 'Caballococha', 130 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Santa Rosa' AND destino = 'Caballococha');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Santa Rosa', 'Iquitos', 240 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Santa Rosa' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Tamshiyacu', 'Iquitos', 32 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Tamshiyacu' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Yurimaguas', 'Iquitos', 530 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Yurimaguas' AND destino = 'Iquitos');
INSERT INTO ruta (origen, destino, distancia_km)
SELECT 'Yurimaguas', 'Lagunas', 210 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ruta WHERE origen = 'Yurimaguas' AND destino = 'Lagunas');

INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-01-05 06:00:00', DATE_ADD('2023-01-05 06:00:00', INTERVAL 682 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-01-06 06:00:00', DATE_ADD('2023-01-06 06:00:00', INTERVAL 823 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-01-07 06:00:00', DATE_ADD('2023-01-07 06:00:00', INTERVAL 1111 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-01-08 06:00:00', DATE_ADD('2023-01-08 06:00:00', INTERVAL 1259 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-01-09 06:00:00', DATE_ADD('2023-01-09 06:00:00', INTERVAL 295 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-01-10 06:00:00', DATE_ADD('2023-01-10 06:00:00', INTERVAL 334 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-01-11 06:00:00', DATE_ADD('2023-01-11 06:00:00', INTERVAL 490 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-01-12 06:00:00', DATE_ADD('2023-01-12 06:00:00', INTERVAL 521 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-01-13 06:00:00', DATE_ADD('2023-01-13 06:00:00', INTERVAL 323 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-01-14 06:00:00', DATE_ADD('2023-01-14 06:00:00', INTERVAL 396 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-01-15 06:00:00', DATE_ADD('2023-01-15 06:00:00', INTERVAL 536 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-01-16 06:00:00', DATE_ADD('2023-01-16 06:00:00', INTERVAL 610 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-01-17 06:00:00', DATE_ADD('2023-01-17 06:00:00', INTERVAL 707 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-01-18 06:00:00', DATE_ADD('2023-01-18 06:00:00', INTERVAL 834 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-01-19 06:00:00', DATE_ADD('2023-01-19 06:00:00', INTERVAL 1079 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-01-20 06:00:00', DATE_ADD('2023-01-20 06:00:00', INTERVAL 1165 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-01-21 06:00:00', DATE_ADD('2023-01-21 06:00:00', INTERVAL 299 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-01-22 06:00:00', DATE_ADD('2023-01-22 06:00:00', INTERVAL 379 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-01-23 06:00:00', DATE_ADD('2023-01-23 06:00:00', INTERVAL 483 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-01-24 06:00:00', DATE_ADD('2023-01-24 06:00:00', INTERVAL 524 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-01-25 06:00:00', DATE_ADD('2023-01-25 06:00:00', INTERVAL 334 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-01-26 06:00:00', DATE_ADD('2023-01-26 06:00:00', INTERVAL 368 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-01-27 06:00:00', DATE_ADD('2023-01-27 06:00:00', INTERVAL 523 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-01-28 06:00:00', DATE_ADD('2023-01-28 06:00:00', INTERVAL 592 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Nauta' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-01-29 06:00:00', DATE_ADD('2023-01-29 06:00:00', INTERVAL 202 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-01-30 06:00:00', DATE_ADD('2023-01-30 06:00:00', INTERVAL 232 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-01-31 06:00:00', DATE_ADD('2023-01-31 06:00:00', INTERVAL 322 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-02-01 06:00:00', DATE_ADD('2023-02-01 06:00:00', INTERVAL 349 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-02-02 06:00:00', DATE_ADD('2023-02-02 06:00:00', INTERVAL 87 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-02-03 06:00:00', DATE_ADD('2023-02-03 06:00:00', INTERVAL 97 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-02-04 06:00:00', DATE_ADD('2023-02-04 06:00:00', INTERVAL 140 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-02-05 06:00:00', DATE_ADD('2023-02-05 06:00:00', INTERVAL 139 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-02-06 06:00:00', DATE_ADD('2023-02-06 06:00:00', INTERVAL 82 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-02-07 06:00:00', DATE_ADD('2023-02-07 06:00:00', INTERVAL 109 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-02-08 06:00:00', DATE_ADD('2023-02-08 06:00:00', INTERVAL 144 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-02-09 06:00:00', DATE_ADD('2023-02-09 06:00:00', INTERVAL 170 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Tamshiyacu'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-02-10 06:00:00', DATE_ADD('2023-02-10 06:00:00', INTERVAL 200 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-02-11 06:00:00', DATE_ADD('2023-02-11 06:00:00', INTERVAL 222 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-02-12 06:00:00', DATE_ADD('2023-02-12 06:00:00', INTERVAL 328 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-02-13 06:00:00', DATE_ADD('2023-02-13 06:00:00', INTERVAL 330 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-02-14 06:00:00', DATE_ADD('2023-02-14 06:00:00', INTERVAL 83 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-02-15 06:00:00', DATE_ADD('2023-02-15 06:00:00', INTERVAL 100 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-02-16 06:00:00', DATE_ADD('2023-02-16 06:00:00', INTERVAL 137 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-02-17 06:00:00', DATE_ADD('2023-02-17 06:00:00', INTERVAL 155 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-02-18 06:00:00', DATE_ADD('2023-02-18 06:00:00', INTERVAL 95 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-02-19 06:00:00', DATE_ADD('2023-02-19 06:00:00', INTERVAL 113 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-02-20 06:00:00', DATE_ADD('2023-02-20 06:00:00', INTERVAL 155 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-02-21 06:00:00', DATE_ADD('2023-02-21 06:00:00', INTERVAL 167 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Tamshiyacu' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-02-22 06:00:00', DATE_ADD('2023-02-22 06:00:00', INTERVAL 283 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-02-23 06:00:00', DATE_ADD('2023-02-23 06:00:00', INTERVAL 341 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-02-24 06:00:00', DATE_ADD('2023-02-24 06:00:00', INTERVAL 464 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-02-25 06:00:00', DATE_ADD('2023-02-25 06:00:00', INTERVAL 530 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-02-26 06:00:00', DATE_ADD('2023-02-26 06:00:00', INTERVAL 124 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-02-27 06:00:00', DATE_ADD('2023-02-27 06:00:00', INTERVAL 168 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-02-28 06:00:00', DATE_ADD('2023-02-28 06:00:00', INTERVAL 197 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-03-01 06:00:00', DATE_ADD('2023-03-01 06:00:00', INTERVAL 213 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-03-02 06:00:00', DATE_ADD('2023-03-02 06:00:00', INTERVAL 143 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-03-03 06:00:00', DATE_ADD('2023-03-03 06:00:00', INTERVAL 178 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-03-04 06:00:00', DATE_ADD('2023-03-04 06:00:00', INTERVAL 230 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-03-05 06:00:00', DATE_ADD('2023-03-05 06:00:00', INTERVAL 256 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Indiana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-03-06 06:00:00', DATE_ADD('2023-03-06 06:00:00', INTERVAL 310 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-03-07 06:00:00', DATE_ADD('2023-03-07 06:00:00', INTERVAL 351 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-03-08 06:00:00', DATE_ADD('2023-03-08 06:00:00', INTERVAL 444 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-03-09 06:00:00', DATE_ADD('2023-03-09 06:00:00', INTERVAL 506 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-03-10 06:00:00', DATE_ADD('2023-03-10 06:00:00', INTERVAL 131 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-03-11 06:00:00', DATE_ADD('2023-03-11 06:00:00', INTERVAL 142 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-03-12 06:00:00', DATE_ADD('2023-03-12 06:00:00', INTERVAL 205 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-03-13 06:00:00', DATE_ADD('2023-03-13 06:00:00', INTERVAL 226 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-03-14 06:00:00', DATE_ADD('2023-03-14 06:00:00', INTERVAL 136 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-03-15 06:00:00', DATE_ADD('2023-03-15 06:00:00', INTERVAL 173 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-03-16 06:00:00', DATE_ADD('2023-03-16 06:00:00', INTERVAL 231 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-03-17 06:00:00', DATE_ADD('2023-03-17 06:00:00', INTERVAL 272 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Indiana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-03-18 06:00:00', DATE_ADD('2023-03-18 06:00:00', INTERVAL 237 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-03-19 06:00:00', DATE_ADD('2023-03-19 06:00:00', INTERVAL 271 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-03-20 06:00:00', DATE_ADD('2023-03-20 06:00:00', INTERVAL 366 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-03-21 06:00:00', DATE_ADD('2023-03-21 06:00:00', INTERVAL 395 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-03-22 06:00:00', DATE_ADD('2023-03-22 06:00:00', INTERVAL 104 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-03-23 06:00:00', DATE_ADD('2023-03-23 06:00:00', INTERVAL 118 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-03-24 06:00:00', DATE_ADD('2023-03-24 06:00:00', INTERVAL 161 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-03-25 06:00:00', DATE_ADD('2023-03-25 06:00:00', INTERVAL 183 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-03-26 06:00:00', DATE_ADD('2023-03-26 06:00:00', INTERVAL 106 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-03-27 06:00:00', DATE_ADD('2023-03-27 06:00:00', INTERVAL 131 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-03-28 06:00:00', DATE_ADD('2023-03-28 06:00:00', INTERVAL 164 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-03-29 06:00:00', DATE_ADD('2023-03-29 06:00:00', INTERVAL 185 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Mazán'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-03-30 06:00:00', DATE_ADD('2023-03-30 06:00:00', INTERVAL 225 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-03-31 06:00:00', DATE_ADD('2023-03-31 06:00:00', INTERVAL 284 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-04-01 06:00:00', DATE_ADD('2023-04-01 06:00:00', INTERVAL 395 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-04-02 06:00:00', DATE_ADD('2023-04-02 06:00:00', INTERVAL 410 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-04-03 06:00:00', DATE_ADD('2023-04-03 06:00:00', INTERVAL 101 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-04-04 06:00:00', DATE_ADD('2023-04-04 06:00:00', INTERVAL 121 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-04-05 06:00:00', DATE_ADD('2023-04-05 06:00:00', INTERVAL 170 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-04-06 06:00:00', DATE_ADD('2023-04-06 06:00:00', INTERVAL 184 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-04-07 06:00:00', DATE_ADD('2023-04-07 06:00:00', INTERVAL 111 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-04-08 06:00:00', DATE_ADD('2023-04-08 06:00:00', INTERVAL 127 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-04-09 06:00:00', DATE_ADD('2023-04-09 06:00:00', INTERVAL 185 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-04-10 06:00:00', DATE_ADD('2023-04-10 06:00:00', INTERVAL 198 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Mazán' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-04-11 06:00:00', DATE_ADD('2023-04-11 06:00:00', INTERVAL 993 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-04-12 06:00:00', DATE_ADD('2023-04-12 06:00:00', INTERVAL 1137 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-04-13 06:00:00', DATE_ADD('2023-04-13 06:00:00', INTERVAL 1666 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-04-14 06:00:00', DATE_ADD('2023-04-14 06:00:00', INTERVAL 1647 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-04-15 06:00:00', DATE_ADD('2023-04-15 06:00:00', INTERVAL 436 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-04-16 06:00:00', DATE_ADD('2023-04-16 06:00:00', INTERVAL 494 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-04-17 06:00:00', DATE_ADD('2023-04-17 06:00:00', INTERVAL 646 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-04-18 06:00:00', DATE_ADD('2023-04-18 06:00:00', INTERVAL 686 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-04-19 06:00:00', DATE_ADD('2023-04-19 06:00:00', INTERVAL 444 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-04-20 06:00:00', DATE_ADD('2023-04-20 06:00:00', INTERVAL 575 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-04-21 06:00:00', DATE_ADD('2023-04-21 06:00:00', INTERVAL 754 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-04-22 06:00:00', DATE_ADD('2023-04-22 06:00:00', INTERVAL 820 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-04-23 06:00:00', DATE_ADD('2023-04-23 06:00:00', INTERVAL 841 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-04-24 06:00:00', DATE_ADD('2023-04-24 06:00:00', INTERVAL 1175 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-04-25 06:00:00', DATE_ADD('2023-04-25 06:00:00', INTERVAL 1570 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-04-26 06:00:00', DATE_ADD('2023-04-26 06:00:00', INTERVAL 1633 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-04-27 06:00:00', DATE_ADD('2023-04-27 06:00:00', INTERVAL 395 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-04-28 06:00:00', DATE_ADD('2023-04-28 06:00:00', INTERVAL 491 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-04-29 06:00:00', DATE_ADD('2023-04-29 06:00:00', INTERVAL 713 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-04-30 06:00:00', DATE_ADD('2023-04-30 06:00:00', INTERVAL 689 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-05-01 06:00:00', DATE_ADD('2023-05-01 06:00:00', INTERVAL 439 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-05-02 06:00:00', DATE_ADD('2023-05-02 06:00:00', INTERVAL 574 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-05-03 06:00:00', DATE_ADD('2023-05-03 06:00:00', INTERVAL 713 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-05-04 06:00:00', DATE_ADD('2023-05-04 06:00:00', INTERVAL 782 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pevas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-05-05 06:00:00', DATE_ADD('2023-05-05 06:00:00', INTERVAL 1891 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-05-06 06:00:00', DATE_ADD('2023-05-06 06:00:00', INTERVAL 2149 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-05-07 06:00:00', DATE_ADD('2023-05-07 06:00:00', INTERVAL 3094 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-05-08 06:00:00', DATE_ADD('2023-05-08 06:00:00', INTERVAL 3166 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-05-09 06:00:00', DATE_ADD('2023-05-09 06:00:00', INTERVAL 845 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-05-10 06:00:00', DATE_ADD('2023-05-10 06:00:00', INTERVAL 983 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-05-11 06:00:00', DATE_ADD('2023-05-11 06:00:00', INTERVAL 1459 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-05-12 06:00:00', DATE_ADD('2023-05-12 06:00:00', INTERVAL 1464 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-05-13 06:00:00', DATE_ADD('2023-05-13 06:00:00', INTERVAL 949 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-05-14 06:00:00', DATE_ADD('2023-05-14 06:00:00', INTERVAL 1018 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-05-15 06:00:00', DATE_ADD('2023-05-15 06:00:00', INTERVAL 1447 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-05-16 06:00:00', DATE_ADD('2023-05-16 06:00:00', INTERVAL 1613 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-05-17 06:00:00', DATE_ADD('2023-05-17 06:00:00', INTERVAL 2030 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-05-18 06:00:00', DATE_ADD('2023-05-18 06:00:00', INTERVAL 2104 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-05-19 06:00:00', DATE_ADD('2023-05-19 06:00:00', INTERVAL 3200 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-05-20 06:00:00', DATE_ADD('2023-05-20 06:00:00', INTERVAL 3437 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-05-21 06:00:00', DATE_ADD('2023-05-21 06:00:00', INTERVAL 869 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-05-22 06:00:00', DATE_ADD('2023-05-22 06:00:00', INTERVAL 1015 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-05-23 06:00:00', DATE_ADD('2023-05-23 06:00:00', INTERVAL 1326 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-05-24 06:00:00', DATE_ADD('2023-05-24 06:00:00', INTERVAL 1412 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-05-25 06:00:00', DATE_ADD('2023-05-25 06:00:00', INTERVAL 844 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-05-26 06:00:00', DATE_ADD('2023-05-26 06:00:00', INTERVAL 1091 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-05-27 06:00:00', DATE_ADD('2023-05-27 06:00:00', INTERVAL 1442 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-05-28 06:00:00', DATE_ADD('2023-05-28 06:00:00', INTERVAL 1735 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-05-29 06:00:00', DATE_ADD('2023-05-29 06:00:00', INTERVAL 1417 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-05-30 06:00:00', DATE_ADD('2023-05-30 06:00:00', INTERVAL 1788 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-05-31 06:00:00', DATE_ADD('2023-05-31 06:00:00', INTERVAL 2204 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-06-01 06:00:00', DATE_ADD('2023-06-01 06:00:00', INTERVAL 2546 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-06-02 06:00:00', DATE_ADD('2023-06-02 06:00:00', INTERVAL 637 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-06-03 06:00:00', DATE_ADD('2023-06-03 06:00:00', INTERVAL 790 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-06-04 06:00:00', DATE_ADD('2023-06-04 06:00:00', INTERVAL 1091 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-06-05 06:00:00', DATE_ADD('2023-06-05 06:00:00', INTERVAL 1117 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-06-06 06:00:00', DATE_ADD('2023-06-06 06:00:00', INTERVAL 658 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-06-07 06:00:00', DATE_ADD('2023-06-07 06:00:00', INTERVAL 854 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-06-08 06:00:00', DATE_ADD('2023-06-08 06:00:00', INTERVAL 1153 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-06-09 06:00:00', DATE_ADD('2023-06-09 06:00:00', INTERVAL 1258 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-06-10 06:00:00', DATE_ADD('2023-06-10 06:00:00', INTERVAL 1412 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-06-11 06:00:00', DATE_ADD('2023-06-11 06:00:00', INTERVAL 1852 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-06-12 06:00:00', DATE_ADD('2023-06-12 06:00:00', INTERVAL 2381 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-06-13 06:00:00', DATE_ADD('2023-06-13 06:00:00', INTERVAL 2674 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-06-14 06:00:00', DATE_ADD('2023-06-14 06:00:00', INTERVAL 665 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-06-15 06:00:00', DATE_ADD('2023-06-15 06:00:00', INTERVAL 782 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-06-16 06:00:00', DATE_ADD('2023-06-16 06:00:00', INTERVAL 1037 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-06-17 06:00:00', DATE_ADD('2023-06-17 06:00:00', INTERVAL 1228 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-06-18 06:00:00', DATE_ADD('2023-06-18 06:00:00', INTERVAL 700 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-06-19 06:00:00', DATE_ADD('2023-06-19 06:00:00', INTERVAL 826 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-06-20 06:00:00', DATE_ADD('2023-06-20 06:00:00', INTERVAL 1132 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-06-21 06:00:00', DATE_ADD('2023-06-21 06:00:00', INTERVAL 1313 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-06-22 06:00:00', DATE_ADD('2023-06-22 06:00:00', INTERVAL 1099 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-06-23 06:00:00', DATE_ADD('2023-06-23 06:00:00', INTERVAL 1353 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-06-24 06:00:00', DATE_ADD('2023-06-24 06:00:00', INTERVAL 1874 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-06-25 06:00:00', DATE_ADD('2023-06-25 06:00:00', INTERVAL 1899 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-06-26 06:00:00', DATE_ADD('2023-06-26 06:00:00', INTERVAL 436 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-06-27 06:00:00', DATE_ADD('2023-06-27 06:00:00', INTERVAL 578 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-06-28 06:00:00', DATE_ADD('2023-06-28 06:00:00', INTERVAL 776 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-06-29 06:00:00', DATE_ADD('2023-06-29 06:00:00', INTERVAL 817 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-06-30 06:00:00', DATE_ADD('2023-06-30 06:00:00', INTERVAL 539 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-07-01 06:00:00', DATE_ADD('2023-07-01 06:00:00', INTERVAL 645 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-07-02 06:00:00', DATE_ADD('2023-07-02 06:00:00', INTERVAL 807 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-07-03 06:00:00', DATE_ADD('2023-07-03 06:00:00', INTERVAL 945 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-07-04 06:00:00', DATE_ADD('2023-07-04 06:00:00', INTERVAL 1084 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-07-05 06:00:00', DATE_ADD('2023-07-05 06:00:00', INTERVAL 1234 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-07-06 06:00:00', DATE_ADD('2023-07-06 06:00:00', INTERVAL 1815 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-07-07 06:00:00', DATE_ADD('2023-07-07 06:00:00', INTERVAL 1940 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-07-08 06:00:00', DATE_ADD('2023-07-08 06:00:00', INTERVAL 456 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-07-09 06:00:00', DATE_ADD('2023-07-09 06:00:00', INTERVAL 584 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-07-10 06:00:00', DATE_ADD('2023-07-10 06:00:00', INTERVAL 785 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-07-11 06:00:00', DATE_ADD('2023-07-11 06:00:00', INTERVAL 818 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-07-12 06:00:00', DATE_ADD('2023-07-12 06:00:00', INTERVAL 529 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-07-13 06:00:00', DATE_ADD('2023-07-13 06:00:00', INTERVAL 656 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-07-14 06:00:00', DATE_ADD('2023-07-14 06:00:00', INTERVAL 818 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-07-15 06:00:00', DATE_ADD('2023-07-15 06:00:00', INTERVAL 939 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-07-16 06:00:00', DATE_ADD('2023-07-16 06:00:00', INTERVAL 1336 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-07-17 06:00:00', DATE_ADD('2023-07-17 06:00:00', INTERVAL 1780 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-07-18 06:00:00', DATE_ADD('2023-07-18 06:00:00', INTERVAL 1991 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-07-19 06:00:00', DATE_ADD('2023-07-19 06:00:00', INTERVAL 2450 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-07-20 06:00:00', DATE_ADD('2023-07-20 06:00:00', INTERVAL 569 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-07-21 06:00:00', DATE_ADD('2023-07-21 06:00:00', INTERVAL 695 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-07-22 06:00:00', DATE_ADD('2023-07-22 06:00:00', INTERVAL 1019 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-07-23 06:00:00', DATE_ADD('2023-07-23 06:00:00', INTERVAL 1025 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-07-24 06:00:00', DATE_ADD('2023-07-24 06:00:00', INTERVAL 698 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-07-25 06:00:00', DATE_ADD('2023-07-25 06:00:00', INTERVAL 752 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-07-26 06:00:00', DATE_ADD('2023-07-26 06:00:00', INTERVAL 1049 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-07-27 06:00:00', DATE_ADD('2023-07-27 06:00:00', INTERVAL 1103 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Jenaro Herrera'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-07-28 06:00:00', DATE_ADD('2023-07-28 06:00:00', INTERVAL 1295 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-07-29 06:00:00', DATE_ADD('2023-07-29 06:00:00', INTERVAL 1620 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-07-30 06:00:00', DATE_ADD('2023-07-30 06:00:00', INTERVAL 2146 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-07-31 06:00:00', DATE_ADD('2023-07-31 06:00:00', INTERVAL 2398 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-08-01 06:00:00', DATE_ADD('2023-08-01 06:00:00', INTERVAL 522 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-08-02 06:00:00', DATE_ADD('2023-08-02 06:00:00', INTERVAL 761 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-08-03 06:00:00', DATE_ADD('2023-08-03 06:00:00', INTERVAL 932 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-08-04 06:00:00', DATE_ADD('2023-08-04 06:00:00', INTERVAL 1106 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-08-05 06:00:00', DATE_ADD('2023-08-05 06:00:00', INTERVAL 606 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-08-06 06:00:00', DATE_ADD('2023-08-06 06:00:00', INTERVAL 778 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-08-07 06:00:00', DATE_ADD('2023-08-07 06:00:00', INTERVAL 1180 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-08-08 06:00:00', DATE_ADD('2023-08-08 06:00:00', INTERVAL 1084 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Jenaro Herrera' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-08-09 06:00:00', DATE_ADD('2023-08-09 06:00:00', INTERVAL 3851 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-08-10 06:00:00', DATE_ADD('2023-08-10 06:00:00', INTERVAL 4871 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-08-11 06:00:00', DATE_ADD('2023-08-11 06:00:00', INTERVAL 6862 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-08-12 06:00:00', DATE_ADD('2023-08-12 06:00:00', INTERVAL 7573 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-08-13 06:00:00', DATE_ADD('2023-08-13 06:00:00', INTERVAL 1887 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-08-14 06:00:00', DATE_ADD('2023-08-14 06:00:00', INTERVAL 2132 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-08-15 06:00:00', DATE_ADD('2023-08-15 06:00:00', INTERVAL 2692 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-08-16 06:00:00', DATE_ADD('2023-08-16 06:00:00', INTERVAL 3109 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-08-17 06:00:00', DATE_ADD('2023-08-17 06:00:00', INTERVAL 2071 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-08-18 06:00:00', DATE_ADD('2023-08-18 06:00:00', INTERVAL 2422 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-08-19 06:00:00', DATE_ADD('2023-08-19 06:00:00', INTERVAL 2911 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-08-20 06:00:00', DATE_ADD('2023-08-20 06:00:00', INTERVAL 3483 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-08-21 06:00:00', DATE_ADD('2023-08-21 06:00:00', INTERVAL 4390 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-08-22 06:00:00', DATE_ADD('2023-08-22 06:00:00', INTERVAL 5472 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-08-23 06:00:00', DATE_ADD('2023-08-23 06:00:00', INTERVAL 6889 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-08-24 06:00:00', DATE_ADD('2023-08-24 06:00:00', INTERVAL 7446 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-08-25 06:00:00', DATE_ADD('2023-08-25 06:00:00', INTERVAL 1684 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-08-26 06:00:00', DATE_ADD('2023-08-26 06:00:00', INTERVAL 2075 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-08-27 06:00:00', DATE_ADD('2023-08-27 06:00:00', INTERVAL 2908 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-08-28 06:00:00', DATE_ADD('2023-08-28 06:00:00', INTERVAL 3243 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-08-29 06:00:00', DATE_ADD('2023-08-29 06:00:00', INTERVAL 2013 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-08-30 06:00:00', DATE_ADD('2023-08-30 06:00:00', INTERVAL 2321 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-08-31 06:00:00', DATE_ADD('2023-08-31 06:00:00', INTERVAL 3026 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-09-01 06:00:00', DATE_ADD('2023-09-01 06:00:00', INTERVAL 3366 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-09-02 06:00:00', DATE_ADD('2023-09-02 06:00:00', INTERVAL 6448 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-09-03 06:00:00', DATE_ADD('2023-09-03 06:00:00', INTERVAL 8464 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-09-04 06:00:00', DATE_ADD('2023-09-04 06:00:00', INTERVAL 9915 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-09-05 06:00:00', DATE_ADD('2023-09-05 06:00:00', INTERVAL 11914 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-09-06 06:00:00', DATE_ADD('2023-09-06 06:00:00', INTERVAL 2996 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-09-07 06:00:00', DATE_ADD('2023-09-07 06:00:00', INTERVAL 3795 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-09-08 06:00:00', DATE_ADD('2023-09-08 06:00:00', INTERVAL 4794 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-09-09 06:00:00', DATE_ADD('2023-09-09 06:00:00', INTERVAL 5459 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-09-10 06:00:00', DATE_ADD('2023-09-10 06:00:00', INTERVAL 3173 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-09-11 06:00:00', DATE_ADD('2023-09-11 06:00:00', INTERVAL 3776 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-09-12 06:00:00', DATE_ADD('2023-09-12 06:00:00', INTERVAL 5097 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-09-13 06:00:00', DATE_ADD('2023-09-13 06:00:00', INTERVAL 6140 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-09-14 06:00:00', DATE_ADD('2023-09-14 06:00:00', INTERVAL 7106 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-09-15 06:00:00', DATE_ADD('2023-09-15 06:00:00', INTERVAL 8405 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-09-16 06:00:00', DATE_ADD('2023-09-16 06:00:00', INTERVAL 12725 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-09-17 06:00:00', DATE_ADD('2023-09-17 06:00:00', INTERVAL 12078 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-09-18 06:00:00', DATE_ADD('2023-09-18 06:00:00', INTERVAL 3019 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-09-19 06:00:00', DATE_ADD('2023-09-19 06:00:00', INTERVAL 3601 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-09-20 06:00:00', DATE_ADD('2023-09-20 06:00:00', INTERVAL 4731 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-09-21 06:00:00', DATE_ADD('2023-09-21 06:00:00', INTERVAL 5768 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-09-22 06:00:00', DATE_ADD('2023-09-22 06:00:00', INTERVAL 3450 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-09-23 06:00:00', DATE_ADD('2023-09-23 06:00:00', INTERVAL 3661 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-09-24 06:00:00', DATE_ADD('2023-09-24 06:00:00', INTERVAL 5162 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-09-25 06:00:00', DATE_ADD('2023-09-25 06:00:00', INTERVAL 5857 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-09-26 06:00:00', DATE_ADD('2023-09-26 06:00:00', INTERVAL 3332 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-09-27 06:00:00', DATE_ADD('2023-09-27 06:00:00', INTERVAL 3656 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-09-28 06:00:00', DATE_ADD('2023-09-28 06:00:00', INTERVAL 4705 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-09-29 06:00:00', DATE_ADD('2023-09-29 06:00:00', INTERVAL 5233 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-09-30 06:00:00', DATE_ADD('2023-09-30 06:00:00', INTERVAL 1385 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-10-01 06:00:00', DATE_ADD('2023-10-01 06:00:00', INTERVAL 1673 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-10-02 06:00:00', DATE_ADD('2023-10-02 06:00:00', INTERVAL 2296 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-10-03 06:00:00', DATE_ADD('2023-10-03 06:00:00', INTERVAL 2386 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-10-04 06:00:00', DATE_ADD('2023-10-04 06:00:00', INTERVAL 1445 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-10-05 06:00:00', DATE_ADD('2023-10-05 06:00:00', INTERVAL 1681 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-10-06 06:00:00', DATE_ADD('2023-10-06 06:00:00', INTERVAL 2524 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-10-07 06:00:00', DATE_ADD('2023-10-07 06:00:00', INTERVAL 2764 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-10-08 06:00:00', DATE_ADD('2023-10-08 06:00:00', INTERVAL 3362 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-10-09 06:00:00', DATE_ADD('2023-10-09 06:00:00', INTERVAL 4031 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-10-10 06:00:00', DATE_ADD('2023-10-10 06:00:00', INTERVAL 5192 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-10-11 06:00:00', DATE_ADD('2023-10-11 06:00:00', INTERVAL 6071 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-10-12 06:00:00', DATE_ADD('2023-10-12 06:00:00', INTERVAL 1381 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-10-13 06:00:00', DATE_ADD('2023-10-13 06:00:00', INTERVAL 1631 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-10-14 06:00:00', DATE_ADD('2023-10-14 06:00:00', INTERVAL 2209 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-10-15 06:00:00', DATE_ADD('2023-10-15 06:00:00', INTERVAL 2407 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-10-16 06:00:00', DATE_ADD('2023-10-16 06:00:00', INTERVAL 1380 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-10-17 06:00:00', DATE_ADD('2023-10-17 06:00:00', INTERVAL 1862 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-10-18 06:00:00', DATE_ADD('2023-10-18 06:00:00', INTERVAL 2515 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-10-19 06:00:00', DATE_ADD('2023-10-19 06:00:00', INTERVAL 2675 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-10-20 06:00:00', DATE_ADD('2023-10-20 06:00:00', INTERVAL 1881 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-10-21 06:00:00', DATE_ADD('2023-10-21 06:00:00', INTERVAL 2389 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-10-22 06:00:00', DATE_ADD('2023-10-22 06:00:00', INTERVAL 3406 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-10-23 06:00:00', DATE_ADD('2023-10-23 06:00:00', INTERVAL 3462 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-10-24 06:00:00', DATE_ADD('2023-10-24 06:00:00', INTERVAL 820 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-10-25 06:00:00', DATE_ADD('2023-10-25 06:00:00', INTERVAL 988 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-10-26 06:00:00', DATE_ADD('2023-10-26 06:00:00', INTERVAL 1361 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-10-27 06:00:00', DATE_ADD('2023-10-27 06:00:00', INTERVAL 1408 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-10-28 06:00:00', DATE_ADD('2023-10-28 06:00:00', INTERVAL 918 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-10-29 06:00:00', DATE_ADD('2023-10-29 06:00:00', INTERVAL 1120 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-10-30 06:00:00', DATE_ADD('2023-10-30 06:00:00', INTERVAL 1627 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-10-31 06:00:00', DATE_ADD('2023-10-31 06:00:00', INTERVAL 1711 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-11-01 06:00:00', DATE_ADD('2023-11-01 06:00:00', INTERVAL 2034 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-11-02 06:00:00', DATE_ADD('2023-11-02 06:00:00', INTERVAL 2275 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-11-03 06:00:00', DATE_ADD('2023-11-03 06:00:00', INTERVAL 3257 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-11-04 06:00:00', DATE_ADD('2023-11-04 06:00:00', INTERVAL 3279 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-11-05 06:00:00', DATE_ADD('2023-11-05 06:00:00', INTERVAL 851 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-11-06 06:00:00', DATE_ADD('2023-11-06 06:00:00', INTERVAL 1034 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-11-07 06:00:00', DATE_ADD('2023-11-07 06:00:00', INTERVAL 1318 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-11-08 06:00:00', DATE_ADD('2023-11-08 06:00:00', INTERVAL 1627 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-11-09 06:00:00', DATE_ADD('2023-11-09 06:00:00', INTERVAL 947 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-11-10 06:00:00', DATE_ADD('2023-11-10 06:00:00', INTERVAL 1021 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-11-11 06:00:00', DATE_ADD('2023-11-11 06:00:00', INTERVAL 1539 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-11-12 06:00:00', DATE_ADD('2023-11-12 06:00:00', INTERVAL 1612 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Lagunas' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-11-13 06:00:00', DATE_ADD('2023-11-13 06:00:00', INTERVAL 1640 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-11-14 06:00:00', DATE_ADD('2023-11-14 06:00:00', INTERVAL 2024 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-11-15 06:00:00', DATE_ADD('2023-11-15 06:00:00', INTERVAL 2714 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-11-16 06:00:00', DATE_ADD('2023-11-16 06:00:00', INTERVAL 2648 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-11-17 06:00:00', DATE_ADD('2023-11-17 06:00:00', INTERVAL 671 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-11-18 06:00:00', DATE_ADD('2023-11-18 06:00:00', INTERVAL 886 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-11-19 06:00:00', DATE_ADD('2023-11-19 06:00:00', INTERVAL 1219 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-11-20 06:00:00', DATE_ADD('2023-11-20 06:00:00', INTERVAL 1367 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-11-21 06:00:00', DATE_ADD('2023-11-21 06:00:00', INTERVAL 842 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-11-22 06:00:00', DATE_ADD('2023-11-22 06:00:00', INTERVAL 855 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-11-23 06:00:00', DATE_ADD('2023-11-23 06:00:00', INTERVAL 1311 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-11-24 06:00:00', DATE_ADD('2023-11-24 06:00:00', INTERVAL 1265 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Iquitos' AND r.destino = 'San Lorenzo'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-11-25 06:00:00', DATE_ADD('2023-11-25 06:00:00', INTERVAL 1759 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-11-26 06:00:00', DATE_ADD('2023-11-26 06:00:00', INTERVAL 2005 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-11-27 06:00:00', DATE_ADD('2023-11-27 06:00:00', INTERVAL 2531 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-11-28 06:00:00', DATE_ADD('2023-11-28 06:00:00', INTERVAL 3180 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-11-29 06:00:00', DATE_ADD('2023-11-29 06:00:00', INTERVAL 728 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-11-30 06:00:00', DATE_ADD('2023-11-30 06:00:00', INTERVAL 784 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-12-01 06:00:00', DATE_ADD('2023-12-01 06:00:00', INTERVAL 1167 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-12-02 06:00:00', DATE_ADD('2023-12-02 06:00:00', INTERVAL 1218 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-12-03 06:00:00', DATE_ADD('2023-12-03 06:00:00', INTERVAL 783 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-12-04 06:00:00', DATE_ADD('2023-12-04 06:00:00', INTERVAL 922 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-12-05 06:00:00', DATE_ADD('2023-12-05 06:00:00', INTERVAL 1346 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-12-06 06:00:00', DATE_ADD('2023-12-06 06:00:00', INTERVAL 1297 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'San Lorenzo' AND r.destino = 'Iquitos'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-12-07 06:00:00', DATE_ADD('2023-12-07 06:00:00', INTERVAL 585 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-12-08 06:00:00', DATE_ADD('2023-12-08 06:00:00', INTERVAL 755 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-12-09 06:00:00', DATE_ADD('2023-12-09 06:00:00', INTERVAL 904 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-12-10 06:00:00', DATE_ADD('2023-12-10 06:00:00', INTERVAL 1036 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-12-11 06:00:00', DATE_ADD('2023-12-11 06:00:00', INTERVAL 251 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-12-12 06:00:00', DATE_ADD('2023-12-12 06:00:00', INTERVAL 292 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-12-13 06:00:00', DATE_ADD('2023-12-13 06:00:00', INTERVAL 417 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-12-14 06:00:00', DATE_ADD('2023-12-14 06:00:00', INTERVAL 445 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-12-15 06:00:00', DATE_ADD('2023-12-15 06:00:00', INTERVAL 262 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-12-16 06:00:00', DATE_ADD('2023-12-16 06:00:00', INTERVAL 358 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-12-17 06:00:00', DATE_ADD('2023-12-17 06:00:00', INTERVAL 462 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-12-18 06:00:00', DATE_ADD('2023-12-18 06:00:00', INTERVAL 484 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Nauta' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-12-19 06:00:00', DATE_ADD('2023-12-19 06:00:00', INTERVAL 560 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-12-20 06:00:00', DATE_ADD('2023-12-20 06:00:00', INTERVAL 673 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-12-21 06:00:00', DATE_ADD('2023-12-21 06:00:00', INTERVAL 991 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-12-22 06:00:00', DATE_ADD('2023-12-22 06:00:00', INTERVAL 1019 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-12-23 06:00:00', DATE_ADD('2023-12-23 06:00:00', INTERVAL 254 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-12-24 06:00:00', DATE_ADD('2023-12-24 06:00:00', INTERVAL 299 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-12-25 06:00:00', DATE_ADD('2023-12-25 06:00:00', INTERVAL 416 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-12-26 06:00:00', DATE_ADD('2023-12-26 06:00:00', INTERVAL 441 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-12-27 06:00:00', DATE_ADD('2023-12-27 06:00:00', INTERVAL 283 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2023-12-28 06:00:00', DATE_ADD('2023-12-28 06:00:00', INTERVAL 329 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2023-12-29 06:00:00', DATE_ADD('2023-12-29 06:00:00', INTERVAL 463 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2023-12-30 06:00:00', DATE_ADD('2023-12-30 06:00:00', INTERVAL 502 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Nauta'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2023-12-31 06:00:00', DATE_ADD('2023-12-31 06:00:00', INTERVAL 3020 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-01-01 06:00:00', DATE_ADD('2024-01-01 06:00:00', INTERVAL 3530 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-01-02 06:00:00', DATE_ADD('2024-01-02 06:00:00', INTERVAL 4732 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-01-03 06:00:00', DATE_ADD('2024-01-03 06:00:00', INTERVAL 5220 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-01-04 06:00:00', DATE_ADD('2024-01-04 06:00:00', INTERVAL 1253 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-01-05 06:00:00', DATE_ADD('2024-01-05 06:00:00', INTERVAL 1648 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-01-06 06:00:00', DATE_ADD('2024-01-06 06:00:00', INTERVAL 2129 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-01-07 06:00:00', DATE_ADD('2024-01-07 06:00:00', INTERVAL 2497 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-01-08 06:00:00', DATE_ADD('2024-01-08 06:00:00', INTERVAL 1590 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-01-09 06:00:00', DATE_ADD('2024-01-09 06:00:00', INTERVAL 1746 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-01-10 06:00:00', DATE_ADD('2024-01-10 06:00:00', INTERVAL 2183 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-01-11 06:00:00', DATE_ADD('2024-01-11 06:00:00', INTERVAL 2521 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Requena' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-01-12 06:00:00', DATE_ADD('2024-01-12 06:00:00', INTERVAL 3026 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-01-13 06:00:00', DATE_ADD('2024-01-13 06:00:00', INTERVAL 3426 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-01-14 06:00:00', DATE_ADD('2024-01-14 06:00:00', INTERVAL 4885 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-01-15 06:00:00', DATE_ADD('2024-01-15 06:00:00', INTERVAL 5470 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-01-16 06:00:00', DATE_ADD('2024-01-16 06:00:00', INTERVAL 1284 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-01-17 06:00:00', DATE_ADD('2024-01-17 06:00:00', INTERVAL 1531 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-01-18 06:00:00', DATE_ADD('2024-01-18 06:00:00', INTERVAL 2060 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-01-19 06:00:00', DATE_ADD('2024-01-19 06:00:00', INTERVAL 2519 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-01-20 06:00:00', DATE_ADD('2024-01-20 06:00:00', INTERVAL 1432 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-01-21 06:00:00', DATE_ADD('2024-01-21 06:00:00', INTERVAL 1679 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-01-22 06:00:00', DATE_ADD('2024-01-22 06:00:00', INTERVAL 2308 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-01-23 06:00:00', DATE_ADD('2024-01-23 06:00:00', INTERVAL 2675 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Requena'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-01-24 06:00:00', DATE_ADD('2024-01-24 06:00:00', INTERVAL 2648 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-01-25 06:00:00', DATE_ADD('2024-01-25 06:00:00', INTERVAL 3376 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-01-26 06:00:00', DATE_ADD('2024-01-26 06:00:00', INTERVAL 4592 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-01-27 06:00:00', DATE_ADD('2024-01-27 06:00:00', INTERVAL 5024 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-01-28 06:00:00', DATE_ADD('2024-01-28 06:00:00', INTERVAL 1255 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-01-29 06:00:00', DATE_ADD('2024-01-29 06:00:00', INTERVAL 1392 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-01-30 06:00:00', DATE_ADD('2024-01-30 06:00:00', INTERVAL 2018 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-01-31 06:00:00', DATE_ADD('2024-01-31 06:00:00', INTERVAL 2024 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-02-01 06:00:00', DATE_ADD('2024-02-01 06:00:00', INTERVAL 1275 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-02-02 06:00:00', DATE_ADD('2024-02-02 06:00:00', INTERVAL 1654 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-02-03 06:00:00', DATE_ADD('2024-02-03 06:00:00', INTERVAL 2190 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-02-04 06:00:00', DATE_ADD('2024-02-04 06:00:00', INTERVAL 2309 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Contamana' AND r.destino = 'Pucallpa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-02-05 06:00:00', DATE_ADD('2024-02-05 06:00:00', INTERVAL 2586 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-02-06 06:00:00', DATE_ADD('2024-02-06 06:00:00', INTERVAL 3388 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-02-07 06:00:00', DATE_ADD('2024-02-07 06:00:00', INTERVAL 4320 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-02-08 06:00:00', DATE_ADD('2024-02-08 06:00:00', INTERVAL 4658 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-02-09 06:00:00', DATE_ADD('2024-02-09 06:00:00', INTERVAL 1145 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-02-10 06:00:00', DATE_ADD('2024-02-10 06:00:00', INTERVAL 1443 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-02-11 06:00:00', DATE_ADD('2024-02-11 06:00:00', INTERVAL 1737 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-02-12 06:00:00', DATE_ADD('2024-02-12 06:00:00', INTERVAL 2132 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-02-13 06:00:00', DATE_ADD('2024-02-13 06:00:00', INTERVAL 1308 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-02-14 06:00:00', DATE_ADD('2024-02-14 06:00:00', INTERVAL 1528 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-02-15 06:00:00', DATE_ADD('2024-02-15 06:00:00', INTERVAL 2210 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-02-16 06:00:00', DATE_ADD('2024-02-16 06:00:00', INTERVAL 2372 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pucallpa' AND r.destino = 'Contamana'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-02-17 06:00:00', DATE_ADD('2024-02-17 06:00:00', INTERVAL 1241 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-02-18 06:00:00', DATE_ADD('2024-02-18 06:00:00', INTERVAL 1496 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-02-19 06:00:00', DATE_ADD('2024-02-19 06:00:00', INTERVAL 2140 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-02-20 06:00:00', DATE_ADD('2024-02-20 06:00:00', INTERVAL 2113 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-02-21 06:00:00', DATE_ADD('2024-02-21 06:00:00', INTERVAL 542 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-02-22 06:00:00', DATE_ADD('2024-02-22 06:00:00', INTERVAL 647 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-02-23 06:00:00', DATE_ADD('2024-02-23 06:00:00', INTERVAL 899 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-02-24 06:00:00', DATE_ADD('2024-02-24 06:00:00', INTERVAL 989 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-02-25 06:00:00', DATE_ADD('2024-02-25 06:00:00', INTERVAL 607 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-02-26 06:00:00', DATE_ADD('2024-02-26 06:00:00', INTERVAL 770 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-02-27 06:00:00', DATE_ADD('2024-02-27 06:00:00', INTERVAL 996 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-02-28 06:00:00', DATE_ADD('2024-02-28 06:00:00', INTERVAL 1062 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Yurimaguas' AND r.destino = 'Lagunas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-02-29 06:00:00', DATE_ADD('2024-02-29 06:00:00', INTERVAL 1206 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-03-01 06:00:00', DATE_ADD('2024-03-01 06:00:00', INTERVAL 1592 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-03-02 06:00:00', DATE_ADD('2024-03-02 06:00:00', INTERVAL 2124 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-03-03 06:00:00', DATE_ADD('2024-03-03 06:00:00', INTERVAL 2416 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-03-04 06:00:00', DATE_ADD('2024-03-04 06:00:00', INTERVAL 532 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-03-05 06:00:00', DATE_ADD('2024-03-05 06:00:00', INTERVAL 667 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-03-06 06:00:00', DATE_ADD('2024-03-06 06:00:00', INTERVAL 893 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-03-07 06:00:00', DATE_ADD('2024-03-07 06:00:00', INTERVAL 976 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-03-08 06:00:00', DATE_ADD('2024-03-08 06:00:00', INTERVAL 606 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-03-09 06:00:00', DATE_ADD('2024-03-09 06:00:00', INTERVAL 676 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-03-10 06:00:00', DATE_ADD('2024-03-10 06:00:00', INTERVAL 1022 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-03-11 06:00:00', DATE_ADD('2024-03-11 06:00:00', INTERVAL 1109 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Lagunas' AND r.destino = 'Yurimaguas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-03-12 06:00:00', DATE_ADD('2024-03-12 06:00:00', INTERVAL 830 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-03-13 06:00:00', DATE_ADD('2024-03-13 06:00:00', INTERVAL 1051 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-03-14 06:00:00', DATE_ADD('2024-03-14 06:00:00', INTERVAL 1266 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-03-15 06:00:00', DATE_ADD('2024-03-15 06:00:00', INTERVAL 1402 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-03-16 06:00:00', DATE_ADD('2024-03-16 06:00:00', INTERVAL 341 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-03-17 06:00:00', DATE_ADD('2024-03-17 06:00:00', INTERVAL 448 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-03-18 06:00:00', DATE_ADD('2024-03-18 06:00:00', INTERVAL 511 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-03-19 06:00:00', DATE_ADD('2024-03-19 06:00:00', INTERVAL 620 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-03-20 06:00:00', DATE_ADD('2024-03-20 06:00:00', INTERVAL 350 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-03-21 06:00:00', DATE_ADD('2024-03-21 06:00:00', INTERVAL 401 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-03-22 06:00:00', DATE_ADD('2024-03-22 06:00:00', INTERVAL 554 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-03-23 06:00:00', DATE_ADD('2024-03-23 06:00:00', INTERVAL 625 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Santa Rosa'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-03-24 06:00:00', DATE_ADD('2024-03-24 06:00:00', INTERVAL 827 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-03-25 06:00:00', DATE_ADD('2024-03-25 06:00:00', INTERVAL 917 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-03-26 06:00:00', DATE_ADD('2024-03-26 06:00:00', INTERVAL 1271 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-03-27 06:00:00', DATE_ADD('2024-03-27 06:00:00', INTERVAL 1330 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-03-28 06:00:00', DATE_ADD('2024-03-28 06:00:00', INTERVAL 350 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-03-29 06:00:00', DATE_ADD('2024-03-29 06:00:00', INTERVAL 392 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-03-30 06:00:00', DATE_ADD('2024-03-30 06:00:00', INTERVAL 587 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-03-31 06:00:00', DATE_ADD('2024-03-31 06:00:00', INTERVAL 579 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-04-01 06:00:00', DATE_ADD('2024-04-01 06:00:00', INTERVAL 362 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-04-02 06:00:00', DATE_ADD('2024-04-02 06:00:00', INTERVAL 456 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-04-03 06:00:00', DATE_ADD('2024-04-03 06:00:00', INTERVAL 611 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-04-04 06:00:00', DATE_ADD('2024-04-04 06:00:00', INTERVAL 710 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Santa Rosa' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-04-05 06:00:00', DATE_ADD('2024-04-05 06:00:00', INTERVAL 977 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-04-06 06:00:00', DATE_ADD('2024-04-06 06:00:00', INTERVAL 1111 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-04-07 06:00:00', DATE_ADD('2024-04-07 06:00:00', INTERVAL 1541 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-04-08 06:00:00', DATE_ADD('2024-04-08 06:00:00', INTERVAL 1684 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-04-09 06:00:00', DATE_ADD('2024-04-09 06:00:00', INTERVAL 433 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-04-10 06:00:00', DATE_ADD('2024-04-10 06:00:00', INTERVAL 516 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-04-11 06:00:00', DATE_ADD('2024-04-11 06:00:00', INTERVAL 679 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-04-12 06:00:00', DATE_ADD('2024-04-12 06:00:00', INTERVAL 775 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-04-13 06:00:00', DATE_ADD('2024-04-13 06:00:00', INTERVAL 451 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-04-14 06:00:00', DATE_ADD('2024-04-14 06:00:00', INTERVAL 555 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-04-15 06:00:00', DATE_ADD('2024-04-15 06:00:00', INTERVAL 757 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-04-16 06:00:00', DATE_ADD('2024-04-16 06:00:00', INTERVAL 877 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Pevas' AND r.destino = 'Caballococha'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-04-17 06:00:00', DATE_ADD('2024-04-17 06:00:00', INTERVAL 967 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-04-18 06:00:00', DATE_ADD('2024-04-18 06:00:00', INTERVAL 1156 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-04-19 06:00:00', DATE_ADD('2024-04-19 06:00:00', INTERVAL 1507 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-04-20 06:00:00', DATE_ADD('2024-04-20 06:00:00', INTERVAL 1781 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'lancha'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-04-21 06:00:00', DATE_ADD('2024-04-21 06:00:00', INTERVAL 409 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-04-22 06:00:00', DATE_ADD('2024-04-22 06:00:00', INTERVAL 515 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-04-23 06:00:00', DATE_ADD('2024-04-23 06:00:00', INTERVAL 624 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-04-24 06:00:00', DATE_ADD('2024-04-24 06:00:00', INTERVAL 781 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'rapido'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'creciente', '2024-04-25 06:00:00', DATE_ADD('2024-04-25 06:00:00', INTERVAL 434 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'bajada', 'vaciante', '2024-04-26 06:00:00', DATE_ADD('2024-04-26 06:00:00', INTERVAL 539 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'creciente', '2024-04-27 06:00:00', DATE_ADD('2024-04-27 06:00:00', INTERVAL 787 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;
INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)
SELECT r.id, e.id, 'surcada', 'vaciante', '2024-04-28 06:00:00', DATE_ADD('2024-04-28 06:00:00', INTERVAL 772 MINUTE)
FROM ruta AS r
JOIN embarcacion AS e ON e.tipo = 'ferry'
WHERE r.origen = 'Caballococha' AND r.destino = 'Pevas'
LIMIT 1;

COMMIT;
