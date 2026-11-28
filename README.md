# RíoRutas

[![Python 3.12](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![Django 5.2](https://img.shields.io/badge/Django-5.2-092E20?logo=django&logoColor=white)](https://www.djangoproject.com/)
[![Django REST Framework](https://img.shields.io/badge/DRF-3.16+-a30000)](https://www.django-rest-framework.org/)
[![React 19](https://img.shields.io/badge/React-19-149ECA?logo=react&logoColor=white)](https://react.dev/)
[![Vite](https://img.shields.io/badge/Vite-7-646CFF?logo=vite&logoColor=white)](https://vite.dev/)
[![TensorFlow / Keras](https://img.shields.io/badge/TensorFlow%2FKeras-2.21%20%2F%203.15-FF6F00?logo=tensorflow&logoColor=white)](https://www.tensorflow.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-1.9-F7931E?logo=scikitlearn&logoColor=white)](https://scikit-learn.org/)

Estima cuántas horas dura un viaje fluvial en Loreto según el origen, el destino, la embarcación, el sentido y la temporada.

## Captura

Página «Estimar tiempo» con el modelo de prueba: Iquitos → Nauta, lancha, bajada, creciente, 120 km.

![Estimación de Iquitos a Nauta: aproximadamente 11.2 h, con un error medio de 1.48 h](docs/img/estimar-tiempo.png)

## Equipo y curso

| | |
|---|---|
| Curso | Seminario de Complementación Práctica II (PIAD-530) |
| NRC / sección | 53384 · SNT26-1 |
| Carrera | Ingeniería de Software con Inteligencia Artificial · Semestre V |
| Docente | Ing. Mtro. Christian Arévalo Jesús |
| Autor | Danilo Said Bardales Panduro |

## Arquitectura

El entrenamiento ocurre una vez. Django carga los artefactos y responde cada consulta sin volver a entrenar. La API de predicción es un servicio aparte del CRUD.

```mermaid
flowchart LR
  mysql[(MySQL)] --> csv[viajes.csv]
  csv --> colab[Colab entrena]
  colab --> arte[modelo, preprocesador y metadata]
  arte --> api["Django POST /api/predecir/"]
  api --> react[React · Estimar tiempo]
```

## Stack

| Capa | Tecnología |
|---|---|
| Datos | MySQL 8. Exportación con `ml/exportar.sql`. |
| Entrenamiento | Google Colab, pandas, scikit-learn, TensorFlow y Keras. Cuaderno `ml/S05_T07_Entrenamiento_Equipo.ipynb`. |
| API | Python 3.12, Django 5.2, Django REST Framework y django-cors-headers. |
| Frontend | React 19 y Vite 7, en `http://localhost:5173`. |
| Modelo de prueba | TensorFlow 2.21.0, Keras 3.15.1, scikit-learn 1.9.1, NumPy 2.5.5, pandas 3.1.1 y joblib 1.6.0. |

## Instalación y ejecución en Windows

Hace falta Python 3.12 y Node.js compatible con Vite 7. Para entrenar con viajes reales hace falta acceso a MySQL y a esos registros. Abre dos terminales desde la raíz del proyecto.

### Terminal 1: API Django

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r .\riorutas-ml\requirements.txt
python .\riorutas-ml\manage.py runserver 8000
```

La API queda en `http://localhost:8000`. La primera predicción tarda unos segundos: ahí se carga el modelo. Las siguientes usan la caché.

### Terminal 2: frontend

```powershell
Set-Location .\frontend
npm ci
npm run dev
```

Abre `http://localhost:5173`. Por defecto el frontend consulta `http://localhost:8000`. Si la API está en otra dirección, configura `VITE_ML_URL` en `frontend/.env` usando `frontend/.env.example`.

### Pruebas y compilación

```powershell
.\.venv\Scripts\python.exe .\riorutas-ml\manage.py test prediccion
Set-Location .\frontend
npm run build
```

### Volver a entrenar con datos reales

1. Revisa y adapta `ml/exportar.sql` al esquema de MySQL. Si `viaje` no tiene `sentido` ni `temporada`, ejecuta antes `ml/migracion_sentido_temporada.sql`. Exporta solo los campos del entrenamiento como `viajes.csv`. No incluyas nombres de pasajeros ni otros datos personales.
2. Ejecuta `ml/S05_T07_Entrenamiento_Equipo.ipynb` en Colab con el CSV real. El cuaderno pide al menos 300 filas válidas y solo exporta el modelo si su MAE de prueba es menor que la de la base.
3. Descarga `riorutas-artefactos.zip` y extrae los archivos en `riorutas-ml/prediccion/modelos/`, en lugar de los de prueba.
4. Instala las versiones que el cuaderno deja en `requirements.txt`. Tienen que coincidir TensorFlow, Keras, scikit-learn, NumPy y pandas con las del entrenamiento.
5. Reinicia Django. Con `modelo_tiempo.keras`, `preprocesador.joblib` y `metadata.json`, la API usa el modelo y `/api/rutas/` ofrece las rutas del entrenamiento.

El repositorio ya incluye `ml/viajes.csv` (columna `fuente = DATOS_DE_PRUEBA`) y los artefactos de `riorutas-ml/prediccion/modelos/`. Sirven para ensayar. `python ml/generar_viajes_prueba.py` los regenera. Hay que reemplazarlos con la exportación de MySQL y la salida de Colab. No publiques datos personales.

Si los artefactos no están, la API puede devolver un tiempo publicado para una ruta y embarcación conocidas. Ese valor no se ajusta por la distancia, el sentido ni la temporada. En otras combinaciones responde una estimación referencial con una velocidad supuesta. Eso no es una predicción entrenada.

## API

| Método | Ruta | Descripción |
|---|---|---|
| `GET` | `/api/rutas/` | Rutas del entrenamiento. Si no hay modelo, usa las rutas publicadas disponibles. |
| `POST` | `/api/predecir/` | Recibe un viaje y devuelve la duración estimada, el margen y la versión. |
| `GET` | `/api/modelo/` | Metadatos del modelo cuando está instalado. |

CORS permite `http://localhost:5173`.

Petición de ejemplo:

```http
POST http://localhost:8000/api/predecir/
Content-Type: application/json
```

```json
{
  "origen": "iquitos",
  "destino": "nauta",
  "tipo_embarcacion": "lancha",
  "sentido": "bajada",
  "temporada": "creciente",
  "distancia_km": 120
}
```

Respuesta real del modelo de prueba (`200`):

```json
{
  "horas_estimadas": 11.2,
  "mae_horas": 1.4773,
  "version_modelo": "1.0"
}
```

Al ser inválido nos responde `400` y obviamente nombra el campo. Esta petición omite el destino, al usar un tipo y un sentido que no existen ademas que la distancia es menor que 1:

```json
{
  "origen": "Iquitos",
  "tipo_embarcacion": "bote",
  "sentido": "lateral",
  "temporada": "creciente",
  "distancia_km": 0
}
```

```json
{
  "destino": ["Este campo es requerido."],
  "tipo_embarcacion": ["\"bote\" no es una elección válida."],
  "sentido": ["\"lateral\" no es una elección válida."],
  "distancia_km": ["Asegúrese de que este valor es mayor o igual a 1."]
}
```

Los valores admitidos son `lancha`, `rapido` o `ferry`; `surcada` o `bajada`; `creciente` o `vaciante`. La distancia va de 1 a 3000 km.

## Resultados del modelo

Cifras del modelo de prueba entrenado con `ml/viajes.csv` (`fuente = DATOS_DE_PRUEBA`). En `metadata.json` el MAE del modelo es 1,4773 h y el de la base 18,3249 h; la tabla los muestra redondeados. Se reemplazan con los resultados de Colab cuando el equipo entrene con los viajes de MySQL.

| Métrica | Resultado |
|---|---|
| Viajes válidos | 480 (datos de prueba) |
| MAE del modelo | 1,48 h (datos de prueba) |
| MAE de la línea base | 18,32 h (datos de prueba) |
| ¿La MAE del modelo es menor que la base? | Sí (1,48 h es menor que 18,32 h), con datos de prueba |

La base predice siempre el promedio de las duraciones de entrenamiento. La red es la del cuaderno: 64 y 32 unidades ReLU, salida softplus, Adam, error cuadrático y parada anticipada.

![Curva de pérdida del entrenamiento de prueba](docs/img/curva-perdida.png)

![Duración real frente a la estimada en el conjunto de prueba](docs/img/real-vs-predicho.png)

La curva corresponde al entrenamiento de prueba (semilla 42, misma red). El gráfico de dispersión usa el modelo guardado en el repositorio, sobre las filas de prueba.

## Estructura de carpetas

```text
.
├── README.md
├── T07_RioRutas_instrucciones_copilot.md
├── docs/img/
│   ├── estimar-tiempo.png
│   ├── curva-perdida.png
│   └── real-vs-predicho.png
├── frontend/
│   ├── src/pages/EstimarTiempo.jsx
│   ├── src/main.jsx
│   └── .env.example
├── ml/
│   ├── S05_T07_Entrenamiento_Equipo.ipynb
│   ├── exportar.sql
│   ├── generar_viajes_prueba.py
│   ├── migracion_sentido_temporada.sql
│   ├── semilla_viajes_prueba.sql
│   ├── solicitud_datos_apn.md
│   └── viajes.csv
└── riorutas-ml/
    ├── manage.py
    ├── requirements.txt
    ├── config/
    └── prediccion/
        ├── ml.py
        ├── serializers.py
        ├── views.py
        ├── tests.py
        └── modelos/
            ├── modelo_tiempo.keras
            ├── preprocesador.joblib
            └── metadata.json
```

## Preguntas

**¿Qué significa una MAE de unos 1,5 h para un pasajero?**

La llegada estimada suele equivocarse en alrededor de una hora y media. Conviene salir con ese margen: la cifra orienta el viaje eso quiere decir que no es un horario exacto.

**¿Por qué el preprocesador se guarda aparte y no se vuelve a entrenar en Django?**

En el entrenamiento aprendió las categorías del one-hot y la media y la desviación de la distancia. en  Django solo aplica esa misma transformación a cada consulta. Es decir debemos ajustarlo de nuevo con una fila si cambiará de escala y la red recibiría números distintos de los que vio al entrenar.

**¿Qué pasa si alguien pide una ruta que no estaba en el entrenamiento?**

El `OneHotEncoder` usa `handle_unknown="ignore"`: una categoría nueva no rompe la transformación; sus columnas quedan en cero. La estimación se apoya entonces en la distancia y en el resto de variables, y es menos confiable. Además, si el par origen–destino no figura en `rutas_entrenamiento` de `metadata.json`, la API responde 400.

## Declaración de uso de IA

- Herramienta(s): GitHub Copilot (versión gratuita).
- Para qué la usamos (pasos concretos): Le pedimos que generara y ajustara el código de la API Django de predicción, la página React «Estimar tiempo», el cuaderno de entrenamiento, el script de datos de prueba, las pruebas, los pines de `requirements.txt` y la redacción de este README. Con esa ayuda implementamos la carga de rutas desde la API, mejoramos la interfaz, escribimos las pruebas y preparamos la documentación.
- Qué parte del código o del texto vino de la IA: De GitHub Copilot (versión gratuita) salieron `ml/generar_viajes_prueba.py`, el `ml/viajes.csv` de prueba, `ml/semilla_viajes_prueba.sql`, `ml/migracion_sentido_temporada.sql`, los artefactos del modelo de prueba en `riorutas-ml/prediccion/modelos/`, las pruebas de predicción en `riorutas-ml/prediccion/tests.py`, los pines de TensorFlow, Keras, scikit-learn, NumPy, pandas y joblib en `requirements.txt`, y la redacción de este README. También vino de esa ayuda la carga de rutas desde la API, los ajustes de la interfaz, las pruebas y la documentación.
- Cómo verificamos que funcionaba: Ejecutamos `manage.py test prediccion` y pasaron las 4 pruebas. El frontend compiló con `npm run build`. La petición POST de ejemplo (Iquitos, Nauta, lancha, bajada, creciente, 120 km) respondió `{"horas_estimadas": 11.2, "mae_horas": 1.4773, "version_modelo": "1.0"}`. Con los datos de prueba, el MAE del modelo fue 1,48 h y el de la base 18,32 h.
- Qué cambiamos de lo que propuso: Revisamos los nombres de los campos y las rutas de Loreto, y aclaramos que los datos y el modelo son de prueba y que se reemplazarán con los reales de Colab. Si el equipo cambió algo más, debe ajustarlo en este apartado.
