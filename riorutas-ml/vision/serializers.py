from rest_framework import serializers

from .models import Clasificacion


class ClasificacionSerializer(serializers.ModelSerializer):
    class Meta:
        model = Clasificacion
        fields = ["id", "tipo", "confianza", "origen", "creado"]
        read_only_fields = ["id", "creado"]

    def validate_confianza(self, v):
        if not 0 <= v <= 1:
            raise serializers.ValidationError("Debe estar entre 0 y 1.")
        return v
