# Modelo de Teachable Machine para la web

Esta carpeta está vacía a propósito. El modelo se entrena con fotos propias y no se versiona hasta exportarlo.

Exporta el proyecto de Teachable Machine como **Tensorflow.js** y copia aquí, sin cambiar los nombres, estos tres archivos:

- `model.json`
- `metadata.json`
- `weights.bin`

La ruta que usa React es `/modelo-embarcaciones/` (esta carpeta `frontend/public/modelo-embarcaciones/`). Las clases del `metadata.json` tienen que ser exactamente `lancha`, `rapido`, `ferry` y `otro`.

Si falta alguno, la página «Clasificar foto» muestra un aviso y no intenta clasificar.
