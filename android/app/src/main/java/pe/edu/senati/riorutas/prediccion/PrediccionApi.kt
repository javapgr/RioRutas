package pe.edu.senati.riorutas.prediccion

import com.google.gson.annotations.SerializedName
import retrofit2.http.Body
import retrofit2.http.GET
import retrofit2.http.POST

data class Ruta(val origen: String, val destino: String)
data class Rutas(val rutas: List<Ruta>)

data class Viaje(
    val origen: String,
    val destino: String,
    @SerializedName("tipo_embarcacion") val tipo: String,
    val sentido: String,
    val temporada: String,
    @SerializedName("distancia_km") val distancia: Double,
)

data class Estimacion(
    @SerializedName("horas_estimadas") val horas: Double,
    val metodo: String?,
    val fuente: String?,
    @SerializedName("fuente_url") val fuenteUrl: String?,
    @SerializedName("velocidad_referencia_kmh") val velocidad: Double?,
    @SerializedName("mae_horas") val mae: Double?,
    @SerializedName("version_modelo") val version: String?,
)

interface PrediccionApi {
    @GET("api/rutas/")
    suspend fun rutas(): Rutas

    @POST("api/predecir/")
    suspend fun estimar(@Body viaje: Viaje): Estimacion
}
