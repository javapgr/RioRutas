from rest_framework.decorators import api_view
from rest_framework.response import Response

from . import ml
from .referencias import TIEMPOS_PUBLICADOS
from .serializers import ViajeSerializer

# si no hay modelo, usamos estas velocidades aprox (km/h)
VEL_REF = {
    "lancha": 15,
    "rapido": 30,
    "ferry": 12,
}
# la bajada suele ser un poco mas rapida que surcada
MULT_SENTIDO = {
    "bajada": 1.15,
    "surcada": 0.85,
}
MULT_TEMPORADA = {
    "creciente": 1.0,
    "vaciante": 0.9,
}


@api_view(["POST"])
def predecir(request):
    """Recibe un viaje y responde horas estimadas."""
    ser = ViajeSerializer(data=request.data)
    ser.is_valid(raise_exception=True)
    datos = ser.validated_data

    #  intentar con el modelo de entrenamiento
    try:
        horas, meta = ml.predecir(datos)
        return Response({
            "horas_estimadas": round(horas, 1),
            "mae_horas": meta["mae_test"],
            "version_modelo": meta["version"],
        })
    except ml.RutaDesconocida as e:
        return Response({"detail": str(e)}, status=400)
    except ml.ModeloNoDisponible:
        pass  # si no hay modelo, no haga nada

    # 2) si hay un tiempo publicado para esa ruta + embarcacion
    clave = (
        datos["origen"].strip().lower(),
        datos["destino"].strip().lower(),
        datos["tipo_embarcacion"],
    )
    publicado = TIEMPOS_PUBLICADOS.get(clave)
    if publicado is not None:
        horas, fuente, url = publicado
        return Response({
            "horas_estimadas": horas,
            "metodo": "publicado",
            "fuente": fuente,
            "fuente_url": url,
        })

    # 3) ultimo recurso: distancia / velocidad referencial
    vel = VEL_REF[datos["tipo_embarcacion"]]
    vel = vel * MULT_SENTIDO[datos["sentido"]]
    vel = vel * MULT_TEMPORADA[datos["temporada"]]
    horas = datos["distancia_km"] / vel

    return Response({
        "horas_estimadas": round(horas, 2),
        "velocidad_referencia_kmh": round(vel, 2),
        "metodo": "referencial",
    })


@api_view(["GET"])
def info_modelo(request):
    """Metadatos del modelo si esta instalado."""
    try:
        _modelo, _prep, meta = ml.cargar()
    except ml.ModeloNoDisponible as e:
        return Response({"detail": str(e)}, status=503)
    return Response(meta)


@api_view(["GET"])
def rutas_disponibles(request):
    """Lista origen/destino que se pueden estimar."""
    rutas = None

    try:
        _modelo, _prep, meta = ml.cargar()
        rutas = meta.get("rutas_entrenamiento")
    except ml.ModeloNoDisponible:
        rutas = None

    pares = set()

    if rutas:
        for item in rutas:
            o = str(item[0]).strip().lower()
            d = str(item[1]).strip().lower()
            if o and d:
                pares.add((o, d))
    else:
        # sin modelo: saco las rutas de los tiempos publicados
        for origen, destino, _tipo in TIEMPOS_PUBLICADOS:
            pares.add((origen, destino))

    lista = sorted(pares)
    return Response({
        "rutas": [{"origen": o, "destino": d} for o, d in lista],
    })
