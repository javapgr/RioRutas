# RíoRutas · T08 Clasificador de embarcaciones

[![Python 3.12](https://img.shields.io/badge/Python-3.12-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![Django 5.2](https://img.shields.io/badge/Django-5.2-092E20?logo=django&logoColor=white)](https://www.djangoproject.com/)
[![React 19](https://img.shields.io/badge/React-19-149ECA?logo=react&logoColor=white)](https://react.dev/)
[![TensorFlow.js](https://img.shields.io/badge/TensorFlow.js-TFJS-FF6F00?logo=tensorflow&logoColor=white)](https://www.tensorflow.org/js)
[![LiteRT](https://img.shields.io/badge/LiteRT-2.3.0-FF6F00)](https://ai.google.dev/edge/litert)

Clasifica una foto de embarcación en el navegador (React + TensorFlow.js) o en el celular (Kotlin + LiteRT). La imagen **no sale del dispositivo**. Django solo guarda `{tipo, confianza, origen}` en el historial.

## Equipo y curso

| | |
|---|---|
| Curso | Seminario de Complementación Práctica II (PIAD-530) |
| NRC / sección | 53384 · SNT26-1 |
| Carrera | Ingeniería de Software con Inteligencia Artificial · Semestre V |
| Docente | Ing. Mtro. Christian Arévalo Jesús |
| Autor | Danilo Said Bardales Panduro |
| Rama | `t08-clasificador-embarcaciones` |

## Arquitectura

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

Clases (sin tildes, minúsculas): `lancha`, `rapido`, `ferry`, `otro`.

Vista previa en Teachable Machine: el modelo reconoce una lancha con 100 % de confianza.

![Vista previa en Teachable Machine: lancha al 100 %](ml/teachable-machine/vista-previa-lancha.png)

## Stack

| Capa | Tecnología |
|---|---|
| Entrenamiento | Teachable Machine (Image Project · Standard) |
| API | Django 5.2 + DRF · app `vision` · `GET/POST /api/clasificaciones/` |
| Web | React 19 + Vite 7 + TensorFlow.js · ruta `/clasificar` |
| Android | Kotlin, ViewBinding, Retrofit, LiteRT 2.3.0 |

## Dónde va cada archivo del modelo

| Exportación en Teachable Machine | Archivos | Carpeta |
|---|---|---|
| Tensorflow.js → Download | `model.json`, `metadata.json`, `weights.bin` | `frontend/public/modelo-embarcaciones/` |
| Tensorflow Lite → Floating point → Download | `model_unquant.tflite`, `labels.txt` | `android/app/src/main/assets/` |

No uses el modelo cuantizado. Web y Android normalizan cada canal a [-1, 1].

Capturas en `ml/teachable-machine/` (`vista-previa-lancha.png`, `precision-por-clase.png`, `matriz-confusion.png`).

## Entrenar

1. En [Teachable Machine](https://teachablemachine.withgoogle.com/) → Image Project → Standard.
2. Cuatro clases con los nombres de arriba. Mínimo 60 fotos propias por clase. Aparta 10 de prueba por clase.
3. Advanced: 50 épocas, batch 16, learning rate 0.001. Train Model.
4. Under the hood → guarda precisión por clase y matriz de confusión.
5. Exporta Tensorflow.js y Tensorflow Lite (Floating point). Cópialos a las carpetas de arriba.
6. Save project to Drive.

Enlace al proyecto en Drive: pendiente.

## Ejecutar en Windows

### Terminal 1 · API Django

```powershell
.\.venv\Scripts\Activate.ps1
python .\riorutas-ml\manage.py migrate
python .\riorutas-ml\manage.py runserver 8000
```

### Terminal 2 · frontend

```powershell
Set-Location .\frontend
npm ci
npm run dev
```

Abre `http://localhost:5173/clasificar`. Elige una foto → «Rápido · 92 %» y fila en historial con origen `web`.

### Android

Android Studio → Open carpeta `android` → Run en emulador. Base URL: `http://10.0.2.2:8000/`.

Celular físico: `runserver 0.0.0.0:8000` + IP de la PC en `ALLOWED_HOSTS` y en `ApiRioRutas.kt`.

```powershell
Set-Location .\android
.\gradlew.bat :app:assembleDebug
```

## API (T08)

| Método | Ruta | Descripción |
|---|---|---|
| `GET` | `/api/clasificaciones/` | Historial (más reciente primero) |
| `POST` | `/api/clasificaciones/` | Registra `{tipo, confianza, origen}`. No recibe la foto. |

CORS: `http://localhost:5173`. Hosts: `localhost`, `127.0.0.1`, `10.0.2.2`.

## Estructura

```text
.
├── README.md
├── frontend/
│   ├── public/modelo-embarcaciones/   # model.json, metadata.json, weights.bin
│   └── src/pages/ClasificarFoto.jsx
├── ml/teachable-machine/              # capturas TM
├── android/app/src/main/
│   ├── assets/                        # model_unquant.tflite, labels.txt
│   └── java/.../vision/
└── riorutas-ml/vision/                # historial Django
```

## Resultados del clasificador

Precisión por clase (`ml/teachable-machine/precision-por-clase.png`):

| Clase | Precisión |
|---|---|
| lancha | Pendiente |
| rapido | Pendiente |
| ferry | Pendiente |
| otro | Pendiente |

Matriz de confusión (`ml/teachable-machine/matriz-confusion.png`):

|  | lancha | rapido | ferry | otro |
|---|---|---|---|---|
| lancha | Pendiente | Pendiente | Pendiente | Pendiente |
| rapido | Pendiente | Pendiente | Pendiente | Pendiente |
| ferry | Pendiente | Pendiente | Pendiente | Pendiente |
| otro | Pendiente | Pendiente | Pendiente | Pendiente |

40 fotos de prueba (10 por clase):

| Clase | Fotos | Aciertos | Precisión |
|---|---|---|---|
| lancha | 10 | Pendiente | Pendiente |
| rapido | 10 | Pendiente | Pendiente |
| ferry | 10 | Pendiente | Pendiente |
| otro | 10 | Pendiente | Pendiente |
| Total | 40 | Pendiente | Pendiente |

## Video

`S05_T08_Video_<Apellidos>.mp4` (máx. 3 min): matriz de confusión → web clasificando → Android clasificando → historial con `web` y `android`.

Sustentación: ¿por qué la foto no va al servidor? ¿qué clase confunde más? ¿qué pasa si en Android no se normaliza a [-1, 1]?

## Declaración de uso de IA · T08

**50 % IA / 50 % propio.**

- Herramienta(s): GitHub Copilot y Cursor.
- Para qué: borrador de `vision`, endpoint de clasificaciones y estructura del README T08.
- De la IA (~50 %): modelo/serializer/admin de `vision`, plantilla README T08.
- Nuestro (~50 %): `ClasificarFoto.jsx`, `main.jsx`, Android (Activity/ViewModel/repo), entrenamiento y etiquetas en Teachable Machine.
- Verificación: `/clasificar` muestra clase + % y fila con origen `web` en `/api/clasificaciones/`.
- ¿La IA nos ayudó a elegir o etiquetar fotos? No. Fotos y etiquetas las preparamos nosotros.
