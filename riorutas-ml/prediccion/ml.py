import json
import math
import os
from functools import lru_cache
from pathlib import Path

CARPETA = Path(os.getenv("RIORUTAS_MODELOS", Path(__file__).parent / "modelos"))


class ModeloNoDisponible(Exception):
    pass


class RutaDesconocida(Exception):
    pass


@lru_cache(maxsize=1)
def cargar():
    archivos = [CARPETA / nombre for nombre in (
        "modelo_tiempo.keras", "preprocesador.joblib", "metadata.json"
    )]
    if not all(archivo.is_file() for archivo in archivos):
        raise ModeloNoDisponible("El modelo todavía no está disponible.")

    import joblib
    import keras

    modelo, prep, meta = archivos
    return (
        keras.models.load_model(modelo, compile=False),
        joblib.load(prep),
        json.loads(meta.read_text(encoding="utf-8")),
    )


def predecir(datos):
    modelo, prep, meta = cargar()
    import pandas as pd

    fila = {**datos, "origen": datos["origen"].strip().lower(),
            "destino": datos["destino"].strip().lower()}
    rutas = meta.get("rutas_entrenamiento")
    if rutas is not None and [fila["origen"], fila["destino"]] not in rutas:
        raise RutaDesconocida("La ruta no figura en los datos de entrenamiento.")
    variables = prep.transform(pd.DataFrame([fila]))
    horas = float(modelo.predict(variables, verbose=0)[0][0])
    if not math.isfinite(horas) or horas <= 0:
        raise ModeloNoDisponible("El modelo no produjo una duración válida.")
    return horas, meta
