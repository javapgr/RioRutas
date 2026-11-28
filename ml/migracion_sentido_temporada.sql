-- Migración T07 para MySQL 8.
-- ml/exportar.sql lee viaje.sentido y viaje.temporada. Si el esquema del
-- proyecto todavía no tiene esas columnas, este script las agrega.
-- No modifica rutas, embarcaciones ni el CRUD de Node.
-- Valores esperados: sentido = surcada | bajada; temporada = creciente | vaciante.
-- Es idempotente: si la columna ya existe, no hace nada.

SET @db := DATABASE();

SET @hay_sentido := (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db
    AND TABLE_NAME = 'viaje'
    AND COLUMN_NAME = 'sentido'
);
SET @sql_sentido := IF(
  @hay_sentido = 0,
  'ALTER TABLE viaje ADD COLUMN sentido VARCHAR(20) NULL COMMENT ''surcada o bajada''',
  'SELECT ''viaje.sentido ya existe'' AS aviso'
);
PREPARE stmt_sentido FROM @sql_sentido;
EXECUTE stmt_sentido;
DEALLOCATE PREPARE stmt_sentido;

SET @hay_temporada := (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = @db
    AND TABLE_NAME = 'viaje'
    AND COLUMN_NAME = 'temporada'
);
SET @sql_temporada := IF(
  @hay_temporada = 0,
  'ALTER TABLE viaje ADD COLUMN temporada VARCHAR(20) NULL COMMENT ''creciente o vaciante''',
  'SELECT ''viaje.temporada ya existe'' AS aviso'
);
PREPARE stmt_temporada FROM @sql_temporada;
EXECUTE stmt_temporada;
DEALLOCATE PREPARE stmt_temporada;
