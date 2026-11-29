from rest_framework import viewsets

from .models import Clasificacion
from .serializers import ClasificacionSerializer


class ClasificacionViewSet(viewsets.ModelViewSet):
    """Historial de clasificaciones. Solo GET y POST (sin editar ni borrar)."""

    queryset = Clasificacion.objects.all()
    serializer_class = ClasificacionSerializer
    http_method_names = ["get", "post", "head", "options"]
