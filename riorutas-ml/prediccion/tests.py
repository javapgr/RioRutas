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
