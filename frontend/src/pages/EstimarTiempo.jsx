import React, { useEffect, useState } from "react";

// URL de la API (se puede cambiar con ej VITE_ML_URL)
const API = (import.meta.env.VITE_ML_URL || "http://localhost:8000").replace(/\/$/, "");

function capitalizar(texto) {
  if (!texto) return "";
  return texto
    .split(" ")
    .map((p) => p.charAt(0).toUpperCase() + p.slice(1))
    .join(" ");
}

function leerError(data) {
  if (data && typeof data.detail === "string") return data.detail;
  if (!data || typeof data !== "object") return "Error desconocido";
  const partes = [];
  for (const key of Object.keys(data)) {
    const msg = Array.isArray(data[key]) ? data[key].join(" ") : String(data[key]);
    partes.push(key + ": " + msg);
  }
  return partes.join(". ");
}

export default function EstimarTiempo() {
  const [rutas, setRutas] = useState([]);
  const [origen, setOrigen] = useState("");
  const [destino, setDestino] = useState("");
  const [tipo, setTipo] = useState("lancha");
  const [sentido, setSentido] = useState("bajada");
  const [temporada, setTemporada] = useState("creciente");
  const [distancia, setDistancia] = useState("");
  const [resultado, setResultado] = useState(null);
  const [error, setError] = useState("");
  const [cargando, setCargando] = useState(false);
  const [cargandoRutas, setCargandoRutas] = useState(true);

  // peticion de las rutas al backend
  useEffect(() => {
    let cancelado = false;

    fetch(API + "/api/rutas/")
      .then((res) => res.json().then((json) => ({ ok: res.ok, json })))
      .then(({ ok, json }) => {
        if (cancelado) return;
        if (!ok || !json.rutas) {
          setError("No pude cargar las rutas");
          setCargandoRutas(false);
          return;
        }
        setRutas(json.rutas);
        setCargandoRutas(false);
      })
      .catch(() => {
        if (!cancelado) {
          setError("No hay conexion con la API. Revisa que Django este corriendo.");
          setCargandoRutas(false);
        }
      });

    return () => {
      cancelado = true;
    };
  }, []);

  // lista de origenes unicos
  const listaOrigenes = [];
  for (let i = 0; i < rutas.length; i++) {
    if (!listaOrigenes.includes(rutas[i].origen)) {
      listaOrigenes.push(rutas[i].origen);
    }
  }

  // destinos segun el origen seleccionado
  const listaDestinos = [];
  for (let i = 0; i < rutas.length; i++) {
    if (rutas[i].origen === origen) {
      listaDestinos.push(rutas[i].destino);
    }
  }

  function onCambiarOrigen(e) {
    setOrigen(e.target.value);
    setDestino("");
    setResultado(null);
  }

  async function onSubmit(e) {
    e.preventDefault();
    setError("");
    setResultado(null);
    setCargando(true);

    const body = {
      origen: origen,
      destino: destino,
      tipo_embarcacion: tipo,
      sentido: sentido,
      temporada: temporada,
      distancia_km: Number(distancia),
    };

    try {
      const res = await fetch(API + "/api/predecir/", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(body),
      });
      const data = await res.json().catch(() => null);

      if (!res.ok || !data) {
        setError(data ? leerError(data) : "La API respondio mal (" + res.status + ")");
        setCargando(false);
        return;
      }

      setResultado(data);
    } catch (err) {
      setError("No se pudo conectar con el servicio de estimacion.");
    }

    setCargando(false);
  }

  return (
    <section className="panel">
      <h1>Estimar tiempo de viaje</h1>
      <p className="intro">
        Elige origen, destino y datos del viaje. La API te devuelve una estimacion en horas.
      </p>

      <form onSubmit={onSubmit}>
        <label>
          Origen
          <select value={origen} onChange={onCambiarOrigen} required disabled={cargandoRutas}>
            <option value="">{cargandoRutas ? "Cargando..." : "Selecciona"}</option>
            {listaOrigenes.map((o) => (
              <option key={o} value={o}>{capitalizar(o)}</option>
            ))}
          </select>
        </label>

        <label>
          Destino
          <select
            value={destino}
            onChange={(e) => setDestino(e.target.value)}
            required
            disabled={!origen || cargando}
          >
            <option value="">Selecciona</option>
            {listaDestinos.map((d) => (
              <option key={d} value={d}>{capitalizar(d)}</option>
            ))}
          </select>
        </label>

        <label>
          Embarcacion
          <select value={tipo} onChange={(e) => setTipo(e.target.value)}>
            <option value="lancha">Lancha</option>
            <option value="rapido">Rapido</option>
            <option value="ferry">Ferry</option>
          </select>
        </label>

        <label>
          Sentido
          <select value={sentido} onChange={(e) => setSentido(e.target.value)}>
            <option value="bajada">Bajada</option>
            <option value="surcada">Surcada</option>
          </select>
        </label>

        <label>
          Temporada
          <select value={temporada} onChange={(e) => setTemporada(e.target.value)}>
            <option value="creciente">Creciente</option>
            <option value="vaciante">Vaciante</option>
          </select>
        </label>

        <label>
          Distancia (km)
          <input
            type="number"
            min="1"
            max="3000"
            step="any"
            value={distancia}
            onChange={(e) => setDistancia(e.target.value)}
            required
          />
        </label>

        <button type="submit" disabled={cargando || cargandoRutas || rutas.length === 0}>
          {cargando ? "Calculando..." : "Estimar"}
        </button>
      </form>

      {error && <p className="error">{error}</p>}

      {resultado && (
        <div className="resultado">
          <strong>≈ {Number(resultado.horas_estimadas).toFixed(1)} h</strong>

          {resultado.metodo === "publicado" && (
            <p>
              Tiempo publicado (sin ajuste por distancia/temporada/sentido).{" "}
              <a href={resultado.fuente_url}>{resultado.fuente}</a>
            </p>
          )}

          {resultado.metodo === "referencial" && (
            <p>
              Estimacion referencial a {Number(resultado.velocidad_referencia_kmh).toFixed(1)} km/h.
            </p>
          )}

          {resultado.version_modelo && (
            <p>
              MAE prueba: {Number(resultado.mae_horas).toFixed(2)} h · modelo v{resultado.version_modelo}
            </p>
          )}
        </div>
      )}
    </section>
  );
}
