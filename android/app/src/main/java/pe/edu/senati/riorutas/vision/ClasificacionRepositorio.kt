package pe.edu.senati.riorutas.vision

import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory

class ClasificacionRepositorio(private val api: VisionApi) {
    suspend fun registrar(tipo: String, confianza: Float): ClasificacionDto =
        api.registrar(ClasificacionDto(tipo = tipo, confianza = confianza))

    suspend fun historial(): List<ClasificacionDto> = api.historial()

    companion object {
        fun crear(baseUrl: String = ApiRioRutas.BASE_URL): ClasificacionRepositorio {
            val api = Retrofit.Builder()
                .baseUrl(baseUrl)
                .addConverterFactory(GsonConverterFactory.create())
                .build()
                .create(VisionApi::class.java)
            return ClasificacionRepositorio(api)
        }
    }
}
