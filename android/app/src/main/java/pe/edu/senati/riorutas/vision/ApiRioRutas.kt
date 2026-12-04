package pe.edu.senati.riorutas.vision

import pe.edu.senati.riorutas.BuildConfig
import retrofit2.Retrofit
import retrofit2.converter.gson.GsonConverterFactory

object ApiRioRutas {
    val BASE_URL: String = BuildConfig.API_BASE_URL

    fun cliente(baseUrl: String = BASE_URL): Retrofit = Retrofit.Builder()
        .baseUrl(baseUrl)
        .addConverterFactory(GsonConverterFactory.create())
        .build()
}
