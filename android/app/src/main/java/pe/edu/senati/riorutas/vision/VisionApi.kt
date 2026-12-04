package pe.edu.senati.riorutas.vision

import retrofit2.http.Body
import retrofit2.http.GET
import retrofit2.http.POST

data class ClasificacionDto(
    val id: Int? = null,
    val tipo: String,
    val confianza: Float,
    val origen: String = "android",
    val creado: String? = null,
)

interface VisionApi {
    @POST("api/clasificaciones/")
    suspend fun registrar(@Body c: ClasificacionDto): ClasificacionDto

    @GET("api/clasificaciones/")
    suspend fun historial(): List<ClasificacionDto>
}
