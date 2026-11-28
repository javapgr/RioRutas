from rest_framework.decorators import api_view
from rest_framework.response import Response

from . import ml
from .referencias import TIEMPOS_PUBLICADOS
from .serializers import ViajeSerializer

VELOCIDADES_REFERENCIA_KMH = {"lancha": 15, "rapido": 30, "ferry": 12}
AJUSTES_SENTIDO = {"bajada": 1.15, "surcada": 0.85}
AJUSTES_TEMPORADA = {"creciente": 1, "vaciante": 0.9}


@api_view(["POST"])
def predecir(request):
    viaje = ViajeSerializer(data=request.data)
    viaje.is_valid(raise_exception=True)
    try:
        horas, meta = ml.predecir(viaje.validated_data)
    except ml.RutaDesconocida as error:
        return Response({"detail": str(error)}, status=400)
    except ml.ModeloNoDisponible:
        datos = viaje.validated_data
        referencia = TIEMPOS_PUBLICADOS.get((
            datos["origen"].strip().lower(),
            datos["destino"].strip().lower(),
            datos["tipo_embarcacion"],
        ))
        if referencia:
            horas, fuente, enlace = referencia
            return Response({
                "horas_estimadas": horas,
                "metodo": "publicado",
                "fuente": fuente,
                "fuente_url": enlace,
            })
        velocidad = (
            VELOCIDADES_REFERENCIA_KMH[datos["tipo_embarcacion"]]
            * AJUSTES_SENTIDO[datos["sentido"]]
            * AJUSTES_TEMPORADA[datos["temporada"]]
        )
        return Response({
            "horas_estimadas": round(datos["distancia_km"] / velocidad, 2),
            "velocidad_referencia_kmh": round(velocidad, 2),
            "metodo": "referencial",
        })
    return Response({
        "horas_estimadas": round(horas, 1),
        "mae_horas": meta["mae_test"],
        "version_modelo": meta["version"],
    })


@api_view(["GET"])
def info_modelo(request):
    try:
        _, _, meta = ml.cargar()
    except ml.ModeloNoDisponible as error:
        return Response({"detail": str(error)}, status=503)
    return Response(meta)


@api_view(["GET"])
def rutas_disponibles(request):
    try:
        _, _, meta = ml.cargar()
    except ml.ModeloNoDisponible:
        rutas = None
    else:
        rutas = meta.get("rutas_entrenamiento")

    if not rutas:
        rutas = sorted({
            (origen, destino)
            for origen, destino, _ in TIEMPOS_PUBLICADOS
        })
    else:
        rutas = sorted({
            (str(origen).strip().lower(), str(destino).strip().lower())
            for origen, destino in rutas
            if str(origen).strip() and str(destino).strip()
        })

    return Response({
        "rutas": [
            {"origen": origen, "destino": destino}
            for origen, destino in rutas
        ]
    })
