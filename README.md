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

El CSV y los artefactos generados no se incluyen en el repositorio. Se mantienen fuera de Git porque pueden ser voluminosos o contener datos cuyo uso y publicación deben revisarse.

## Pruebas y compilación

Desde la raíz del proyecto:

```powershell
.\.venv\Scripts\python.exe .\riorutas-ml\manage.py test prediccion
Set-Location .\frontend
npm run build
```

## Resultados del entrenamiento

Los valores deben completarse después de ejecutar el cuaderno con datos reales. No se han rellenado métricas porque todavía no hay un dataset ni artefactos de entrenamiento en el repositorio.

| Métrica | Resultado |
|---|---|
| Viajes válidos | Pendiente de ejecución del cuaderno |
| MAE del modelo | Pendiente de ejecución del cuaderno |
| MAE de la línea base | Pendiente de ejecución del cuaderno |
| ¿La MAE del modelo es menor que la base? | Pendiente de verificación |

## Declaración de uso de IA

- **Herramienta:** Copilot en VS Code.
- **Uso:** apoyo para implementar la carga de rutas desde la API, mejorar la interfaz, escribir pruebas y preparar esta documentación.
- **Verificación:** pruebas de Django, compilación del frontend y una comprobación manual de la estimación desde el navegador.
- **Revisión del equipo:** revisar el código, los datos, las métricas y esta declaración antes de entregar; completar cualquier uso adicional de IA que corresponda.
