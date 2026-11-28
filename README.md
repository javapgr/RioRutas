# RíoRutas

Aplicación para consultar estimaciones de duración de viajes fluviales. El frontend está hecho con React y Vite; la API de predicción está hecha con Django REST Framework.

## Estructura

- `frontend/`: formulario web para seleccionar ruta y consultar una estimación.
- `riorutas-ml/`: API Django y lógica de predicción.
- `ml/`: consulta de exportación, migración, semilla de prueba, cuaderno y solicitud de datos.

## Requisitos

- Python 3.12 recomendado para el flujo de entrenamiento descrito en la tarea.
- Node.js y npm compatibles con Vite 7.
- Para entrenar: acceso autorizado a MySQL y a datos históricos reales de viajes.

## Ejecutar localmente en Windows

Abre dos terminales desde la carpeta raíz del proyecto.

### Terminal 1: API Django

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r .\riorutas-ml\requirements.txt
python .\riorutas-ml\manage.py runserver 8000
```

La API estará disponible en `http://localhost:8000`.

### Terminal 2: frontend

```powershell
Set-Location .\frontend
npm ci
npm run dev
```

Abre `http://localhost:5173`. Por defecto, el frontend consulta la API en `http://localhost:8000`. Si la API está en otra dirección, configura `VITE_ML_URL` en `frontend/.env` usando como referencia `frontend/.env.example`.

## API

| Método | Ruta | Descripción |
|---|---|---|
| `GET` | `/api/rutas/` | Devuelve las rutas de entrenamiento; si no hay artefactos, usa las rutas publicadas disponibles. |
| `POST` | `/api/predecir/` | Recibe los datos de un viaje y devuelve una duración estimada. |
| `GET` | `/api/modelo/` | Devuelve los metadatos del modelo cuando está instalado. |

Ejemplo de solicitud:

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

Si todavía no se instalaron los artefactos del modelo, la API puede usar un tiempo publicado para una combinación conocida de ruta y embarcación. Ese valor no se ajusta por la distancia ingresada, sentido ni temporada. Para otras combinaciones responde una estimación referencial basada en una velocidad supuesta; no debe interpretarse como una predicción entrenada.

Con el modelo de prueba incluido, la misma petición responde así (la primera llamada tarda unos segundos porque carga el modelo; las siguientes usan la caché):

```json
{
  "horas_estimadas": 11.2,
  "mae_horas": 1.4773,
  "version_modelo": "1.0"
}
```

En la página, con el formato `es-PE`, eso se muestra como «≈ 11,2 h» y el margen de 1,4773 h queda en «1,48 h». Un cuerpo inválido (tipo de embarcación fuera de `lancha`, `rapido` o `ferry`, distancia fuera de 1 a 3000, o un campo ausente) responde `400` y el JSON nombra el campo que falló.

## Entrenamiento del modelo

1. Revisa y adapta `ml/exportar.sql` al esquema autorizado de MySQL. Si `viaje` no tiene `sentido` ni `temporada`, ejecuta antes `ml/migracion_sentido_temporada.sql`. Exporta únicamente los campos necesarios para el entrenamiento como `viajes.csv`; no incluyas nombres de pasajeros ni otros datos personales.
2. Si todavía no hay 300 viajes reales, `python ml/generar_viajes_prueba.py` regenera `ml/viajes.csv` y `ml/semilla_viajes_prueba.sql`. Esas filas llevan `fuente = DATOS_DE_PRUEBA` y no sustituyen la exportación de MySQL. El SQL de semilla solo debe correrse en una base de ensayo.
3. Ejecuta `ml/S05_T07_Entrenamiento_Equipo.ipynb` en Colab con el CSV real. El cuaderno requiere al menos 300 filas válidas y solo exporta el modelo si su MAE de prueba es menor que la MAE de la predicción base.
4. Descarga `riorutas-artefactos.zip` generado por el cuaderno y extrae sus archivos en `riorutas-ml/prediccion/modelos/`, reemplazando el modelo de prueba.
5. Instala las dependencias con versiones fijadas que el cuaderno genera en `requirements.txt`. Es importante conservar las mismas versiones de TensorFlow, Keras, scikit-learn, NumPy y pandas usadas durante el entrenamiento.
6. Reinicia Django. Al estar presentes `modelo_tiempo.keras`, `preprocesador.joblib` y `metadata.json`, la API cargará el modelo y `/api/rutas/` ofrecerá las rutas incluidas en sus datos de entrenamiento.

El repositorio incluye un `ml/viajes.csv` de prueba (480 filas) y los tres artefactos entrenados con ese archivo, para que `POST /api/predecir/` responda antes de tener la exportación real. Hay que reemplazarlos con el CSV de MySQL y la salida de Colab. No publiques datos personales.

## Pruebas y compilación

Desde la raíz del proyecto:

```powershell
.\.venv\Scripts\python.exe .\riorutas-ml\manage.py test prediccion
Set-Location .\frontend
npm run build
```

## Resultados del entrenamiento

Cifras del modelo de **prueba** incluido en el repositorio (misma red del cuaderno, `ml/viajes.csv` con `fuente = DATOS_DE_PRUEBA`, semilla 42). No son la nota: el equipo debe volver a llenar esta tabla después de Colab con los viajes de MySQL.

| Métrica | Resultado con datos de prueba |
|---|---|
| Viajes válidos | 480 |
| MAE del modelo | 1,4773 h |
| MAE de la línea base | 18,3249 h |
| ¿La MAE del modelo es menor que la base? | Sí (1,4773 < 18,3249) |

## Pendiente del equipo

- Exportar el `viajes.csv` real con `ml/exportar.sql` (y la migración, si hace falta).
- Correr el cuaderno en Colab, comprobar que el MAE del modelo siga bajo el de la base y sustituir los tres artefactos y los pines de `requirements.txt`.
- Grabar el video de máximo 3 minutos: `S#_T07_Video_<Apellidos>.mp4` (Colab con las dos MAE, Postman y dos estimaciones en React, una surcada y otra bajada).
- Completar la declaración de abajo con lo que de verdad se usó.

## Declaración de uso de IA

- Herramienta(s): Copilot en VS Code. Si también usaron Cursor u otra herramienta, agréguenla aquí.
- Para qué la usamos (pasos concretos): apoyo para implementar la carga de rutas desde la API, mejorar la interfaz, escribir pruebas y preparar esta documentación.
- Qué parte del código o del texto vino de la IA:
- Cómo verificamos que funcionaba: pruebas de Django, compilación del frontend y una comprobación manual de la estimación desde el navegador.
- Qué cambiamos de lo que propuso:

Revisión del equipo: revisar el código, los datos, las métricas y esta declaración antes de entregar; completar cualquier uso adicional de IA que corresponda. No dejen los campos vacíos.
