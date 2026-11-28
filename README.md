# RíoRutas

Aplicación para consultar estimaciones de duración de viajes fluviales. El frontend está hecho con React y Vite; la API de predicción está hecha con Django REST Framework.

## Estructura

- `frontend/`: formulario web para seleccionar ruta y consultar una estimación.
- `riorutas-ml/`: API Django y lógica de predicción.
- `ml/`: consulta de exportación, cuaderno de entrenamiento y documentación de solicitud de datos.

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

## Entrenamiento del modelo

1. Revisa y adapta `ml/exportar.sql` al esquema autorizado de MySQL. Exporta únicamente los campos necesarios para el entrenamiento como `viajes.csv`; no incluyas nombres de pasajeros ni otros datos personales.
2. Ejecuta `ml/S05_T07_Entrenamiento_Equipo.ipynb` en Colab con el CSV real. El cuaderno requiere al menos 300 filas válidas y solo exporta el modelo si su MAE de prueba es menor que la MAE de la predicción base.
3. Descarga `riorutas-artefactos.zip` generado por el cuaderno y extrae sus archivos en `riorutas-ml/prediccion/modelos/`.
4. Instala las dependencias con versiones fijadas que el cuaderno genera en `requirements.txt`. Es importante conservar las mismas versiones de TensorFlow, Keras, scikit-learn, NumPy y pandas usadas durante el entrenamiento.
5. Reinicia Django. Al estar presentes `modelo_tiempo.keras`, `preprocesador.joblib` y `metadata.json`, la API cargará el modelo y `/api/rutas/` ofrecerá las rutas incluidas en sus datos de entrenamiento.

El repositorio incluye un `ml/viajes.csv` de prueba y los artefactos de prueba en `riorutas-ml/prediccion/modelos/`. El equipo debe reemplazarlos con la exportación real de MySQL y los archivos de Colab. No publiques datos personales.

## Pruebas y compilación

Desde la raíz del proyecto:

```powershell
.\.venv\Scripts\python.exe .\riorutas-ml\manage.py test prediccion
Set-Location .\frontend
npm run build
```

## Resultados del entrenamiento

Estas cifras son del modelo de prueba entrenado con `ml/viajes.csv` (columna `fuente = DATOS_DE_PRUEBA`). Se reemplazan con los resultados del cuaderno en Colab cuando el equipo use los viajes reales de MySQL.

| Métrica | Resultado |
|---|---|
| Viajes válidos | 480 (datos de prueba) |
| MAE del modelo | 1,48 h (datos de prueba) |
| MAE de la línea base | 18,32 h (datos de prueba) |
| ¿La MAE del modelo es menor que la base? | Sí (1,48 h es menor que 18,32 h), con datos de prueba |

## Declaración de uso de IA

- Herramienta(s): Cursor (asistente de código con IA).
- Para qué la usamos (pasos concretos): Le pedimos que generara y ajustara el código de la API Django de predicción, la página React «Estimar tiempo», el cuaderno de entrenamiento, el script de datos de prueba, las pruebas, los pines de `requirements.txt` y la redacción de este README. Con esa ayuda implementamos la carga de rutas desde la API, mejoramos la interfaz, escribimos las pruebas y preparamos la documentación.
- Qué parte del código o del texto vino de la IA: De Cursor salieron `ml/generar_viajes_prueba.py`, el `ml/viajes.csv` de prueba, `ml/semilla_viajes_prueba.sql`, `ml/migracion_sentido_temporada.sql`, los artefactos del modelo de prueba en `riorutas-ml/prediccion/modelos/`, las pruebas de predicción en `riorutas-ml/prediccion/tests.py`, los pines de TensorFlow, Keras, scikit-learn, NumPy, pandas y joblib en `requirements.txt`, y la redacción de este README. También vino de esa ayuda la carga de rutas desde la API, los ajustes de la interfaz, las pruebas y la documentación.
- Cómo verificamos que funcionaba: Ejecutamos `manage.py test prediccion` y pasaron las 4 pruebas. El frontend compiló con `npm run build`. La petición POST de ejemplo (Iquitos, Nauta, lancha, bajada, creciente, 120 km) respondió `{"horas_estimadas": 11.2, "mae_horas": 1.4773, "version_modelo": "1.0"}`. Con los datos de prueba, el MAE del modelo fue 1,48 h y el de la base 18,32 h.
- Qué cambiamos de lo que propuso: Revisamos los nombres de los campos y las rutas de Loreto, y aclaramos que los datos y el modelo son de prueba y que se reemplazarán con los reales de Colab. Si el equipo cambió algo más, debe ajustarlo en este apartado.
