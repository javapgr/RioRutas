package pe.edu.senati.riorutas.vision

import android.graphics.BitmapFactory
import android.os.Bundle
import android.widget.Toast
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.activity.viewModels
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import pe.edu.senati.riorutas.R
import pe.edu.senati.riorutas.databinding.ActivityClasificarBinding

class ClasificarActivity : AppCompatActivity() {
    private lateinit var binding: ActivityClasificarBinding
    private var clasificador: ClasificadorEmbarcaciones? = null
    private val modelo: ClasificarViewModel by viewModels()

    private val elegirFoto =
        registerForActivityResult(ActivityResultContracts.PickVisualMedia()) { uri ->
            uri ?: return@registerForActivityResult
            val actual = clasificador ?: return@registerForActivityResult
            val foto = contentResolver.openInputStream(uri).use { BitmapFactory.decodeStream(it) }
            if (foto == null) {
                binding.txtResultado.text = getString(R.string.foto_invalida)
                return@registerForActivityResult
            }
            binding.imgFoto.setImageBitmap(foto)
            binding.txtResultado.text = getString(R.string.clasificando)
            lifecycleScope.launch {
                val (tipo, conf) = try {
                    withContext(Dispatchers.Default) { actual.clasificar(foto) }
                } catch (error: Exception) {
                    binding.txtResultado.text = error.message ?: getString(R.string.foto_invalida)
                    return@launch
                }
                binding.txtResultado.text = "%s · %.0f %%".format(nombreVisible(tipo), conf * 100)
                modelo.registrar(tipo, conf)
            }
        }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityClasificarBinding.inflate(layoutInflater)
        setContentView(binding.root)
        try {
            clasificador = ClasificadorEmbarcaciones(this)
        } catch (error: ModeloAusente) {
            binding.txtResultado.text = error.message
            binding.btnElegir.isEnabled = false
        }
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

    private fun pintarHistorial(lista: List<ClasificacionDto>) {
        binding.txtHistorial.text = if (lista.isEmpty()) {
            getString(R.string.historial_vacio)
        } else {
            lista.joinToString("\n") { c ->
                "%s · %.0f %% · %s".format(nombreVisible(c.tipo), c.confianza * 100, c.origen)
            }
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
