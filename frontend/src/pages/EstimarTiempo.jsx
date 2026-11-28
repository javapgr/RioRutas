import React, { useEffect, useState } from "react";

const API = (import.meta.env.VITE_ML_URL || "http://localhost:8000").replace(/\/$/, "");
const formato = new Intl.NumberFormat("es-PE", { maximumFractionDigits: 2 });

function mensajeError(datos) {
  if (typeof datos.detail === "string") return datos.detail;
  return Object.entries(datos).map(([campo, mensaje]) =>
    `${campo.replaceAll("_", " ")}: ${[].concat(mensaje).join(" ")}`
  ).join(". ");
}

export default function EstimarTiempo() {
  const [rutas, guardarRutas] = useState([]);
  const [origen, guardarOrigen] = useState("");
  const [destino, guardarDestino] = useState("");
  const [cargandoRutas, guardarCargandoRutas] = useState(true);
  const [errorRutas, guardarErrorRutas] = useState("");
  const [resultado, guardarResultado] = useState(null);
  const [error, guardarError] = useState("");
  const [cargando, guardarCargando] = useState(false);

  useEffect(() => {
    const controlador = new AbortController();

    async function cargarRutas() {
      try {
        const respuesta = await fetch(`${API}/api/rutas/`, { signal: controlador.signal });
        const contenido = await respuesta.json().catch(() => null);
        if (!respuesta.ok || !Array.isArray(contenido?.rutas)) {
          throw new Error(contenido ? mensajeError(contenido) : `Respuesta no disponible (HTTP ${respuesta.status}).`);
        }
        guardarRutas(contenido.rutas);
        if (contenido.rutas.length === 0) guardarErrorRutas("No hay rutas disponibles para mostrar.");
      } catch (fallo) {
        if (fallo.name !== "AbortError") {
          guardarErrorRutas(fallo instanceof TypeError
            ? "No se pudieron cargar las rutas. Verifica que el servicio esté activo."
            : fallo.message);
        }
      } finally {
        if (!controlador.signal.aborted) guardarCargandoRutas(false);
      }
    }

    cargarRutas();
    return () => controlador.abort();
  }, []);

  const origenes = [...new Set(rutas.map((ruta) => ruta.origen))];
  const destinos = rutas
    .filter((ruta) => ruta.origen === origen)
    .map((ruta) => ruta.destino);

  async function enviar(evento) {
    evento.preventDefault();
    const datos = Object.fromEntries(new FormData(evento.currentTarget));
    datos.distancia_km = Number(datos.distancia_km);
    guardarResultado(null);
    guardarError("");
    guardarCargando(true);
    try {
      const respuesta = await fetch(`${API}/api/predecir/`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(datos),
      });
      const contenido = await respuesta.json().catch(() => null);
      if (!respuesta.ok || !contenido) {
        throw new Error(contenido ? mensajeError(contenido) : `Respuesta no disponible (HTTP ${respuesta.status}).`);
      }
      guardarResultado(contenido);
    } catch (fallo) {
      guardarError(fallo instanceof TypeError ? "No se pudo conectar con el servicio de estimación." : fallo.message);
    } finally {
      guardarCargando(false);
    }
  }

  return (
    <section className="panel" aria-labelledby="titulo">
      <div className="encabezado-panel">
        <p className="etiqueta">RÍORUTAS · PLANIFICADOR FLUVIAL</p>
        <h1 id="titulo">Tu recorrido, a otra velocidad.</h1>
        <p className="introduccion">Elige una ruta disponible y consulta una estimación para organizar tu viaje por el río.</p>
      </div>
      <form onSubmit={enviar}>
        <fieldset disabled={cargando || cargandoRutas || rutas.length === 0}>
          <legend>Detalles del recorrido</legend>
          <label>Puerto de salida
            <select name="origen" value={origen} onChange={(evento) => {
              guardarOrigen(evento.target.value);
              guardarDestino("");
            }} required>
              <option value="">{cargandoRutas ? "Cargando rutas..." : "Selecciona un puerto"}</option>
              {origenes.map((puerto) => <option key={puerto} value={puerto}>{nombreVisible(puerto)}</option>)}
            </select>
          </label>
          <label>Puerto de llegada
            <select name="destino" value={destino} onChange={(evento) => guardarDestino(evento.target.value)} required disabled={!origen || cargando || cargandoRutas}>
              <option value="">Selecciona un destino</option>
              {destinos.map((puerto) => <option key={puerto} value={puerto}>{nombreVisible(puerto)}</option>)}
            </select>
          </label>
          <label>Embarcación<select name="tipo_embarcacion">
            <option value="lancha">Lancha</option><option value="rapido">Rápido</option><option value="ferry">Ferry</option>
          </select></label>
          <label>Sentido<select name="sentido">
            <option value="bajada">Bajada</option><option value="surcada">Surcada</option>
          </select></label>
          <label>Temporada<select name="temporada">
            <option value="creciente">Creciente</option><option value="vaciante">Vaciante</option>
          </select></label>
          <label>Distancia (km)<input type="number" name="distancia_km" min={1} max={3000} step="any" required /></label>
          <button>{cargando ? "Calculando estimación..." : "Consultar mi recorrido"}</button>
        </fieldset>
      </form>
      {errorRutas && <p className="error" role="alert">{errorRutas}</p>}
      {error && <p className="error" role="alert">{error}</p>}
      <div role="status">{resultado && <div className="resultado">
        <strong>≈ {formato.format(resultado.horas_estimadas)} h</strong>
        {resultado.metodo === "publicado" && (
          <p>Tiempo publicado para esta ruta y embarcación, sin ajuste por distancia ingresada, temporada o sentido seleccionado. <a href={resultado.fuente_url}>{resultado.fuente}</a></p>
        )}
        {resultado.metodo === "referencial" && (
          <p>Estimación referencial con una velocidad supuesta de {formato.format(resultado.velocidad_referencia_kmh)} km/h.</p>
        )}
        {resultado.version_modelo && (
          <p>Error absoluto medio en prueba de {formato.format(resultado.mae_horas)} h · Modelo v{resultado.version_modelo}</p>
        )}
      </div>}</div>
    </section>
  );
}

function nombreVisible(nombre) {
  return nombre.split(" ").map((palabra) =>
    palabra ? palabra[0].toLocaleUpperCase("es-PE") + palabra.slice(1) : palabra
  ).join(" ");
}
