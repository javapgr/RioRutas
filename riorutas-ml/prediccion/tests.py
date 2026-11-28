import json
from pathlib import Path
from unittest.mock import patch

from django.test import SimpleTestCase
from rest_framework.test import APIClient

from prediccion import ml


class RutasDisponiblesTests(SimpleTestCase):
    def setUp(self):
        self.client = APIClient()

    @patch("prediccion.views.ml.cargar", side_effect=ml.ModeloNoDisponible)
    def test_usa_rutas_publicadas_si_no_hay_modelo(self, cargar_modelo):
        response = self.client.get("/api/rutas/")

        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.data["rutas"], [
            {"origen": "iquitos", "destino": "contamana"},
            {"origen": "iquitos", "destino": "nauta"},
            {"origen": "iquitos", "destino": "requena"},
            {"origen": "iquitos", "destino": "santa rosa"},
            {"origen": "iquitos", "destino": "yurimaguas"},
        ])

    @patch("prediccion.views.ml.cargar", return_value=(None, None, {
        "rutas_entrenamiento": [
            ["iquitos", "nauta"],
            ["requena", "iquitos"],
            ["iquitos", "nauta"],
        ]
    }))
    def test_prefiere_rutas_unicas_del_modelo(self, cargar_modelo):
        response = self.client.get("/api/rutas/")

        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.data["rutas"], [
            {"origen": "iquitos", "destino": "nauta"},
            {"origen": "requena", "destino": "iquitos"},
        ])


class PredecirTests(SimpleTestCase):
    def setUp(self):
        self.client = APIClient()
        ml.cargar.cache_clear()

    def test_peticion_valida_responde_con_el_modelo(self):
        meta = json.loads(
            (Path(ml.CARPETA) / "metadata.json").read_text(encoding="utf-8")
        )
        origen, destino = meta["rutas_entrenamiento"][0]
        response = self.client.post("/api/predecir/", {
            "origen": origen,
            "destino": destino,
            "tipo_embarcacion": "rapido",
            "sentido": "surcada",
            "temporada": "vaciante",
            "distancia_km": 160,
        }, format="json")

        self.assertEqual(response.status_code, 200, response.content)
        self.assertGreater(response.data["horas_estimadas"], 0)
        self.assertEqual(response.data["mae_horas"], meta["mae_test"])
        self.assertEqual(response.data["version_modelo"], meta["version"])
        self.assertNotIn("metodo", response.data)

    def test_peticion_invalida_devuelve_400_con_detalle(self):
        response = self.client.post("/api/predecir/", {
            "origen": "Iquitos",
            "tipo_embarcacion": "bote",
            "sentido": "lateral",
            "temporada": "creciente",
            "distancia_km": 0,
        }, format="json")

        self.assertEqual(response.status_code, 400)
        for campo in ("destino", "tipo_embarcacion", "sentido", "distancia_km"):
            self.assertIn(campo, response.data)
            self.assertTrue(response.data[campo])
