from django.db import models


class Clasificacion(models.Model):
    TIPOS = [
        ("lancha", "Lancha"),
        ("rapido", "Rápido"),
        ("ferry", "Ferry"),
        ("otro", "Otro"),
    ]
    ORIGENES = [("web", "Web"), ("android", "Android")]

    tipo = models.CharField(max_length=20, choices=TIPOS)
    confianza = models.FloatField()
    origen = models.CharField(max_length=10, choices=ORIGENES)
    creado = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-creado"]
        verbose_name = "clasificación"
        verbose_name_plural = "clasificaciones"

    def __str__(self):
        return f"{self.tipo} · {self.confianza:.0%} · {self.origen}"
