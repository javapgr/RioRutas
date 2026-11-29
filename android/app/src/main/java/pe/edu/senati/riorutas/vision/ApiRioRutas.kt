package pe.edu.senati.riorutas.vision

/**
 * Dirección de la API Django.
 * 10.0.2.2 es la PC vista desde el emulador.
 * En un celular físico, en la misma red wifi, cámbiala por http://IP_DE_LA_PC:8000/
 * y levanta Django con runserver 0.0.0.0:8000. Agrega esa IP a ALLOWED_HOSTS.
 */
object ApiRioRutas {
    const val BASE_URL = "http://10.0.2.2:8000/"
}
