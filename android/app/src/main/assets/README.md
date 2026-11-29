# Modelo de Teachable Machine para Android

Esta carpeta de assets está vacía a propósito. El modelo se entrena con fotos propias.

Exporta el proyecto de Teachable Machine como **Tensorflow Lite → Floating point** y copia aquí, sin cambiar los nombres:

- `model_unquant.tflite`
- `labels.txt`

Ruta completa: `android/app/src/main/assets/`.

`labels.txt` trae una clase por línea (`lancha`, `rapido`, `ferry`, `otro`, o con el índice delante: `0 lancha`). No uses el zip cuantizado: la app normaliza los píxeles a [-1, 1], igual que el modelo de punto flotante.

Si falta alguno, la pantalla lo indica y no clasifica.
