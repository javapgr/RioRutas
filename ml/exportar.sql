-- Si la tabla viaje todavía no tiene sentido o temporada,
-- ejecutar antes ml/migracion_sentido_temporada.sql.
-- Quien no tenga 300 viajes reales puede ensayar con
-- python ml/generar_viajes_prueba.py (marca fuente = DATOS_DE_PRUEBA).
SELECT r.origen, r.destino, e.tipo AS tipo_embarcacion,
       v.sentido, v.temporada, r.distancia_km,
       TIMESTAMPDIFF(SECOND, v.salida, v.llegada) / 3600.0 AS duracion_horas
FROM viaje AS v
JOIN ruta AS r ON r.id = v.ruta_id
JOIN embarcacion AS e ON e.id = v.embarcacion_id
WHERE v.salida IS NOT NULL AND v.llegada > v.salida;
