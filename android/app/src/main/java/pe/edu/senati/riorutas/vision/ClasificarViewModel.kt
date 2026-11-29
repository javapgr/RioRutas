package pe.edu.senati.riorutas.vision

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.SharedFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asSharedFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class ClasificarViewModel @JvmOverloads constructor(
    private val repositorio: ClasificacionRepositorio = ClasificacionRepositorio.crear(),
) : ViewModel() {
    private val _historial = MutableStateFlow<List<ClasificacionDto>>(emptyList())
    val historial: StateFlow<List<ClasificacionDto>> = _historial.asStateFlow()

    private val _aviso = MutableSharedFlow<String>()
    val aviso: SharedFlow<String> = _aviso.asSharedFlow()

    fun cargarHistorial() {
        viewModelScope.launch {
            runCatching { repositorio.historial() }
                .onSuccess { _historial.value = it.take(5) }
                .onFailure { _aviso.emit("No se pudo leer el historial: ${it.message}") }
        }
    }

    fun registrar(tipo: String, confianza: Float) {
        viewModelScope.launch {
            runCatching { repositorio.registrar(tipo, confianza) }
                .onSuccess { cargarHistorial() }
                .onFailure { _aviso.emit("No se guardó: ${it.message}") }
        }
    }
}
