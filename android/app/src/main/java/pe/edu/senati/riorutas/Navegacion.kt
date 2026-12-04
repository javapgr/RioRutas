package pe.edu.senati.riorutas

import android.animation.ValueAnimator
import android.graphics.Color
import android.view.animation.AccelerateDecelerateInterpolator
import androidx.core.view.doOnLayout
import pe.edu.senati.riorutas.databinding.NavegacionMonocromaBinding

internal fun NavegacionMonocromaBinding.marcarPestana(vision: Boolean, animar: Boolean) {
    estimar.isSelected = !vision
    clasificar.isSelected = vision
    root.doOnLayout {
        val desplazamiento = (clasificar.left - estimar.left).toFloat()
        val destino = if (vision) desplazamiento else 0f
        fun pintar(posicion: Float, sobreVision: Boolean) {
            indicador.translationX = posicion
            estimar.setColorFilter(if (sobreVision) Color.WHITE else Color.BLACK)
            clasificar.setColorFilter(if (sobreVision) Color.BLACK else Color.WHITE)
        }
        if (animar) {
            val inicio = if (vision) 0f else desplazamiento
            pintar(inicio, !vision)
            ValueAnimator.ofFloat(inicio, destino).apply {
                duration = 190
                interpolator = AccelerateDecelerateInterpolator()
                addUpdateListener {
                    val sobreVision = if (it.animatedFraction < 0.5f) !vision else vision
                    pintar(it.animatedValue as Float, sobreVision)
                }
                start()
            }
        } else {
            pintar(destino, vision)
        }
    }
}
