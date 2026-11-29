import json
import math
import os
from functools import lru_cache
from pathlib import Path

# carpeta con el modelo, preprocesador y metadata
CARPETA = Path(os.getenv("RIORUTAS_MODELOS", Path(__file__).parent / "modelos"))


class ModeloNoDisponible(Exception):
    """Faltan archivos del modelo o la prediccion salio invalida."""


class RutaDesconocida(Exception):
    """El par origen-destino no estaba en el entrenamiento."""


@lru_cache(maxsize=1)
def cargar():
    """Carga el modelo una sola vez (queda en cache)."""
    ruta_modelo = CARPETA / "modelo_tiempo.keras"
    ruta_prep = CARPETA / "preprocesador.joblib"
    ruta_meta = CARPETA / "metadata.json"

    if not ruta_modelo.is_file() or not ruta_prep.is_file() or not ruta_meta.is_file():
        raise ModeloNoDisponible("El modelo todavía no está disponible.")

    # imports solo cuando hace falta
    import joblib
    import keras

    modelo = keras.models.load_model(ruta_modelo, compile=False)
    prep = joblib.load(ruta_prep)
    meta = json.loads(ruta_meta.read_text(encoding="utf-8"))
    return modelo, prep, meta


def predecir(datos):
    """Transforma el viaje y pide las horas al modelo."""
    modelo, prep, meta = cargar()
    import pandas as pd

    fila = dict(datos)
    fila["origen"] = datos["origen"].strip().lower()
    fila["destino"] = datos["destino"].strip().lower()

    rutas = meta.get("rutas_entrenamiento")
    if rutas is not None:
        if [fila["origen"], fila["destino"]] not in rutas:
            raise RutaDesconocida("La ruta no figura en los datos de entrenamiento.")

    X = prep.transform(pd.DataFrame([fila]))
    pred = modelo.predict(X, verbose=0)
    horas = float(pred[0][0])

    if not math.isfinite(horas) or horas <= 0:
        raise ModeloNoDisponible("El modelo no produjo una duración válida.")

    return horas, meta
