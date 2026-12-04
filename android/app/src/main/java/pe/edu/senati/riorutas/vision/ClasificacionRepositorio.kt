package pe.edu.senati.riorutas.vision

class ClasificacionRepositorio(private val api: VisionApi) {
    suspend fun registrar(tipo: String, confianza: Float): ClasificacionDto =
        api.registrar(ClasificacionDto(tipo = tipo, confianza = confianza))

    suspend fun historial(): List<ClasificacionDto> = api.historial()

    companion object {
        fun crear(baseUrl: String = ApiRioRutas.BASE_URL): ClasificacionRepositorio {
            val api = ApiRioRutas.cliente(baseUrl).create(VisionApi::class.java)
            return ClasificacionRepositorio(api)
        }
    }
}
