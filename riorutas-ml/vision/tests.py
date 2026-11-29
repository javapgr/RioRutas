from datetime import timedelta

from django.test import TestCase
from django.utils import timezone
from rest_framework.test import APIClient

from vision.models import Clasificacion


class ClasificacionApiTests(TestCase):
    def setUp(self):
        self.client = APIClient()

    def test_registra_web_y_android_y_lista_el_historial(self):
        web = self.client.post("/api/clasificaciones/", {
            "tipo": "rapido",
            "confianza": 0.92,
            "origen": "web",
        }, format="json")
        android = self.client.post("/api/clasificaciones/", {
            "tipo": "lancha",
            "confianza": 0.81,
            "origen": "android",
        }, format="json")

        self.assertEqual(web.status_code, 201, web.content)
        self.assertEqual(android.status_code, 201, android.content)
        self.assertEqual(web.data["tipo"], "rapido")
        self.assertEqual(android.data["origen"], "android")
        self.assertNotIn("foto", web.data)

        lista = self.client.get("/api/clasificaciones/")
        self.assertEqual(lista.status_code, 200, lista.content)
        self.assertEqual(
            [(item["origen"], item["tipo"]) for item in lista.data],
            [("android", "lancha"), ("web", "rapido")],
        )

    def test_acepta_los_extremos_de_confianza(self):
        for confianza in (0, 1):
            respuesta = self.client.post("/api/clasificaciones/", {
                "tipo": "ferry",
                "confianza": confianza,
                "origen": "web",
            }, format="json")
            self.assertEqual(respuesta.status_code, 201, respuesta.content)
            self.assertEqual(respuesta.data["confianza"], confianza)

    def test_rechaza_confianza_fuera_de_rango(self):
        for confianza in (-0.01, 1.01):
            respuesta = self.client.post("/api/clasificaciones/", {
                "tipo": "otro",
                "confianza": confianza,
                "origen": "android",
            }, format="json")
            self.assertEqual(respuesta.status_code, 400, respuesta.content)
            self.assertIn("confianza", respuesta.data)

    def test_rechaza_tipo_y_origen_desconocidos(self):
        tipo = self.client.post("/api/clasificaciones/", {
            "tipo": "Lancha",
            "confianza": 0.5,
            "origen": "web",
        }, format="json")
        origen = self.client.post("/api/clasificaciones/", {
            "tipo": "ferry",
            "confianza": 0.5,
            "origen": "ios",
        }, format="json")

        self.assertEqual(tipo.status_code, 400)
        self.assertIn("tipo", tipo.data)
        self.assertEqual(origen.status_code, 400)
        self.assertIn("origen", origen.data)

    def test_ordena_de_la_mas_reciente_a_la_mas_antigua(self):
        antigua = Clasificacion.objects.create(tipo="otro", confianza=0.4, origen="web")
        reciente = Clasificacion.objects.create(tipo="rapido", confianza=0.7, origen="android")
        Clasificacion.objects.filter(pk=antigua.pk).update(creado=timezone.now() - timedelta(hours=2))

        lista = self.client.get("/api/clasificaciones/")

        self.assertEqual(lista.status_code, 200)
        self.assertEqual([item["id"] for item in lista.data], [reciente.id, antigua.id])

    def test_no_permite_borrar_ni_editar(self):
        creada = self.client.post("/api/clasificaciones/", {
            "tipo": "lancha",
            "confianza": 0.6,
            "origen": "web",
        }, format="json")
        url = f"/api/clasificaciones/{creada.data['id']}/"

        self.assertEqual(self.client.delete(url).status_code, 405)
        self.assertEqual(self.client.patch(url, {"confianza": 0.1}, format="json").status_code, 405)
        self.assertEqual(self.client.get(url).status_code, 200)
