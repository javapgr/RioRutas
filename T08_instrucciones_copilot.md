# T08 · Clasificador de embarcaciones (Teachable Machine) — RíoRutas

Instrucciones para el agente. Repo: `javapgr/RioRutas`, rama `t08-clasificador-embarcaciones`.
Entrega: viernes 4/12/2026.

## Reglas de trabajo

- Responde corto y directo, en español informal.
- No digas "listo" sin evidencia. Después de cada paso corre el comando de verificación y pega la salida real.
- Formato de reporte por cada fix: **problema → causa → fix (archivo) → salida real de verificación → estado**.
- No borres nada de la T07 (`riorutas-ml/prediccion`, `/api/predecir/`, `/api/modelo/`). Solo agrega.
- Si algo del PDF no compila o no existe, dilo y propón el cambio. No lo inventes ni lo tapes.

## Objetivo

El usuario elige una foto y ve «Rápido · 92 %» en la **web (React + TensorFlow.js)** y en **Android (Kotlin + LiteRT)**. La clasificación ocurre en el dispositivo. La foto **nunca** se envía al servidor. A Django solo llega `{tipo, confianza, origen}` y se guarda en un historial.

## Pre-requisito

La rama debe contener la API de la T07 (`riorutas-ml/`, con `corsheaders` configurado y `runserver 8000` funcionando). Si no está, mergear la rama de la T07 primero.

Verificar:
```bash
cd riorutas-ml && python manage.py check
```

## Lo que hace el humano (NO lo hagas tú)

- Fotos propias: 4 clases (`lancha`, `rapido`, `ferry`, `otro`), mínimo 60 por clase + 10 de prueba por clase aparte.
- Entrenar en Teachable Machine (Image Project → Standard, 50 épocas, batch 16, lr 0.001).
- Exportar **TensorFlow.js** y **TensorFlow Lite → Floating point** (no cuantizado).
- Capturas de precisión por clase y matriz de confusión, tabla de aciertos de las 40 fotos.
- Video de máx. 3 min: `S#_T08_Video_<Apellidos>.mp4`.

Tú trabajas con placeholders hasta que estén los archivos del modelo.

## Paso 1 · Backend Django: app `vision`

```bash
cd riorutas-ml
python manage.py startapp vision
```

`vision/models.py`
```python
from django.db import models

class Clasificacion(models.Model):
    TIPOS = [("lancha", "Lancha"), ("rapido", "Rápido"), ("ferry", "Ferry"), ("otro", "Otro")]
    ORIGENES = [("web", "Web"), ("android", "Android")]
    tipo = models.CharField(max_length=20, choices=TIPOS)
    confianza = models.FloatField()
    origen = models.CharField(max_length=10, choices=ORIGENES)
    creado = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-creado"]
```

`vision/serializers.py`
```python
from rest_framework import serializers
from .models import Clasificacion

class ClasificacionSerializer(serializers.ModelSerializer):
    class Meta:
        model = Clasificacion
        fields = ["id", "tipo", "confianza", "origen", "creado"]
        read_only_fields = ["id", "creado"]

    def validate_confianza(self, v):
        if not 0 <= v <= 1:
            raise serializers.ValidationError("Debe estar entre 0 y 1.")
        return v
```

`vision/views.py`
```python
from rest_framework import viewsets
from .models import Clasificacion
from .serializers import ClasificacionSerializer

class ClasificacionViewSet(viewsets.ModelViewSet):
    queryset = Clasificacion.objects.all()
    serializer_class = ClasificacionSerializer
    http_method_names = ["get", "post"]  # solo listar y registrar
```

`config/urls.py` (sin borrar las rutas de la T07):
```python
from rest_framework.routers import DefaultRouter
from vision.views import ClasificacionViewSet

router = DefaultRouter()
router.register("api/clasificaciones", ClasificacionViewSet)
urlpatterns += router.urls
```

`config/settings.py`:
- Agregar `"vision"` a `INSTALLED_APPS`.
- `ALLOWED_HOSTS = ["localhost", "127.0.0.1", "10.0.2.2"]`

`vision/admin.py`: registrar `Clasificacion`.

```bash
python manage.py makemigrations vision
python manage.py migrate
```

### Verificación (pegar salida real)
```bash
python manage.py runserver 8000
# en otra terminal:
curl -i -X POST http://localhost:8000/api/clasificaciones/ -H "Content-Type: application/json" -d "{\"tipo\":\"lancha\",\"confianza\":0.9,\"origen\":\"web\"}"   # espera 201
curl -i -X POST http://localhost:8000/api/clasificaciones/ -H "Content-Type: application/json" -d "{\"tipo\":\"lancha\",\"confianza\":1.5,\"origen\":\"web\"}"   # espera 400
curl -i -X POST http://localhost:8000/api/clasificaciones/ -H "Content-Type: application/json" -d "{\"tipo\":\"Lancha\",\"confianza\":0.5,\"origen\":\"web\"}"   # espera 400 (mayúscula)
curl -i http://localhost:8000/api/clasificaciones/   # espera 200 con la lista
curl -i -X DELETE http://localhost:8000/api/clasificaciones/1/   # espera 405
```

## Paso 2 · React: `ClasificarFoto.jsx`

- `npm install @tensorflow/tfjs`
- Modelo exportado (TF.js) en `frontend/public/modelo-embarcaciones/` (`model.json`, `metadata.json`, `weights.bin`).
- `.env` del frontend: `VITE_ML_URL=http://localhost:8000` (ya existe por la T07).
- Crear `frontend/src/pages/ClasificarFoto.jsx`, ruta `/clasificar` y enlace en el menú.

Lógica obligatoria (igual que Teachable Machine):
1. Cargar `tf.loadLayersModel("/modelo-embarcaciones/model.json")` y `metadata.json` (`labels`).
2. Al cargar la `<img>`: `tf.browser.fromPixels` → **recorte cuadrado al centro** → `resizeBilinear([224,224])` → `toFloat().div(127.5).sub(1)` → `expandDims(0)` → `predict`.
3. Todo dentro de `tf.tidy`, y `dispose()` de la salida.
4. Mostrar `«tipo · NN %»`.
5. `POST` a `${VITE_ML_URL}/api/clasificaciones/` con `{tipo, confianza, origen: "web"}`. **No enviar la foto.**
6. Mostrar las últimas 5 clasificaciones (`GET`), con origen.
7. Deshabilitar el input mientras el modelo carga.

Mejoras que sí quiero (además del PDF): manejar errores de `fetch` con mensaje visible (como en `EstimarTiempo.jsx` de la T07) y que `cargarHistorial` no reviente si la API responde error.

### Verificación
```bash
cd frontend && npm run build
```
- Pegar salida del build.
- Abrir `/clasificar`, subir una foto, mostrar que sale el resultado y que aparece en el historial (`GET /api/clasificaciones/` con `origen: "web"`).
- Si `model.json` da 404, revisar ruta en `public/modelo-embarcaciones/`.

## Paso 3 · Android: Kotlin + LiteRT

Archivos del modelo TF Lite en `android/app/src/main/assets/`: `model_unquant.tflite` y `labels.txt` (formato `0 lancha`).

`app/build.gradle.kts`:
```kotlin
android {
    androidResources { noCompress += "tflite" }
}
dependencies {
    implementation("com.google.ai.edge.litert:litert:2.3.0")
}
```

`AndroidManifest.xml`: permiso `INTERNET` y, **solo en desarrollo**, `android:usesCleartextTraffic="true"` en `<application>`.

> Si el import `org.tensorflow.lite.Interpreter` no resuelve con `litert:2.3.0`, revisa la guía de migración de LiteRT, ajusta el import/dependencia y repórtalo. No dejes un código que no compila.

`vision/ClasificadorEmbarcaciones.kt` (entrada float32 `1×224×224×3`, normalizada a **[-1, 1]**):
```kotlin
class ClasificadorEmbarcaciones(context: Context) {
    private val etiquetas = context.assets.open("labels.txt").bufferedReader()
        .readLines().filter { it.isNotBlank() }
        .map { it.substringAfter(' ') }            // "0 lancha" -> "lancha"
    private val interprete = Interpreter(cargarModelo(context))

    private fun cargarModelo(context: Context): ByteBuffer {
        val fd = context.assets.openFd("model_unquant.tflite")
        return FileInputStream(fd.fileDescriptor).channel.use {
            it.map(FileChannel.MapMode.READ_ONLY, fd.startOffset, fd.declaredLength)
        }
    }

    fun clasificar(foto: Bitmap): Pair<String, Float> {
        val lado = minOf(foto.width, foto.height)   // recorte cuadrado al centro
        val recorte = Bitmap.createBitmap(foto, (foto.width - lado) / 2, (foto.height - lado) / 2, lado, lado)
        val img = Bitmap.createScaledBitmap(recorte, 224, 224, true)
        val entrada = ByteBuffer.allocateDirect(224 * 224 * 3 * 4).order(ByteOrder.nativeOrder())
        val pixeles = IntArray(224 * 224)
        img.getPixels(pixeles, 0, 224, 0, 0, 224, 224)
        for (p in pixeles) {
            entrada.putFloat(((p shr 16 and 0xFF) - 127.5f) / 127.5f)
            entrada.putFloat(((p shr 8 and 0xFF) - 127.5f) / 127.5f)
            entrada.putFloat(((p and 0xFF) - 127.5f) / 127.5f)
        }
        val salida = Array(1) { FloatArray(etiquetas.size) }
        interprete.run(entrada, salida)
        val i = salida[0].indices.maxBy { salida[0][it] }
        return etiquetas[i] to salida[0][i]
    }

    fun cerrar() = interprete.close()
}
```
Imports: `android.content.Context`, `android.graphics.Bitmap`, `org.tensorflow.lite.Interpreter`, `java.io.FileInputStream`, `java.nio.ByteBuffer`, `java.nio.ByteOrder`, `java.nio.channels.FileChannel`.

Retrofit:
```kotlin
data class ClasificacionDto(val tipo: String, val confianza: Float, val origen: String = "android")

interface VisionApi {
    @POST("api/clasificaciones/")
    suspend fun registrar(@Body c: ClasificacionDto): ClasificacionDto
}
```

Pantalla `ClasificarActivity` + `activity_clasificar.xml` con ViewBinding: `imgFoto` (ImageView), `btnElegir` (Button), `txtResultado` (TextView).
- Elegir foto con `ActivityResultContracts.PickVisualMedia` (solo imágenes).
- Clasificar en `Dispatchers.Default`, mostrar `"%s · %.0f %%"`.
- Registrar en la API con `runCatching`; si falla, `Toast` con el error.
- Base URL del emulador: `http://10.0.2.2:8000/` (celular físico: IP de la PC y `runserver 0.0.0.0:8000`).
- `onDestroy` → `clasificador.cerrar()`.

**Arquitectura obligatoria (la pide el docente):** NO dejar Retrofit en la Activity. Moverlo al **repositorio + ViewModel**, igual que el resto de la app RíoRutas. Revisa cómo está hecho en el proyecto y sigue el mismo patrón. Registrar `ClasificarActivity` en el manifest y agregar un acceso desde la app.

### Verificación
```bash
cd android && ./gradlew assembleDebug
```
- Pegar la salida del build.
- En emulador: elegir foto, ver «tipo · NN %», y confirmar con `GET /api/clasificaciones/` que quedó un registro con `origen: "android"`.

## Paso 4 · Repositorio y README

Estructura nueva:
```
riorutas/
├── ml/teachable-machine/          # capturas de precisión y matriz de confusión
├── riorutas-ml/vision/
├── frontend/public/modelo-embarcaciones/
├── frontend/src/pages/ClasificarFoto.jsx
└── android/app/src/main/
    ├── assets/                    # model_unquant.tflite, labels.txt
    └── java/.../vision/           # ClasificadorEmbarcaciones.kt, ClasificarActivity.kt
```

README (agregar, sin borrar lo de la T07):
- Enlace al proyecto de Teachable Machine (Drive) + capturas.
- Tabla de aciertos en las 40 fotos de prueba, por clase.
- Cómo levantar Django, React y Android.
- Sección **«Declaración de uso de IA»** con la plantilla de la T07 + la línea: *«¿La IA nos ayudó a elegir o etiquetar fotos? Sí o no, y cómo»*. Debe ser honesta con lo que se hizo de verdad.

## Errores frecuentes

| Síntoma | Causa | Solución |
|---|---|---|
| React: 404 en `model.json` | Ruta mal o fuera de `public/` | `public/modelo-embarcaciones/` |
| Android siempre da la misma clase | Sin normalizar a [-1, 1] o modelo cuantizado | Exportar Floating point y revisar el bucle de píxeles |
| `Cannot copy to a TensorFlowLite tensor ... bytes` | ByteBuffer ≠ 224×224×3×4 | Revisar tamaño y 4 bytes por canal |
| `DisallowedHost` desde el emulador | Falta `10.0.2.2` | `ALLOWED_HOSTS` |
| `CLEARTEXT communication not permitted` | Android bloquea HTTP | `usesCleartextTraffic="true"` solo en desarrollo |
| API responde 400 con tipo inexistente | Clase con tilde o mayúscula | Renombrar en TM, reentrenar y exportar |
| Celular físico no conecta | `10.0.2.2` solo existe en el emulador | IP de la PC + `runserver 0.0.0.0:8000` |

## Rúbrica (20 pts). Sin video no se califica

- Dataset (3) · Entrenamiento y evaluación (4) · React (4) · Android (5) · API Django (2) · Repo, video y declaración de IA (2).

## Preguntas de sustentación (preparar respuesta)

1. ¿Por qué la foto nunca se envía al servidor?
2. ¿Qué clase confunde más su modelo y por qué?
3. ¿Qué ocurre si en Android no se normaliza la imagen a [-1, 1]?