# T07 · Predicción del tiempo de viaje con ML, Django REST y React — RíoRutas

> Instrucciones para Copilot. Implementa lo que se pide **paso a paso**, sin saltarte pasos y sin inventar datos.

## Contexto

- Proyecto: **RíoRutas** (app de viajes fluviales). Ya existe: API Node + Express (CRUD de rutas/embarcaciones), MySQL 8 y frontend **React 19 + Vite** en `http://localhost:5173`.
- Objetivo: un usuario elige **origen, destino, tipo de embarcación, sentido y temporada** y la web responde algo como `≈ 11,5 h (± 1,8 h)`.
- Esa estimación sale de una **red neuronal de regresión (Keras)** entrenada con los viajes reales de la BD, servida por una **API Django REST** y consumida desde React.
- Entrega: viernes 4 de diciembre de 2026. Se califica sobre 20 puntos. **Sin video de evidencia no se califica.**

## Reglas (importante)

1. **Datos reales**: el dataset sale de MySQL (mínimo **300 filas**). Prohibido inventar o generar datos sintéticos.
2. **Versiones idénticas** entre Colab y Django (`tensorflow`, `keras`, `scikit-learn`, `numpy`, `pandas`). No mezclar Keras 2 con Keras 3.
3. Django **no entrena**: solo carga artefactos al arrancar y predice.
4. La API de Node se mantiene para el CRUD. Django es un servicio aparte (puerto 8000) que solo atiende predicciones.
5. El modelo solo vale si **MAE del modelo < MAE base** (base = siempre predecir el promedio). Si no, revisar datos antes de tocar la red.
6. No afirmes que algo funciona sin mostrar la salida real (comando + resultado).

## Stack

| Capa | Herramienta |
|---|---|
| Datos | MySQL 8 de RíoRutas → `viajes.csv` |
| Entrenamiento | Google Colab, pandas, scikit-learn, TensorFlow/Keras |
| API | Python 3.12, Django 5.2 LTS, Django REST Framework, django-cors-headers |
| Frontend | React 19 + Vite (el mismo proyecto de RíoRutas) |
| Control de versiones | Git + GitHub |

## Arquitectura

```
1 · Entrenar (una vez)
MySQL (tabla viajes, 300+) → viajes.csv → Google Colab (sklearn + Keras, MAE vs base)
  → artefactos: modelo_tiempo.keras, preprocesador.joblib, metadata.json

2 · Predecir (cada consulta)
React /estimar (Vite :5173) --POST datos del viaje--> Django REST POST /api/predecir/ (:8000)
React <--horas ± MAE-- Django   (Django carga los artefactos al iniciar)
```

## Estructura del repositorio (un solo repo de GitHub)

```
riorutas/
├── ml/
│   ├── S#_T07_Entrenamiento_<Equipo>.ipynb
│   └── viajes.csv
├── riorutas-ml/                 # API Django
│   ├── config/
│   ├── prediccion/
│   │   ├── modelos/             # .keras, .joblib, metadata.json
│   │   ├── ml.py
│   │   ├── serializers.py
│   │   └── views.py
│   ├── manage.py
│   └── requirements.txt
├── frontend/src/pages/EstimarTiempo.jsx
└── README.md
```

---

## Paso 1 · Exportar el dataset

Columnas requeridas (si la tabla usa otros nombres, renombrar con `AS` en el SELECT):

| Columna | Tipo | Ejemplo |
|---|---|---|
| `origen` | texto | Iquitos |
| `destino` | texto | Requena |
| `tipo_embarcacion` | texto: `lancha`, `rapido` o `ferry` | rapido |
| `sentido` | texto: `surcada` (río arriba) o `bajada` | surcada |
| `temporada` | texto: `creciente` o `vaciante` | vaciante |
| `distancia_km` | número | 160 |
| `duracion_horas` | número (**lo que se predice**) | 11.5 |

```sql
SELECT r.origen, r.destino, e.tipo AS tipo_embarcacion,
       v.sentido, v.temporada, r.distancia_km,
       TIMESTAMPDIFF(MINUTE, v.salida, v.llegada) / 60 AS duracion_horas
FROM viaje v
JOIN ruta r ON r.id = v.ruta_id
JOIN embarcacion e ON e.id = v.embarcacion_id
WHERE v.llegada IS NOT NULL;
```

> Ajustar nombres de tablas/columnas al esquema real de RíoRutas. Exportar como `viajes.csv` (MySQL Workbench → Export recordset) y verificar **≥ 300 filas**.

## Paso 2 · Entrenar en Colab

Cuaderno: `S#_T07_Entrenamiento_<Equipo>.ipynb`. Subir `viajes.csv`.

```python
import json, joblib, numpy as np, pandas as pd, keras
from keras import layers
from sklearn.compose import ColumnTransformer
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import OneHotEncoder, StandardScaler

df = pd.read_csv("viajes.csv").dropna()
print(df.shape)       # debe mostrar 300 filas o más
print(df.describe())  # revisar duraciones absurdas (0 h o 200 h)

CAT = ["origen", "destino", "tipo_embarcacion", "sentido", "temporada"]
NUM = ["distancia_km"]
X, y = df[CAT + NUM], df["duracion_horas"].values
X_tr, X_te, y_tr, y_te = train_test_split(X, y, test_size=0.2, random_state=42)

prep = ColumnTransformer([
    ("cat", OneHotEncoder(handle_unknown="ignore", sparse_output=False), CAT),
    ("num", StandardScaler(), NUM),
])
Xtr, Xte = prep.fit_transform(X_tr), prep.transform(X_te)

modelo = keras.Sequential([
    layers.Input(shape=(Xtr.shape[1],)),
    layers.Dense(64, activation="relu"),
    layers.Dense(32, activation="relu"),
    layers.Dense(1),
])
modelo.compile(optimizer="adam", loss="mse", metrics=["mae"])
hist = modelo.fit(
    Xtr, y_tr, validation_split=0.2, epochs=300, batch_size=16, verbose=0,
    callbacks=[keras.callbacks.EarlyStopping(patience=20, restore_best_weights=True)],
)

mae_modelo = modelo.evaluate(Xte, y_te, verbose=0)[1]
mae_base = np.mean(np.abs(y_te - y_tr.mean()))  # modelo base: siempre el promedio
print(f"MAE modelo: {mae_modelo:.2f} h | MAE base: {mae_base:.2f} h")
```

**El cuaderno debe incluir además:**

- Análisis exploratorio (`describe()` + **al menos un gráfico**) y limpieza de filas absurdas.
- Curva de pérdida (`hist.history["loss"]` y `["val_loss"]`).
- Gráfico **valor real vs. valor predicho**.
- Las **dos MAE** (modelo y base) impresas.

**Guardar los 3 artefactos para Django:**

```python
modelo.save("modelo_tiempo.keras")
joblib.dump(prep, "preprocesador.joblib")
json.dump({"version": "1.0", "mae_test": round(float(mae_modelo), 2),
           "mae_base": round(float(mae_base), 2), "filas": int(len(df))},
          open("metadata.json", "w"), ensure_ascii=False)

!pip freeze | grep -E "^(tensorflow|keras|scikit-learn|numpy|pandas)=="
```

Copiar las versiones que imprime `pip freeze` a `requirements.txt`.

## Paso 3 · API en Django

```bash
mkdir riorutas-ml && cd riorutas-ml
python -m venv .venv
.venv\Scripts\activate        # Linux/macOS: source .venv/bin/activate
pip install django djangorestframework django-cors-headers -r requirements.txt
django-admin startproject config .
python manage.py startapp prediccion
mkdir prediccion\modelos      # aquí van los 3 archivos del paso 2
```

**`config/settings.py`**

```python
INSTALLED_APPS += ["rest_framework", "corsheaders", "prediccion"]
MIDDLEWARE.insert(0, "corsheaders.middleware.CorsMiddleware")
CORS_ALLOWED_ORIGINS = ["http://localhost:5173"]
```

**`prediccion/ml.py`** (carga el modelo una sola vez)

```python
import json
from functools import lru_cache
from pathlib import Path
import joblib, keras, pandas as pd

CARPETA = Path(__file__).resolve().parent / "modelos"

@lru_cache(maxsize=1)
def cargar():
    modelo = keras.models.load_model(CARPETA / "modelo_tiempo.keras")
    prep = joblib.load(CARPETA / "preprocesador.joblib")
    meta = json.loads((CARPETA / "metadata.json").read_text(encoding="utf8"))
    return modelo, prep, meta

def predecir(datos: dict) -> float:
    modelo, prep, _ = cargar()
    X = prep.transform(pd.DataFrame([datos]))
    return float(modelo.predict(X, verbose=0)[0][0])
```

**`prediccion/serializers.py`**

```python
from rest_framework import serializers

class ViajeSerializer(serializers.Serializer):
    origen = serializers.CharField(max_length=60)
    destino = serializers.CharField(max_length=60)
    tipo_embarcacion = serializers.ChoiceField(choices=["lancha", "rapido", "ferry"])
    sentido = serializers.ChoiceField(choices=["surcada", "bajada"])
    temporada = serializers.ChoiceField(choices=["creciente", "vaciante"])
    distancia_km = serializers.FloatField(min_value=1, max_value=3000)
```

**`prediccion/views.py`**

```python
from rest_framework.decorators import api_view
from rest_framework.response import Response
from . import ml
from .serializers import ViajeSerializer

@api_view(["POST"])
def predecir(request):
    s = ViajeSerializer(data=request.data)
    s.is_valid(raise_exception=True)  # responde 400 si falta un campo
    horas = ml.predecir(s.validated_data)
    _, _, meta = ml.cargar()
    return Response({"horas_estimadas": round(horas, 1),
                     "mae_horas": meta["mae_test"],
                     "version_modelo": meta["version"]})

@api_view(["GET"])
def info_modelo(request):
    return Response(ml.cargar()[2])
```

**`config/urls.py`**

```python
from django.urls import path
from prediccion import views

urlpatterns = [
    path("api/predecir/", views.predecir),
    path("api/modelo/", views.info_modelo),
]
```

**Probar** (`python manage.py runserver 8000`) con Postman / Thunder Client:

```http
POST http://localhost:8000/api/predecir/
{ "origen": "Iquitos", "destino": "Requena", "tipo_embarcacion": "rapido",
  "sentido": "surcada", "temporada": "vaciante", "distancia_km": 160 }
```

Debe responder 200 con `horas_estimadas`, `mae_horas`, `version_modelo`, y **400** con datos inválidos.

## Paso 4 · Consumir la API desde React

En el `.env` del frontend: `VITE_ML_URL=http://localhost:8000`

**`src/pages/EstimarTiempo.jsx`**

```jsx
import { useState } from "react";

const INICIAL = { origen: "", destino: "", tipo_embarcacion: "lancha",
  sentido: "bajada", temporada: "creciente", distancia_km: "" };

export default function EstimarTiempo() {
  const [form, setForm] = useState(INICIAL);
  const [res, setRes] = useState(null);
  const [error, setError] = useState("");
  const cambiar = (e) => setForm({ ...form, [e.target.name]: e.target.value });

  async function enviar(e) {
    e.preventDefault();
    setError(""); setRes(null);
    try {
      const r = await fetch(`${import.meta.env.VITE_ML_URL}/api/predecir/`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ ...form, distancia_km: Number(form.distancia_km) }),
      });
      const data = await r.json();
      if (!r.ok) throw new Error(JSON.stringify(data));
      setRes(data);
    } catch (err) {
      setError("No se pudo estimar: " + err.message);
    }
  }

  return (
    <form onSubmit={enviar}>
      <input name="origen" placeholder="Origen" value={form.origen} onChange={cambiar} required />
      <input name="destino" placeholder="Destino" value={form.destino} onChange={cambiar} required />
      <select name="tipo_embarcacion" value={form.tipo_embarcacion} onChange={cambiar}>
        <option value="lancha">Lancha</option>
        <option value="rapido">Rápido</option>
        <option value="ferry">Ferry</option>
      </select>
      <select name="sentido" value={form.sentido} onChange={cambiar}>
        <option value="bajada">Bajada</option>
        <option value="surcada">Surcada</option>
      </select>
      <select name="temporada" value={form.temporada} onChange={cambiar}>
        <option value="creciente">Creciente</option>
        <option value="vaciante">Vaciante</option>
      </select>
      <input name="distancia_km" type="number" placeholder="Distancia (km)"
             value={form.distancia_km} onChange={cambiar} required />
      <button>Estimar</button>
      {res && <p>≈ {res.horas_estimadas} h (± {res.mae_horas} h) · modelo v{res.version_modelo}</p>}
      {error && <p role="alert">{error}</p>}
    </form>
  );
}
```

**Además:**

- Agregar la ruta `/estimar` en el router y un enlace en el menú de RíoRutas.
- Ideal: `origen` y `destino` como **listas desplegables cargadas desde la API de Node**, para que el usuario no escriba un puerto que el modelo nunca vio.
- Adaptar los estilos al diseño existente del proyecto.

## Paso 5 · Evidencia (video ≤ 3 min)

Nombre: `S#_T07_Video_<Apellidos>.mp4`. Orden:

1. Cuaderno de Colab con las dos MAE.
2. Petición en Postman y su respuesta.
3. Página React estimando dos viajes distintos (uno **surcada**, otro **bajada**).

## README.md (obligatorio)

- Pasos para levantar la API (venv, `pip install -r requirements.txt`, `runserver 8000`).
- Tabla con **MAE del modelo, MAE base y número de filas**.
- Sección **Declaración de uso de IA** (ver plantilla abajo).

```md
## Declaración de uso de IA
- Herramienta(s):
- Para qué la usamos (pasos concretos):
- Qué parte del código o del texto vino de la IA:
- Cómo verificamos que funcionaba:
- Qué cambiamos de lo que propuso:
```

## Rúbrica (20 pts)

| Criterio | Pts | Logrado |
|---|---|---|
| Dataset y análisis exploratorio | 3 | 300+ filas limpias, con `describe` y al menos un gráfico |
| Modelo y métricas | 5 | MAE < base, curva de pérdida y gráfico real vs. predicho |
| API Django | 5 | `POST /api/predecir/` responde bien y devuelve 400 con datos inválidos |
| Integración React | 4 | Formulario funcional con estimación, margen y manejo de errores |
| Repo, README y declaración de IA | 3 | Estructura completa, README reproducible, declaración honesta |

## Preguntas de sustentación oral (preparar respuestas)

1. ¿Qué significa una MAE de 1,8 h para un pasajero?
2. ¿Por qué el preprocesador se guarda aparte y no se vuelve a entrenar en Django?
3. ¿Qué pasa si alguien pide una ruta que no estaba en los datos de entrenamiento? *(pista: `handle_unknown="ignore"`)*

## Errores frecuentes

| Síntoma | Causa probable | Solución |
|---|---|---|
| `InconsistentVersionWarning` o error al cargar `.joblib` | scikit-learn de Django ≠ Colab | Instalar versiones exactas de `pip freeze` |
| Error al cargar `.keras` | Keras/TensorFlow distintos al de Colab | Igual; no mezclar Keras 2 con Keras 3 |
| Error de CORS en el navegador | Falta `corsheaders` o middleware no va primero | Revisar `CORS_ALLOWED_ORIGINS` y orden de `MIDDLEWARE` |
| API responde 400 | Campo faltante o fuera de opciones | Leer el JSON de error |
| Predicciones negativas o todas iguales | Pocos datos, duraciones mal calculadas o sin normalizar | Revisar `describe()` y quitar filas absurdas |
| Primera petición tarda varios segundos | El modelo se carga en la primera consulta | Normal; luego usa la caché de `lru_cache` |

## Qué debe hacer Copilot vs. qué hace el equipo

- **Copilot puede**: crear la app Django, serializers, views, urls, `ml.py`, `EstimarTiempo.jsx`, ruta/menú, README y la plantilla del cuaderno.
- **El equipo debe hacer a mano**: exportar `viajes.csv` desde MySQL, correr el cuaderno en Colab con datos reales, copiar los 3 artefactos y las versiones a `requirements.txt`, grabar el video y completar la declaración de IA con lo que realmente se usó.
