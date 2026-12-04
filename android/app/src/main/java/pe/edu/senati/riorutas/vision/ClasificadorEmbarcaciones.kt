package pe.edu.senati.riorutas.vision

import android.content.Context
import android.graphics.Bitmap
import org.tensorflow.lite.Interpreter
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.nio.channels.FileChannel

class ModeloAusente(mensaje: String, causa: Throwable? = null) : Exception(mensaje, causa)

class ClasificadorEmbarcaciones(context: Context) {
    private val etiquetas: List<String>
    private val interprete: Interpreter
    private var cerrado = false

    init {
        try {
            etiquetas = context.assets.open("labels.txt").bufferedReader().use { lector ->
                lector.readLines().filter { it.isNotBlank() }.map { it.substringAfter(' ') }
            }
            if (etiquetas.isEmpty()) {
                throw ModeloAusente("labels.txt no tiene clases. Vuelve a exportar el modelo Floating point.")
            }
            interprete = Interpreter(cargarModelo(context))
        } catch (error: ModeloAusente) {
            throw error
        } catch (error: Exception) {
            throw ModeloAusente(
                "No se encontró el modelo. Copia model_unquant.tflite y labels.txt en android/app/src/main/assets/.",
                error,
            )
        }
    }

    private fun cargarModelo(context: Context): ByteBuffer {
        val fd = context.assets.openFd("model_unquant.tflite")
        return fd.createInputStream().use { stream ->
            stream.channel.map(FileChannel.MapMode.READ_ONLY, fd.startOffset, fd.declaredLength)
        }
    }

    fun clasificar(foto: Bitmap): Pair<String, Float> = synchronized(this) {
        check(!cerrado)
        if (foto.width <= 0 || foto.height <= 0) {
            throw IllegalArgumentException("La foto no tiene un tamaño válido.")
        }
        val lado = minOf(foto.width, foto.height) // recorte cuadrado al centro
        val recorte = Bitmap.createBitmap(
            foto,
            (foto.width - lado) / 2,
            (foto.height - lado) / 2,
            lado,
            lado,
        )
        val img = Bitmap.createScaledBitmap(recorte, 224, 224, true)
        val entrada = ByteBuffer.allocateDirect(224 * 224 * 3 * 4).order(ByteOrder.nativeOrder())
        val pixeles = IntArray(224 * 224)
        img.getPixels(pixeles, 0, 224, 0, 0, 224, 224)
        for (p in pixeles) { // normaliza cada canal a [-1, 1]
            entrada.putFloat(((p shr 16 and 0xFF) - 127.5f) / 127.5f)
            entrada.putFloat(((p shr 8 and 0xFF) - 127.5f) / 127.5f)
            entrada.putFloat(((p and 0xFF) - 127.5f) / 127.5f)
        }
        entrada.rewind()
        val salida = Array(1) { FloatArray(etiquetas.size) }
        interprete.run(entrada, salida)
        val i = salida[0].indices.maxBy { salida[0][it] }
        etiquetas[i] to salida[0][i]
    }

    fun cerrar() = synchronized(this) {
        if (!cerrado) {
            interprete.close()
            cerrado = true
        }
    }
}
