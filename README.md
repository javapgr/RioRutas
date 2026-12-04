# RíoRutas

![Python 3.12](https://img.shields.io/badge/Python-3.12-334155?style=flat-square&logo=python&logoColor=white)
![Django 5.2](https://img.shields.io/badge/Django-5.2-334155?style=flat-square&logo=django&logoColor=white)
![React 19](https://img.shields.io/badge/React-19-334155?style=flat-square&logo=react&logoColor=white)
![Kotlin](https://img.shields.io/badge/Kotlin-2.4.21-334155?style=flat-square&logo=kotlin&logoColor=white)

Aplicación web y Android para estimar la duración de viajes fluviales y clasificar embarcaciones a partir de fotografías.

## Panorama general

RíoRutas reúne dos consultas sobre el transporte fluvial amazónico. La estimación toma un par de puertos y las condiciones del viaje para devolver una duración aproximada. La clasificación identifica el tipo de embarcación a partir de una foto y permite consultar los resultados recientes desde ambos clientes.

## Funcionalidades

- **Estimación de viajes.** Usa el origen, el destino, la embarcación, el sentido, la temporada y la distancia. Android presenta el resultado en horas y minutos.
- **Clasificación de embarcaciones.** Reconoce cuatro clases: `lancha`, `rapido`, `ferry` y `otro`. Android admite fotos de la cámara y la galería, y la web admite archivos de imagen.
- **Inferencia local.** TensorFlow.js ejecuta el clasificador en el navegador y LiteRT lo ejecuta en Android. La foto permanece en el dispositivo.
- **Historial centralizado.** Django registra la clase, la confianza, el origen del resultado y la fecha de creación. Los clientes muestran las cinco clasificaciones más recientes.

## Arquitectura del sistema

```mermaid
flowchart LR
    TM["Teachable Machine"] --> TFJS["Modelo TensorFlow.js"]
    TM --> TFL["Modelo TFLite floating point"]
    TFJS --> WEB["Web · React"]
    TFL --> AND["Android · Kotlin"]
    WEB <-->|"Rutas, estimaciones e historial"| API["API REST · Django"]
    AND <-->|"Rutas, estimaciones e historial"| API
    API --> PRED["Modelo de duración · Keras y preprocesador"]
    API <-->|"Clasificaciones"| DB[("SQLite")]
```

La API ejecuta el modelo de duración. Cuando ese modelo no está disponible, consulta los tiempos publicados y, si tampoco encuentra una coincidencia, estima a partir de la distancia y una velocidad referencial ajustada por sentido y temporada.

## Stack tecnológico

| Capa | Tecnología | Versión o requisito | Responsabilidad |
| --- | --- | --- | --- |
| API REST | Python, Django, Django REST Framework | Python 3.12, Django 5.2.x, DRF ≥3.16 y <4 | Validar datos, estimar viajes y gestionar el historial |
| Persistencia local | SQLite | Motor configurado por Django | Guardar las clasificaciones |
| Web | React, Vite | 19.2.5, 7.3.2 | Interfaz web y servidor de desarrollo |
| Clasificación web | TensorFlow.js | 4.22.0 | Ejecutar el modelo en el navegador |
| Android | Kotlin, ViewBinding, Retrofit | Kotlin 2.4.21, Retrofit 2.11.0, SDK mínimo 24 | Interfaz nativa y consumo de la API |
| Clasificación Android | LiteRT | 2.3.0 | Ejecutar el modelo TFLite en el teléfono |
| Modelo de duración | TensorFlow, Keras, scikit-learn, joblib | 2.21.0, 3.15.1, 1.9.1, 1.6.0 | Entrenar, cargar y ejecutar el modelo y su preprocesador |
| Entrenamiento de imágenes | Teachable Machine | Image Project · Standard | Entrenar y exportar el clasificador |

## Capturas de la aplicación

**Teachable Machine · Vista previa del clasificador**

<img src="ml/teachable-machine/vista-previa-lancha.png" width="760" alt="Teachable Machine muestra una predicción de lancha con 100 % de confianza">

**Android · Estimación y clasificación**

| Estimar tiempo | Clasificar foto |
| :---: | :---: |
| <img src="docs/img/android-estimar-tiempo.jpeg" width="260" alt="Android muestra una estimación de 1 h 54 min para Indiana a Iquitos"> | <img src="docs/img/android-clasificar-foto.jpeg" width="260" alt="Android clasifica una foto como lancha con 99 % de confianza"> |

<details>
<summary>Historial y ayuda en Android</summary>

| Historial | Ayuda |
| :---: | :---: |
| <img src="docs/img/android-historial.jpeg" width="260" alt="Historial de clasificaciones hechas en Android y web"> | <img src="docs/img/android-ayuda-clasificacion.jpeg" width="260" alt="Diálogo que explica el procesamiento local de la fotografía"> |

</details>

## Flujo de machine learning

### Clasificación de imágenes

1. Crear un proyecto **Image Project → Standard** en Teachable Machine. Usar al menos 60 fotos propias por clase para entrenar y reservar 10 fotos adicionales por clase para la prueba independiente.
2. Ejecutar el entrenamiento con 50 épocas, batch de 16 y learning rate de 0,001. Guardar el proyecto en Drive y exportar desde **Under the hood** la precisión por clase y la matriz de confusión.
3. Exportar el modelo en los formatos de la tabla. Ambos clientes recortan la imagen al centro, ajustan el tamaño de entrada y normalizan los canales RGB al intervalo `[-1, 1]`. La clase con mayor puntuación se muestra junto a su confianza.

| Exportación | Archivos | Destino |
| --- | --- | --- |
| TensorFlow.js | `model.json`, `metadata.json`, `weights.bin` | `frontend/public/modelo-embarcaciones/` |
| TensorFlow Lite · Floating point | `model_unquant.tflite`, `labels.txt` | `android/app/src/main/assets/` |

El [cuaderno de estimación](ml/S05_T07_Entrenamiento_Equipo.ipynb) usa `viajes.csv`, separa los conjuntos de entrenamiento, validación y prueba, codifica variables categóricas con `OneHotEncoder` y escala las numéricas con `StandardScaler`. Exporta el modelo Keras, el preprocesador y los metadatos que consume Django.

## Referencia de la API

Base URL local: `http://localhost:8000`. Las solicitudes POST usan `Content-Type: application/json`.

| Método | Endpoint | Responsabilidad |
| --- | --- | --- |
| GET | `/api/rutas/` | Lista los pares de origen y destino disponibles |
| POST | `/api/predecir/` | Estima la duración del viaje en horas |
| GET | `/api/modelo/` | Devuelve los metadatos del modelo de duración |
| GET | `/api/clasificaciones/` | Lista las clasificaciones de la más reciente a la más antigua |
| POST | `/api/clasificaciones/` | Registra el resultado de una clasificación |
| GET | `/api/clasificaciones/{id}/` | Consulta una clasificación por ID |

### Estimar una duración

Cuerpo de `POST /api/predecir/`.

```json
{
  "origen": "iquitos",
  "destino": "nauta",
  "tipo_embarcacion": "lancha",
  "sentido": "bajada",
  "temporada": "creciente",
  "distancia_km": 100
}
```

Respuesta `200 OK` con el modelo de prueba incluido.

```json
{
  "horas_estimadas": 10.1,
  "mae_horas": 1.4773,
  "version_modelo": "1.0"
}
```

La distancia admite valores finitos entre 1 y 3000 km. Los sentidos aceptados son `bajada` y `surcada`. Android muestra `surcada` como **Subida**. Con el modelo activo, un par ajeno a las rutas de entrenamiento devuelve `400 Bad Request`. Las respuestas alternativas identifican el método como `publicado` o `referencial`.

### Registrar una clasificación

Cuerpo de `POST /api/clasificaciones/`.

```json
{
  "tipo": "lancha",
  "confianza": 0.99,
  "origen": "android"
}
```

Respuesta `201 Created` en la base de pruebas:

```json
{
  "id": 1,
  "tipo": "lancha",
  "confianza": 0.99,
  "origen": "android",
  "creado": "2026-12-04T02:10:18.405883-05:00"
}
```

La API genera `id` y `creado`. El campo `confianza` admite valores de 0 a 1 y `origen` admite `web` o `android`.

## Inicio rápido

Requisitos para Windows: Python 3.12 y Node.js 20.19 o posterior dentro de la rama 20, o Node.js 22.12 o posterior. Para Android, instala Android Studio o las herramientas del SDK, JDK 17 y Android SDK 35. El Gradle Wrapper usa Gradle 8.14.4.

### API

Desde la raíz del repositorio, en PowerShell:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r .\riorutas-ml\requirements.txt
python .\riorutas-ml\manage.py migrate
python .\riorutas-ml\manage.py runserver 8000
```

### Web

En otra terminal, desde la raíz:

```powershell
Set-Location .\frontend
npm ci
npm run dev
```

Abre `http://localhost:5173/estimar` o `http://localhost:5173/clasificar`. Vite usa `http://localhost:8000` como API por defecto. Para cambiarla, configura `VITE_ML_URL` como en [frontend/.env.example](frontend/.env.example).

## Despliegue en Android

### Emulador

Con Django activo, abre la carpeta `android` en Android Studio y ejecuta la app en un emulador. La URL predeterminada `http://10.0.2.2:8000/` apunta al equipo anfitrión.

### Teléfono por USB

Con Django activo en el puerto 8000, habilita la depuración USB y autoriza el equipo en el teléfono. Con `adb` en el PATH, ejecuta desde la raíz:

```powershell
adb devices
adb reverse tcp:8000 tcp:8000
Set-Location .\android
.\gradlew.bat :app:assembleDebug "-PriorutasApiBaseUrl=http://127.0.0.1:8000/"
adb install -r .\app\build\outputs\apk\debug\app-debug.apk
```

### Teléfono por Wi-Fi

Conecta ambos dispositivos a la misma red. Usa `ipconfig` para encontrar la IPv4 de la PC y reemplaza `192.168.101.2` en estos comandos. En la terminal de Django, desde la raíz y con el entorno virtual activo:

```powershell
$env:DJANGO_ALLOWED_HOSTS = 'localhost,127.0.0.1,10.0.2.2,192.168.101.2'
python .\riorutas-ml\manage.py runserver 0.0.0.0:8000
```

En otra terminal, desde la raíz:

```powershell
Set-Location .\android
.\gradlew.bat :app:assembleDebug "-PriorutasApiBaseUrl=http://192.168.101.2:8000/"
```

Instala `android/app/build/outputs/apk/debug/app-debug.apk` en el teléfono. Abre `http://192.168.101.2:8000/api/rutas/` desde su navegador para comprobar la conexión.

## Estructura del proyecto

```text
.
├── android/app/src/main/
│   ├── assets/                        # Modelo TFLite y etiquetas
│   ├── java/                          # Interfaz Android y clientes REST
│   └── res/                           # Layouts y recursos
├── docs/img/                          # Capturas y gráficos
├── frontend/
│   ├── public/modelo-embarcaciones/    # Modelo TensorFlow.js
│   └── src/pages/                      # Estimación y clasificación web
├── ml/                                # Datos de prueba y cuaderno de entrenamiento
└── riorutas-ml/
    ├── config/                        # Rutas y configuración de Django
    ├── prediccion/                    # Estimación y artefactos del modelo
    └── vision/                        # API y persistencia del historial
```

## Evaluación de modelos

### Clasificador de embarcaciones

| Clase | Fotos reservadas | Aciertos | Precisión por clase |
| --- | ---: | --- | --- |
| `lancha` | 10 | Pendiente | Pendiente |
| `rapido` | 10 | Pendiente | Pendiente |
| `ferry` | 10 | Pendiente | Pendiente |
| `otro` | 10 | Pendiente | Pendiente |
| **Total** | **40** | Pendiente | Pendiente |

La matriz de confusión y la captura de precisión por clase están pendientes. Sus nombres previstos son `ml/teachable-machine/matriz-confusion.png` y `ml/teachable-machine/precision-por-clase.png`. El enlace al proyecto de Drive también está pendiente.

La [vista previa de Teachable Machine](ml/teachable-machine/vista-previa-lancha.png) y las capturas de Android muestran la confianza de predicciones individuales. La evaluación global requiere comparar las predicciones con las etiquetas reales del conjunto independiente.

### Estimador de duración

Los metadatos del modelo de prueba v1.0 registran 480 viajes de prueba generados, de los cuales 96 forman el conjunto de evaluación. El MAE del modelo es **1,4773 h** y el del baseline que predice el promedio del entrenamiento es **18,3249 h**. Estas cifras corresponden a los datos de prueba del repositorio. El desempeño con viajes reales queda por confirmar.

## Decisiones técnicas

- **Inferencia local.** Los artefactos del clasificador se distribuyen con cada cliente. La clasificación puede ejecutarse una vez cargado el modelo aunque el servidor esté inaccesible.
- **Preprocesamiento equivalente.** Ambos clientes recortan la imagen al centro, la redimensionan a 224 × 224 y convierten cada canal con `pixel / 127.5 - 1`.
- **Modelo floating point.** Android usa la exportación `model_unquant.tflite` de Teachable Machine y el orden de clases definido en `labels.txt`.
- **Separación entre inferencia y almacenamiento.** La API recibe los metadatos de clasificación. La consulta y el registro del historial, así como la estimación de viajes, dependen de la conexión con Django.

## Entregables académicos

**Seminario de Complementación Práctica II (PIAD-530)** · NRC 53384 · SNT26-1.
Ingeniería de Software con Inteligencia Artificial · Semestre V.

Autor: Danilo Said Bardales Panduro · Docente: Ing. Mtro. Christian Arévalo Jesús.
Rama: `t08-clasificador-embarcaciones`.

- **Video.** `S05_T08_Video_<Apellidos>.mp4`, máximo 3 minutos. Mostrar la matriz de confusión, una clasificación en la web, una en Android y el historial con ambos orígenes.
- **Sustentación.** Explicar por qué la foto permanece en el dispositivo, qué clase presenta más confusiones y qué ocurre si Android omite la normalización a `[-1, 1]`.

### Declaración de uso de IA · T08

- **Herramientas.** GitHub Copilot versión gratis y OpenAI Codex.
- **Uso de GitHub Copilot.** Borrador de la app `vision`, endpoint de clasificaciones y estructura del README de la T08.
- **Uso de OpenAI Codex.** Implementación y ajustes de las pantallas de estimación y clasificación en Android, integración de la cámara, navegación y revisión técnica del README.
- **Aporte declarado de IA (~50 %).** Modelo, serializer y admin de `vision`, y plantilla del README de la T08.
- **Aporte propio declarado (~50 %).** `ClasificarFoto.jsx`, `main.jsx`, Android (Activity, ViewModel y repositorio), entrenamiento y etiquetas en Teachable Machine.
- **Verificación declarada.** La ruta `/clasificar` muestra la clase y su confianza. El historial de `/api/clasificaciones/` registra una fila con origen `web`.
- **Fotos y etiquetas.** El equipo las seleccionó y preparó por su cuenta, sin asistencia de IA.
