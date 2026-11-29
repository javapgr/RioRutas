from rest_framework import viewsets

from .models import Clasificacion
from .serializers import ClasificacionSerializer


class ClasificacionViewSet(viewsets.ModelViewSet):
    queryset = Clasificacion.objects.all()
    serializer_class = ClasificacionSerializer
    http_method_names = ["get", "post"]  # solo listar y registrar
