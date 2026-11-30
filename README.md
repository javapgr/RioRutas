# RíoRutas

[![Python 3.12](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![Django 5.2](https://img.shields.io/badge/Django-5.2-092E20?logo=django&logoColor=white)](https://www.djangoproject.com/)
[![Django REST Framework](https://img.shields.io/badge/DRF-3.16+-a30000)](https://www.django-rest-framework.org/)
[![React 19](https://img.shields.io/badge/React-19-149ECA?logo=react&logoColor=white)](https://react.dev/)
[![Vite](https://img.shields.io/badge/Vite-7-646CFF?logo=vite&logoColor=white)](https://vite.dev/)
[![TensorFlow / Keras](https://img.shields.io/badge/TensorFlow%2FKeras-2.21%20%2F%203.15-FF6F00?logo=tensorflow&logoColor=white)](https://www.tensorflow.org/)
[![TensorFlow.js](https://img.shields.io/badge/TensorFlow.js-TFJS-FF6F00?logo=tensorflow&logoColor=white)](https://www.tensorflow.org/js)
[![LiteRT](https://img.shields.io/badge/LiteRT-2.3.0-FF6F00)](https://ai.google.dev/edge/litert)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-1.9-F7931E?logo=scikitlearn&logoColor=white)](https://scikit-learn.org/)

Estima cuántas horas dura un viaje fluvial en Loreto según el origen, el destino, la embarcación, el sentido y la temporada. También clasifica una foto de embarcación en el navegador o en el celular: la imagen no sale del dispositivo y Django solo guarda la clase y la confianza.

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
| Frontend | React 19 y Vite 7, en `http://localhost:5173`. TensorFlow.js clasifica la foto en el navegador. |
| Móvil | Kotlin, ViewBinding, Coroutines, Retrofit y LiteRT `com.google.ai.edge.litert:litert:2.3.0`, en `android/`. |
| Modelo de prueba | TensorFlow 2.21.0, Keras 3.15.1, scikit-learn 1.9.1, NumPy 2.5.5, pandas 3.1.1 y joblib 1.6.0. El clasificador de fotos lo entrena el equipo en Teachable Machine. |

## Instalación y ejecución en Windows

Hace falta Python 3.12 y Node.js compatible con Vite 7. Para entrenar con viajes reales hace falta acceso a MySQL y a esos registros. Abre dos terminales desde la raíz del proyecto.

### Terminal 1: API Django

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r .\riorutas-ml\requirements.txt
python .\riorutas-ml\manage.py migrate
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
.\.venv\Scripts\python.exe .\riorutas-ml\manage.py test prediccion vision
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
| `GET` | `/api/clasificaciones/` | Historial de clasificaciones de fotos, de la más reciente a la más antigua. |
| `POST` | `/api/clasificaciones/` | Registra una clase, su confianza y el origen (`web` o `android`). No recibe la foto. |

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
│   ├── public/modelo-embarcaciones/   # model.json, metadata.json, weights.bin
│   ├── src/pages/EstimarTiempo.jsx
│   ├── src/pages/ClasificarFoto.jsx
│   ├── src/main.jsx
│   └── .env.example
├── ml/
│   ├── teachable-machine/             # capturas de precisión y matriz de confusión
│   ├── S05_T07_Entrenamiento_Equipo.ipynb
│   ├── exportar.sql
│   ├── generar_viajes_prueba.py
│   ├── migracion_sentido_temporada.sql
│   ├── semilla_viajes_prueba.sql
│   ├── solicitud_datos_apn.md
│   └── viajes.csv
├── android/
│   └── app/src/main/
│       ├── assets/                    # model_unquant.tflite, labels.txt
│       └── java/pe/edu/senati/riorutas/vision/
└── riorutas-ml/
    ├── manage.py
    ├── requirements.txt
    ├── config/
    ├── prediccion/
    │   ├── ml.py
    │   ├── serializers.py
    │   ├── views.py
    │   ├── tests.py
    │   └── modelos/
    │       ├── modelo_tiempo.keras
    │       ├── preprocesador.joblib
    │       └── metadata.json
    └── vision/
        ├── models.py
        ├── serializers.py
        ├── views.py
        ├── admin.py
        └── tests.py
```

## T08 · Clasificador de embarcaciones

La foto se clasifica en el dispositivo. Django solo recibe la clase y la confianza, y las guarda en el historial. El mismo modelo de Teachable Machine se exporta dos veces: TensorFlow.js para la web y TensorFlow Lite de punto flotante para Android.

```mermaid
flowchart LR
  tm[Teachable Machine] --> js[model.json + weights.bin]
  tm --> tflite[model_unquant.tflite]
  js --> react[React clasifica en el navegador]
  tflite --> cel[Android clasifica en el celular]
  react --> api["POST /api/clasificaciones/"]
  cel --> api
  api --> hist[(historial)]
```

Las clases, tal cual, sin tildes y en minúsculas: `lancha`, `rapido`, `ferry` y `otro`. `otro` cubre muelle vacío, río sin embarcaciones, calle o peque-peque, para que el modelo no responda «lancha» ante cualquier foto.

Vista previa en Teachable Machine: el modelo reconoce una lancha con 100 % de confianza.

![Vista previa en Teachable Machine: lancha al 100 %](ml/teachable-machine/vista-previa-lancha.png)

### Dónde va cada archivo del modelo

Todavía no están en el repositorio: se entrenan con fotos propias. Si faltan, la web y la app avisan y no clasifican.

| Exportación en Teachable Machine | Archivos | Carpeta |
|---|---|---|
| Tensorflow.js → Download | `model.json`, `metadata.json`, `weights.bin` | `frontend/public/modelo-embarcaciones/` |
| Tensorflow Lite → Floating point → Download | `model_unquant.tflite`, `labels.txt` | `android/app/src/main/assets/` |

No uses el modelo cuantizado. La web y Android normalizan cada canal a [-1, 1], que es lo que espera la exportación Floating point. Hay una nota igual en cada carpeta.

Las capturas de Teachable Machine van en `ml/teachable-machine/` (`vista-previa-lancha.png`, y luego `precision-por-clase.png` y `matriz-confusion.png` de Under the hood).

### Entrenar

1. En [Teachable Machine](https://teachablemachine.withgoogle.com/) elige Image Project y luego Standard image model.
2. Crea las cuatro clases con los nombres de arriba. Mínimo 60 fotos propias por clase, con distinto ángulo, distancia, hora y fondo. No subas las 10 fotos por clase que vas a usar de prueba. Evita rostros reconocibles.
3. En Advanced: 50 épocas, batch size 16, learning rate 0.001. Train Model.
4. Abre Under the hood y guarda la precisión por clase y la matriz de confusión.
5. Prueba las 40 fotos apartadas y completa la tabla de abajo.
6. Exporta los dos formatos y cópialos a las carpetas de la tabla.
7. Save project to Drive. Sin eso, al cerrar la pestaña se pierde el entrenamiento.

Enlace al proyecto guardado en Drive: pendiente.

### Ejecutar en Windows

La API de la T07 tiene que estar en marcha. `migrate` crea la tabla del historial. El emulador llama a la PC como `10.0.2.2`, y ese host ya está en `ALLOWED_HOSTS`. CORS sigue permitiendo `http://localhost:5173`.

Terminal 1, desde la raíz:

```powershell
.\.venv\Scripts\Activate.ps1
python .\riorutas-ml\manage.py migrate
python .\riorutas-ml\manage.py runserver 8000
```

Para revisar el historial en el navegador: `python .\riorutas-ml\manage.py createsuperuser` y abre `http://localhost:8000/admin/`.

Terminal 2:

```powershell
Set-Location .\frontend
npm ci
npm run dev
```

Abre `http://localhost:5173/clasificar`. Elige una foto. La página tiene que mostrar algo como «Rápido · 92 %» y la fila en «Últimas clasificaciones», con origen `web`.

Android Studio: File → Open y elige la carpeta `android`. Conecta un emulador y pulsa Run. El botón «Elegir foto» clasifica en el celular y envía el resultado a `http://10.0.2.2:8000/`. En el manifiesto, `usesCleartextTraffic` está activo solo porque el Django de desarrollo usa HTTP.

En un celular físico `10.0.2.2` no existe. Levanta la API con `python .\riorutas-ml\manage.py runserver 0.0.0.0:8000`, agrega la IP de la PC a `ALLOWED_HOSTS` y cámbiala en `android/app/src/main/java/pe/edu/senati/riorutas/vision/ApiRioRutas.kt`. El celular y la PC tienen que estar en la misma wifi.

Compilar el apk de depuración, con el SDK de Android instalado:

```powershell
Set-Location .\android
.\gradlew.bat :app:assembleDebug
```

### Resultados del clasificador

Cifras pendientes. Se completan con el modelo entrenado por el equipo, no con un modelo de prueba.

Precisión por clase, en Under the hood. Captura: `ml/teachable-machine/precision-por-clase.png`.

| Clase | Precisión |
|---|---|
| lancha | Pendiente |
| rapido | Pendiente |
| ferry | Pendiente |
| otro | Pendiente |

Matriz de confusión. Captura: `ml/teachable-machine/matriz-confusion.png`. Filas: clase real. Columnas: clase predicha.

|  | lancha | rapido | ferry | otro |
|---|---|---|---|---|
| lancha | Pendiente | Pendiente | Pendiente | Pendiente |
| rapido | Pendiente | Pendiente | Pendiente | Pendiente |
| ferry | Pendiente | Pendiente | Pendiente | Pendiente |
| otro | Pendiente | Pendiente | Pendiente | Pendiente |

Cuarenta fotos apartadas, diez por clase, que no entraron a Teachable Machine.

| Clase | Fotos de prueba | Aciertos | Precisión |
|---|---|---|---|
| lancha | 10 | Pendiente | Pendiente |
| rapido | 10 | Pendiente | Pendiente |
| ferry | 10 | Pendiente | Pendiente |
| otro | 10 | Pendiente | Pendiente |
| Total | 40 | Pendiente | Pendiente |

### Video de evidencia

Máximo 3 minutos, con el nombre `S05_T08_Video_<Apellidos>.mp4`. En este orden: la matriz de confusión en Teachable Machine, la web clasificando una foto que el modelo no vio, el celular o el emulador clasificando otra, y las dos filas en el historial con origen `web` y `android`.

Para la sustentación: por qué la foto nunca se envía al servidor, qué clase confunde más el modelo y por qué, y qué pasa en Android si no se normaliza la imagen a [-1, 1].

## Preguntas

**¿Qué significa una MAE de unos 1,5 h para un pasajero?**

La llegada estimada suele equivocarse en alrededor de una hora y media. Conviene salir con ese margen: la cifra orienta el viaje eso quiere decir que no es un horario exacto.

**¿Por qué el preprocesador se guarda aparte y no se vuelve a entrenar en Django?**

En el entrenamiento aprendió las categorías del one-hot y la media y la desviación de la distancia. en  Django solo aplica esa misma transformación a cada consulta. Es decir debemos ajustarlo de nuevo con una fila si cambiará de escala y la red recibiría números distintos de los que vio al entrenar.

**¿Qué pasa si alguien pide una ruta que no estaba en el entrenamiento?**

El `OneHotEncoder` usa `handle_unknown="ignore"`: una categoría nueva no rompe la transformación; sus columnas quedan en cero. La estimación se apoya entonces en la distancia y en el resto de variables, y es menos confiable. Además, si el par origen–destino no figura en `rutas_entrenamiento` de `metadata.json`, la API responde 400.

## Declaración de uso de IA

Estimamos el trabajo aproximado en **50 % con ayuda de IA** y **50 % escrito / reescrito por el estudiante**.

- Herramienta(s): GitHub Copilot (versión gratuita) y Cursor (asistencia puntual).
- Para qué la usamos (pasos concretos): Borrador inicial de la API Django, del cuaderno de entrenamiento, del script de datos de prueba, de las pruebas unitarias, de los pines en `requirements.txt` y de la estructura de este README. También pedimos ayuda para revisar errores al levantar el entorno (venv, dependencias, puertos).
- Qué parte del código o del texto vino de la IA (~50 %): `ml/generar_viajes_prueba.py`, `ml/viajes.csv` de prueba, `ml/semilla_viajes_prueba.sql`, `ml/migracion_sentido_temporada.sql`, artefactos de prueba en `riorutas-ml/prediccion/modelos/`, `riorutas-ml/prediccion/tests.py`, pines de TensorFlow/Keras/scikit-learn/NumPy/pandas/joblib en `requirements.txt`, serializers base y la redacción/plantilla del README.
- Qué parte escribimos o reescribimos nosotros (~50 %): pantallas React `EstimarTiempo.jsx`, `ClasificarFoto.jsx` y `main.jsx`, estilos en `styles.css`, lógica de predicción y fallback en `prediccion/views.py` y `prediccion/ml.py` (carga del modelo, rutas disponibles, tiempo publicado y estimación referencial). Ajustamos textos de la interfaz y comentarios para poder explicarlos en la sustentación.
- Cómo verificamos que funcionaba: `manage.py test prediccion` (4 pruebas OK). `npm run build` en el frontend. POST de ejemplo Iquitos→Nauta (lancha, bajada, creciente, 120 km) → `horas_estimadas: 11.2`, `mae_horas: 1.4773`, `version_modelo: "1.0"`. MAE modelo 1,48 h vs base 18,32 h (datos de prueba).
- Qué cambiamos de lo que propuso: Simplificamos el frontend (sin lazy load ni helpers de lujo), reordenamos el flujo de `predecir` (modelo → publicado → referencial) y dejamos claro en el README que datos/modelo son de prueba hasta entrenar con MySQL/Colab.

## Declaración de uso de IA · T08

Misma proporción aproximada: **50 % IA / 50 % propio**.

- Herramienta(s): GitHub Copilot (versión gratuita) y Cursor (asistencia puntual).
- Para qué la usamos (pasos concretos): Borrador del ViewSet/historial en Django (`vision`), del endpoint de clasificaciones y de la estructura del README T08. Consultas sobre normalización [-1, 1] de Teachable Machine y sobre cómo no enviar la foto al servidor.
- Qué parte del código o del texto vino de la IA (~50 %): modelo/serializer/admin de `vision`, plantilla de secciones T08 del README, recordatorios de carpetas `modelo-embarcaciones/` y `android/.../assets/`.
- Qué parte escribimos o reescribimos nosotros (~50 %): página `ClasificarFoto.jsx` (carga TF.js, recorte central, predicción en el navegador, POST solo de clase/confianza, historial), integración en `main.jsx` y estilos. Entrenamiento y etiquetado de fotos en Teachable Machine lo hace el equipo.
- Cómo verificamos que funcionaba: con el modelo exportado en `frontend/public/modelo-embarcaciones/`, la ruta `/clasificar` muestra clase + % y aparece una fila con origen `web` en `/api/clasificaciones/` (y en el admin). Si faltan los archivos del modelo, la página avisa y no clasifica.
- Qué cambiamos de lo que propuso: dejamos el flujo más lineal (elegir foto → `onLoad` clasifica → guardar resultado), mensajes de error en español simple y sin enviar la imagen al backend.
- ¿La IA nos ayudó a elegir o etiquetar fotos? No. Las fotos y las etiquetas (`lancha`, `rapido`, `ferry`, `otro`) las preparamos nosotros en Teachable Machine.
