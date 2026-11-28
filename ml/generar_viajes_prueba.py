#!/usr/bin/env python3
"""Genera viajes de PRUEBA para quien todavía no tiene 300 filas en MySQL.

No escribe en la base de datos ni toca el CRUD de Node. Produce:

- ml/viajes.csv, con la columna extra ``fuente=DATOS_DE_PRUEBA``
- ml/semilla_viajes_prueba.sql, inserts coherentes con ml/exportar.sql

Las distancias son aproximaciones fluviales de Loreto (no un levantamiento
oficial). Las duraciones salen de una velocidad según embarcación, sentido
y temporada, con un ruido pequeño y reproducible (semilla 42).

Uso, desde la raíz del repositorio:

    python ml/generar_viajes_prueba.py
"""

from __future__ import annotations

import csv
import random
from datetime import datetime, timedelta
from pathlib import Path

SEMILLA = 42
CARPETA = Path(__file__).resolve().parent
CSV_SALIDA = CARPETA / "viajes.csv"
SQL_SALIDA = CARPETA / "semilla_viajes_prueba.sql"
FUENTE = "DATOS_DE_PRUEBA"

# km aproximados por el río. El par se guarda en los dos sentidos de viaje.
RUTAS_KM = [
    ("Iquitos", "Nauta", 113),
    ("Iquitos", "Tamshiyacu", 32),
    ("Iquitos", "Indiana", 48),
    ("Iquitos", "Mazán", 38),
    ("Iquitos", "Pevas", 155),
    ("Iquitos", "Caballococha", 310),
    ("Iquitos", "Santa Rosa", 240),
    ("Iquitos", "Requena", 180),
    ("Iquitos", "Jenaro Herrera", 220),
    ("Iquitos", "Contamana", 680),
    ("Iquitos", "Pucallpa", 1120),
    ("Iquitos", "Yurimaguas", 530),
    ("Iquitos", "Lagunas", 320),
    ("Iquitos", "San Lorenzo", 270),
    ("Nauta", "Requena", 95),
    ("Requena", "Contamana", 500),
    ("Contamana", "Pucallpa", 450),
    ("Yurimaguas", "Lagunas", 210),
    ("Caballococha", "Santa Rosa", 130),
    ("Pevas", "Caballococha", 160),
]

# Velocidad efectiva en bajada y creciente, ya con paradas de puerto.
VELOCIDAD_KMH = {"lancha": 9.5, "rapido": 22.0, "ferry": 20.0}
TIPOS = ("lancha", "rapido", "ferry")
SENTIDOS = ("bajada", "surcada")
TEMPORADAS = ("creciente", "vaciante")
COLUMNAS = [
    "origen",
    "destino",
    "tipo_embarcacion",
    "sentido",
    "temporada",
    "distancia_km",
    "duracion_horas",
    "fuente",
]


def duracion_horas(distancia_km: float, tipo: str, sentido: str, temporada: str, ruido: float) -> float:
    """Horas de navegación. Surcada y vaciante alargan el viaje."""
    velocidad = VELOCIDAD_KMH[tipo]
    velocidad *= 1.0 if sentido == "bajada" else 0.68
    if temporada == "vaciante":
        velocidad *= 0.86
    elif sentido == "surcada":
        velocidad *= 0.94
    else:
        velocidad *= 1.04
    horas = distancia_km / velocidad * ruido
    return round(min(240.0, max(0.4, horas)), 2)


def filas_de_prueba() -> list[dict]:
    rng = random.Random(SEMILLA)
    filas = []
    for origen, destino, distancia in RUTAS_KM:
        for sentido_viaje in ((origen, destino), (destino, origen)):
            for tipo in TIPOS:
                for sentido in SENTIDOS:
                    for temporada in TEMPORADAS:
                        ruido = rng.gauss(1, 0.045)
                        salida_origen, salida_destino = sentido_viaje
                        filas.append({
                            "origen": salida_origen,
                            "destino": salida_destino,
                            "tipo_embarcacion": tipo,
                            "sentido": sentido,
                            "temporada": temporada,
                            "distancia_km": distancia,
                            "duracion_horas": duracion_horas(
                                distancia, tipo, sentido, temporada, ruido
                            ),
                            "fuente": FUENTE,
                        })
    return filas


def escribir_csv(filas: list[dict]) -> None:
    with CSV_SALIDA.open("w", encoding="utf-8", newline="") as archivo:
        escritor = csv.DictWriter(archivo, fieldnames=COLUMNAS)
        escritor.writeheader()
        escritor.writerows(filas)


def _sql_texto(valor: str) -> str:
    return "'" + valor.replace("'", "''") + "'"


def escribir_sql(filas: list[dict]) -> None:
    """Inserts de prueba para el esquema que ya usa ml/exportar.sql."""
    lineas = [
        "-- DATOS DE PRUEBA. No son viajes registrados en RíoRutas.",
        "-- No ejecutar en producción. Solo sirve si faltan filas para ensayar T07.",
        "-- Tablas supuestas por ml/exportar.sql: ruta, embarcacion y viaje.",
        "-- Si viaje no tiene sentido o temporada, aplicar antes ml/migracion_sentido_temporada.sql.",
        "START TRANSACTION;",
        "",
    ]
    for tipo in TIPOS:
        lineas.append(
            "INSERT INTO embarcacion (tipo)\n"
            f"SELECT {_sql_texto(tipo)} FROM DUAL\n"
            f"WHERE NOT EXISTS (SELECT 1 FROM embarcacion WHERE tipo = {_sql_texto(tipo)});"
        )
    lineas.append("")
    pares = {(fila["origen"], fila["destino"], fila["distancia_km"]) for fila in filas}
    for origen, destino, distancia in sorted(pares):
        lineas.append(
            "INSERT INTO ruta (origen, destino, distancia_km)\n"
            f"SELECT {_sql_texto(origen)}, {_sql_texto(destino)}, {distancia} FROM DUAL\n"
            "WHERE NOT EXISTS ("
            "SELECT 1 FROM ruta "
            f"WHERE origen = {_sql_texto(origen)} AND destino = {_sql_texto(destino)}"
            ");"
        )
    lineas.append("")
    inicio = datetime(2023, 1, 5, 6, 0, 0)
    for indice, fila in enumerate(filas):
        salida = inicio + timedelta(days=indice)
        minutos = max(1, int(round(fila["duracion_horas"] * 60)))
        lineas.append(
            "INSERT INTO viaje (ruta_id, embarcacion_id, sentido, temporada, salida, llegada)\n"
            "SELECT r.id, e.id, "
            f"{_sql_texto(fila['sentido'])}, {_sql_texto(fila['temporada'])}, "
            f"{_sql_texto(salida.strftime('%Y-%m-%d %H:%M:%S'))}, "
            f"DATE_ADD({_sql_texto(salida.strftime('%Y-%m-%d %H:%M:%S'))}, INTERVAL {minutos} MINUTE)\n"
            "FROM ruta AS r\n"
            "JOIN embarcacion AS e ON e.tipo = "
            f"{_sql_texto(fila['tipo_embarcacion'])}\n"
            f"WHERE r.origen = {_sql_texto(fila['origen'])} "
            f"AND r.destino = {_sql_texto(fila['destino'])}\n"
            "LIMIT 1;"
        )
    lineas.extend(["", "COMMIT;", ""])
    SQL_SALIDA.write_text("\n".join(lineas), encoding="utf-8")


def main() -> None:
    filas = filas_de_prueba()
    if len(filas) < 300:
        raise SystemExit(f"Se esperaban al menos 300 filas y hay {len(filas)}.")
    escribir_csv(filas)
    escribir_sql(filas)
    print(f"{len(filas)} viajes de prueba -> {CSV_SALIDA.name} y {SQL_SALIDA.name}")
    print("Columna fuente = DATOS_DE_PRUEBA. No reemplaza la exportación de MySQL.")


if __name__ == "__main__":
    main()
