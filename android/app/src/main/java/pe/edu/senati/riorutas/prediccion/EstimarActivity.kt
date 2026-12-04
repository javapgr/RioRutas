package pe.edu.senati.riorutas.prediccion

import android.content.Intent
import android.graphics.Color
import android.os.Build
import android.os.Bundle
import android.text.SpannableStringBuilder
import android.text.method.LinkMovementMethod
import android.text.style.URLSpan
import android.view.View
import android.widget.AdapterView
import android.widget.ArrayAdapter
import android.widget.Spinner
import androidx.activity.SystemBarStyle
import androidx.activity.enableEdgeToEdge
import androidx.appcompat.app.AppCompatActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import androidx.core.view.isVisible
import androidx.lifecycle.lifecycleScope
import com.google.gson.JsonParser
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.launch
import pe.edu.senati.riorutas.R
import pe.edu.senati.riorutas.databinding.ActivityEstimarBinding
import pe.edu.senati.riorutas.marcarPestana
import pe.edu.senati.riorutas.vision.ApiRioRutas
import pe.edu.senati.riorutas.vision.ClasificarActivity
import retrofit2.HttpException
import kotlin.math.roundToLong

class EstimarActivity : AppCompatActivity() {
    private lateinit var binding: ActivityEstimarBinding
    private val api = ApiRioRutas.cliente().create(PrediccionApi::class.java)
    private val tipos = listOf("lancha", "rapido", "ferry")
    private var rutas = emptyList<Ruta>()
    private var origenes = emptyList<String>()
    private var destinos = emptyList<String>()
    private var origenAnterior: String? = null
    private var volverDesdeVision = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val barra = SystemBarStyle.light(Color.TRANSPARENT, Color.LTGRAY)
        enableEdgeToEdge(barra, barra)
        binding = ActivityEstimarBinding.inflate(layoutInflater)
        val margenHorizontal = binding.root.paddingLeft
        ViewCompat.setOnApplyWindowInsetsListener(binding.root) { view, insets ->
            val area = insets.getInsets(
                WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.displayCutout() or
                    WindowInsetsCompat.Type.ime(),
            )
            view.setPadding(area.left + margenHorizontal, area.top, area.right + margenHorizontal, area.bottom)
            insets
        }
        setContentView(binding.root)
        binding.embarcacion.opciones(listOf("Lancha", "Rápido", "Ferry"))
        binding.origen.onItemSelectedListener = object : AdapterView.OnItemSelectedListener {
            override fun onItemSelected(parent: AdapterView<*>, view: View?, position: Int, id: Long) {
                val origen = origenes.getOrNull(position - 1)
                if (origen != origenAnterior) {
                    cargarDestinos(origen)
                    ocultarResultado()
                }
            }

            override fun onNothingSelected(parent: AdapterView<*>) = Unit
        }
        binding.detalle.movementMethod = LinkMovementMethod.getInstance()
        binding.navegacion.clasificar.setOnClickListener { abrirClasificacion() }
        binding.reintentar.setOnClickListener { cargarRutas() }
        binding.calcular.setOnClickListener { estimar() }
        cargarRutas(savedInstanceState?.getString("origen"), savedInstanceState?.getString("destino"))
    }

    @Suppress("DEPRECATION")
    private fun abrirClasificacion() {
        volverDesdeVision = true
        startActivity(Intent(this, ClasificarActivity::class.java))
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            overridePendingTransition(0, 0)
        }
    }

    override fun onResume() {
        super.onResume()
        binding.navegacion.marcarPestana(vision = false, animar = volverDesdeVision)
        volverDesdeVision = false
    }

    override fun onSaveInstanceState(outState: Bundle) {
        super.onSaveInstanceState(outState)
        outState.putString("origen", origenes.getOrNull(binding.origen.selectedItemPosition - 1))
        outState.putString("destino", destinos.getOrNull(binding.destino.selectedItemPosition - 1))
    }

    private fun cargarRutas(origenGuardado: String? = null, destinoGuardado: String? = null) {
        binding.calcular.isEnabled = false
        binding.origen.isEnabled = false
        binding.destino.isEnabled = false
        binding.reintentar.isVisible = false
        binding.estado.setText(R.string.cargando_rutas)
        lifecycleScope.launch {
            try {
                rutas = api.rutas().rutas
                origenes = rutas.map { it.origen }.distinct()
                binding.origen.opciones(listOf(getString(R.string.elegir_opcion)) + origenes.map(::capitalizar))
                binding.origen.setSelection(origenes.indexOf(origenGuardado) + 1)
                cargarDestinos(origenGuardado?.takeIf { it in origenes }, destinoGuardado)
                binding.origen.isEnabled = rutas.isNotEmpty()
                binding.calcular.isEnabled = rutas.isNotEmpty()
                binding.reintentar.isVisible = rutas.isEmpty()
                binding.estado.text = if (rutas.isEmpty()) getString(R.string.sin_rutas) else ""
            } catch (error: CancellationException) {
                throw error
            } catch (error: Exception) {
                binding.estado.setText(R.string.error_rutas)
                binding.reintentar.isVisible = true
            }
        }
    }

    private fun cargarDestinos(origen: String?, destinoGuardado: String? = null) {
        origenAnterior = origen
        destinos = rutas.filter { it.origen == origen }.map { it.destino }.distinct()
        binding.destino.opciones(listOf(getString(R.string.elegir_opcion)) + destinos.map(::capitalizar))
        binding.destino.setSelection(destinos.indexOf(destinoGuardado) + 1)
        binding.destino.isEnabled = destinos.isNotEmpty()
    }

    private fun estimar() {
        ocultarResultado()
        val origen = origenes.getOrNull(binding.origen.selectedItemPosition - 1)
        val destino = destinos.getOrNull(binding.destino.selectedItemPosition - 1)
        if (origen == null || destino == null) {
            binding.estado.setText(R.string.elegir_ruta)
            return
        }
        val distancia = binding.distancia.text.toString().trim().replace(',', '.').toDoubleOrNull()
        if (distancia == null || distancia !in 1.0..3000.0) {
            binding.distancia.error = getString(R.string.distancia_invalida)
            return
        }
        val viaje = Viaje(
            origen, destino, tipos[binding.embarcacion.selectedItemPosition],
            if (binding.subida.isChecked) "surcada" else "bajada",
            if (binding.vaciante.isChecked) "vaciante" else "creciente",
            distancia,
        )
        bloquearFormulario(true)
        binding.estado.setText(R.string.calculando)
        lifecycleScope.launch {
            try {
                mostrarResultado(api.estimar(viaje))
                binding.estado.text = ""
            } catch (error: CancellationException) {
                throw error
            } catch (error: HttpException) {
                binding.estado.text = detalleError(error) ?: getString(R.string.error_estimacion)
            } catch (error: Exception) {
                binding.estado.setText(R.string.error_estimacion)
            } finally {
                bloquearFormulario(false)
            }
        }
    }

    private fun bloquearFormulario(bloqueado: Boolean) {
        listOf(binding.origen, binding.embarcacion, binding.bajada, binding.subida,
            binding.creciente, binding.vaciante,
            binding.distancia, binding.calcular).forEach { it.isEnabled = !bloqueado }
        binding.destino.isEnabled = !bloqueado && destinos.isNotEmpty()
    }

    private fun mostrarResultado(estimacion: Estimacion) {
        val minutos = (estimacion.horas * 60).roundToLong()
        binding.resultado.text = getString(R.string.tiempo_horas_minutos, minutos / 60, minutos % 60)
        val detalle = when {
            estimacion.metodo == "publicado" -> SpannableStringBuilder(getString(R.string.tiempo_publicado)).apply {
                val fuente = estimacion.fuente
                val url = estimacion.fuenteUrl
                if (!fuente.isNullOrBlank()) {
                    append(" ")
                    val inicio = length
                    append(fuente)
                    if (url != null && (url.startsWith("https://") || url.startsWith("http://"))) {
                        setSpan(URLSpan(url), inicio, length, 0)
                    }
                }
            }
            estimacion.metodo == "referencial" && estimacion.velocidad != null ->
                getString(R.string.tiempo_referencial, estimacion.velocidad)
            estimacion.version != null && estimacion.mae != null ->
                getString(R.string.tiempo_modelo, estimacion.mae, estimacion.version)
            else -> ""
        }
        binding.detalle.text = detalle
        binding.detalle.isVisible = detalle.isNotEmpty()
    }

    private fun ocultarResultado() {
        binding.estado.text = ""
        binding.resultado.setText(R.string.tiempo_pendiente)
        binding.detalle.isVisible = false
    }

    private fun detalleError(error: HttpException): String? = runCatching {
        val cuerpo = error.response()?.errorBody()?.string() ?: return null
        JsonParser.parseString(cuerpo).asJsonObject.get("detail")?.asString
    }.getOrNull()

    private fun Spinner.opciones(etiquetas: List<String>) {
        adapter = ArrayAdapter(this@EstimarActivity, R.layout.valor_selector_viaje, etiquetas).apply {
            setDropDownViewResource(R.layout.opcion_selector_viaje)
        }
    }

    private fun capitalizar(nombre: String): String =
        nombre.split(' ').joinToString(" ") { it.replaceFirstChar(Char::titlecase) }
}
