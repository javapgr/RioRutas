package pe.edu.senati.riorutas.vision

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.ImageDecoder
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.widget.Toast
import androidx.activity.SystemBarStyle
import androidx.activity.enableEdgeToEdge
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.activity.viewModels
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.FileProvider
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.isVisible
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import pe.edu.senati.riorutas.R
import pe.edu.senati.riorutas.databinding.ActivityClasificarBinding
import pe.edu.senati.riorutas.databinding.FilaClasificacionBinding
import pe.edu.senati.riorutas.marcarPestana
import java.io.File

class CapturaFileProvider : FileProvider()

class ClasificarActivity : AppCompatActivity() {
    private lateinit var binding: ActivityClasificarBinding
    private var clasificador: ClasificadorEmbarcaciones? = null
    private val modelo: ClasificarViewModel by viewModels()
    private var capturaPendiente: File? = null
    private val carpetaCapturas get() = File(cacheDir, "capturas")

    private val elegirFoto =
        registerForActivityResult(ActivityResultContracts.PickVisualMedia()) { uri ->
            if (uri != null) procesarFoto(uri)
        }

    private val tomarFoto = registerForActivityResult(ActivityResultContracts.TakePicture()) { guardada ->
        val archivo = capturaPendiente ?: return@registerForActivityResult
        capturaPendiente = null
        if (guardada) {
            procesarFoto(uriCaptura(archivo), archivo)
        } else {
            archivo.delete()
            habilitarBotonesFoto(clasificador != null)
        }
    }

    private fun abrirCamara() {
        habilitarBotonesFoto(false)
        try {
            carpetaCapturas.mkdirs()
            val archivo = File.createTempFile("foto-", ".jpg", carpetaCapturas)
            capturaPendiente = archivo
            tomarFoto.launch(uriCaptura(archivo))
        } catch (error: Exception) {
            capturaPendiente?.delete()
            capturaPendiente = null
            habilitarBotonesFoto(true)
            Toast.makeText(this, R.string.camara_no_disponible, Toast.LENGTH_SHORT).show()
        }
    }

    private fun uriCaptura(archivo: File): Uri =
        FileProvider.getUriForFile(this, "$packageName.capturas", archivo)

    private fun habilitarBotonesFoto(habilitados: Boolean) {
        binding.btnTomar.isEnabled = habilitados
        binding.btnElegir.isEnabled = habilitados
    }

    private fun procesarFoto(uri: Uri, archivoTemporal: File? = null) {
        val actual = clasificador
        if (actual == null) {
            archivoTemporal?.delete()
            return
        }
        habilitarBotonesFoto(false)
        binding.txtResultado.isVisible = true
        binding.txtResultado.setText(R.string.clasificando)
        lifecycleScope.launch {
            try {
                val foto = withContext(Dispatchers.IO) { leerFoto(uri) }
                if (foto == null) {
                    binding.txtResultado.setText(R.string.foto_invalida)
                    return@launch
                }
                binding.imgFoto.setImageBitmap(foto)
                binding.imgFoto.isVisible = true
                binding.fotoVacia.isVisible = false
                val (tipo, conf) = withContext(Dispatchers.Default) { actual.clasificar(foto) }
                binding.txtResultado.text = "%s · %.0f %%".format(nombreVisible(tipo), conf * 100)
                modelo.registrar(tipo, conf)
            } catch (cancelacion: CancellationException) {
                throw cancelacion
            } catch (error: Exception) {
                binding.txtResultado.setText(R.string.foto_invalida)
            } finally {
                archivoTemporal?.delete()
                habilitarBotonesFoto(true)
            }
        }
    }

    private fun leerFoto(uri: Uri): Bitmap? {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            val fuente = ImageDecoder.createSource(contentResolver, uri)
            return ImageDecoder.decodeBitmap(fuente) { decoder, info, _ ->
                decoder.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
                decoder.setTargetSampleSize(factorMuestreo(info.size.width, info.size.height))
            }
        }
        val opciones = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        contentResolver.openInputStream(uri)?.use { BitmapFactory.decodeStream(it, null, opciones) }
        opciones.inSampleSize = factorMuestreo(opciones.outWidth, opciones.outHeight)
        opciones.inJustDecodeBounds = false
        return contentResolver.openInputStream(uri)?.use { BitmapFactory.decodeStream(it, null, opciones) }
    }

    private fun factorMuestreo(ancho: Int, alto: Int): Int {
        var factor = 1
        while (maxOf(ancho, alto) / factor > 2048) factor *= 2
        return factor
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            overrideActivityTransition(OVERRIDE_TRANSITION_OPEN, 0, 0)
            overrideActivityTransition(OVERRIDE_TRANSITION_CLOSE, 0, 0)
        }
        enableEdgeToEdge(
            statusBarStyle = SystemBarStyle.light(Color.TRANSPARENT, Color.LTGRAY),
            navigationBarStyle = SystemBarStyle.light(Color.TRANSPARENT, Color.LTGRAY),
        )
        binding = ActivityClasificarBinding.inflate(layoutInflater)
        capturaPendiente = savedInstanceState?.getString("archivoCaptura")?.let {
            File(carpetaCapturas, it)
        }
        ViewCompat.setOnApplyWindowInsetsListener(binding.root) { view, insets ->
            val barras = insets.getInsets(
                WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.displayCutout(),
            )
            view.setPadding(barras.left, barras.top, barras.right, barras.bottom)
            insets
        }
        setContentView(binding.root)
        binding.navegacion.marcarPestana(vision = true, animar = savedInstanceState == null)
        binding.navegacion.estimar.setOnClickListener { finish() }
        binding.btnAyuda.setOnClickListener {
            MaterialAlertDialogBuilder(this)
                .setTitle(R.string.ayuda_clasificacion)
                .setMessage(R.string.introduccion)
                .setPositiveButton(android.R.string.ok, null)
                .show()
        }
        try {
            clasificador = ClasificadorEmbarcaciones(this)
        } catch (error: ModeloAusente) {
            binding.txtResultado.text = error.message
            binding.txtResultado.isVisible = true
        }
        habilitarBotonesFoto(clasificador != null && capturaPendiente == null)
        binding.btnTomar.setOnClickListener { abrirCamara() }
        binding.btnElegir.setOnClickListener {
            elegirFoto.launch(
                PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.ImageOnly),
            )
        }
        lifecycleScope.launch {
            repeatOnLifecycle(Lifecycle.State.STARTED) {
                launch {
                    modelo.aviso.collect { mensaje ->
                        Toast.makeText(this@ClasificarActivity, mensaje, Toast.LENGTH_SHORT).show()
                    }
                }
                launch {
                    modelo.historial.collect { lista -> pintarHistorial(lista) }
                }
                modelo.cargarHistorial()
            }
        }
    }

    override fun onSaveInstanceState(outState: Bundle) {
        super.onSaveInstanceState(outState)
        outState.putString("archivoCaptura", capturaPendiente?.name)
    }

    @Suppress("DEPRECATION")
    override fun finish() {
        super.finish()
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            overridePendingTransition(0, 0)
        }
    }

    private fun pintarHistorial(lista: List<ClasificacionDto>) {
        binding.txtHistorial.isVisible = lista.isEmpty()
        binding.filasHistorial.isVisible = lista.isNotEmpty()
        binding.filasHistorial.removeAllViews()
        for (clasificacion in lista.take(5)) {
            val fila = FilaClasificacionBinding.inflate(layoutInflater, binding.filasHistorial, false)
            fila.tipo.text = nombreVisible(clasificacion.tipo)
            fila.confianza.text = "%.0f %%".format(clasificacion.confianza * 100)
            fila.origen.text = clasificacion.origen
            val esAndroid = clasificacion.origen == "android"
            fila.origen.setTextColor(if (esAndroid) Color.WHITE else Color.BLACK)
            if (esAndroid) fila.origen.backgroundTintList = ColorStateList.valueOf(Color.BLACK)
            binding.filasHistorial.addView(fila.root)
        }
    }

    override fun onDestroy() {
        clasificador?.cerrar()
        clasificador = null
        super.onDestroy()
    }
}

private fun nombreVisible(tipo: String) = when (tipo) {
    "lancha" -> "Lancha"
    "rapido" -> "Rápido"
    "ferry" -> "Ferry"
    "otro" -> "Otro"
    else -> tipo
}
