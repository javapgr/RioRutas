import React, { useEffect, useRef, useState } from "react";
import * as tf from "@tensorflow/tfjs";

const RUTA = "/modelo-embarcaciones/";
const API = (import.meta.env.VITE_ML_URL || "http://localhost:8000").replace(/\/$/, "");
const NOMBRES = { lancha: "Lancha", rapido: "Rápido", ferry: "Ferry", otro: "Otro" };
const CLASES = Object.keys(NOMBRES);

function nombreVisible(tipo) {
  return NOMBRES[tipo] || tipo;
}

async function leerJson(ruta, nombre) {
  const respuesta = await fetch(ruta);
  const tipo = respuesta.headers.get("content-type") || "";
  const texto = await respuesta.text();
  // En desarrollo, Vite responde con index.html si el archivo no existe.
  if (!respuesta.ok || texto.trim().startsWith("<") || !tipo.includes("json")) {
    throw new Error(`No está ${nombre}.`);
  }
  try {
    return JSON.parse(texto);
  } catch {
    throw new Error(`${nombre} no es un JSON válido.`);
  }
}

function mensajeError(datos) {
  if (!datos || typeof datos !== "object") return "No se pudo guardar la clasificación.";
  if (typeof datos.detail === "string") return datos.detail;
  return Object.entries(datos).map(([campo, mensaje]) =>
    `${campo}: ${[].concat(mensaje).join(" ")}`
  ).join(". ");
}

export default function ClasificarFoto() {
  const [modelo, setModelo] = useState(null);
  const [etiquetas, setEtiquetas] = useState([]);
  const [foto, setFoto] = useState(null);
  const [resultado, setResultado] = useState(null);
  const [historial, setHistorial] = useState([]);
  const [errorModelo, setErrorModelo] = useState("");
  const [error, setError] = useState("");
  const [errorHistorial, setErrorHistorial] = useState("");
  const [clasificando, setClasificando] = useState(false);
  const img = useRef(null);
  const fotoAnterior = useRef(null);

  async function cargarHistorial() {
    try {
      const respuesta = await fetch(`${API}/api/clasificaciones/`);
      const datos = await respuesta.json().catch(() => null);
      if (!respuesta.ok || !Array.isArray(datos)) {
        throw new Error(datos ? mensajeError(datos) : "No se pudo leer el historial.");
      }
      setHistorial(datos.slice(0, 5));
      setErrorHistorial("");
    } catch (fallo) {
      setErrorHistorial(fallo instanceof TypeError
        ? "No se pudo cargar el historial. Verifica que la API esté activa."
        : fallo.message);
    }
  }

  useEffect(() => {
    let activo = true;

    async function cargarModelo() {
      try {
        const meta = await leerJson(RUTA + "metadata.json", "metadata.json");
        if (!Array.isArray(meta.labels) || meta.labels.length === 0) {
          throw new Error("metadata.json no trae etiquetas.");
        }
        const red = await tf.loadLayersModel(RUTA + "model.json");
        if (!activo) {
          red.dispose();
          return;
        }
        setModelo(red);
        setEtiquetas(meta.labels);
      } catch (fallo) {
        if (!activo) return;
        const crudo = fallo instanceof Error ? fallo.message : "";
        const ausente = /doctype|not valid JSON|404|Failed to fetch|No está/i.test(crudo);
        setErrorModelo(
          "No se encontró el modelo de embarcaciones. Copia model.json, metadata.json y weights.bin en frontend/public/modelo-embarcaciones/ y vuelve a cargar la página."
          + (ausente || !crudo ? "" : ` (${crudo})`)
        );
      }
    }

    cargarModelo();
    cargarHistorial();
    return () => {
      activo = false;
    };
  }, []);

  useEffect(() => () => {
    if (fotoAnterior.current) URL.revokeObjectURL(fotoAnterior.current);
  }, []);

  async function clasificar() {
    if (!modelo || !img.current || etiquetas.length === 0) return;
    setError("");
    setClasificando(true);
    let salida;
    try {
      salida = tf.tidy(() => {
        const t = tf.browser.fromPixels(img.current);
        const [h, w] = t.shape;
        const s = Math.min(h, w); // recorte cuadrado al centro, como Teachable Machine
        const cuadro = t.slice(
          [Math.floor((h - s) / 2), Math.floor((w - s) / 2), 0],
          [s, s, 3],
        );
        const x = tf.image.resizeBilinear(cuadro, [224, 224]).toFloat().div(127.5).sub(1).expandDims(0);
        return modelo.predict(x);
      });
      const probs = Array.from(await salida.data());
      const i = probs.indexOf(Math.max(...probs));
      const tipo = etiquetas[i];
      if (!tipo) throw new Error("El modelo no devolvió una clase reconocible.");
      const nuevo = { tipo, confianza: probs[i], origen: "web" };
      setResultado(nuevo);
      const respuesta = await fetch(`${API}/api/clasificaciones/`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(nuevo),
      });
      if (!respuesta.ok) {
        const detalle = await respuesta.json().catch(() => null);
        throw new Error(detalle ? mensajeError(detalle) : `No se guardó la clasificación (HTTP ${respuesta.status}).`);
      }
      await cargarHistorial();
    } catch (fallo) {
      setError(fallo instanceof TypeError
        ? "No se pudo conectar con la API para guardar el resultado. La foto no salió de este navegador."
        : fallo.message);
    } finally {
      salida?.dispose();
      setClasificando(false);
    }
  }

  function elegirFoto(evento) {
    const archivo = evento.target.files?.[0];
    if (!archivo) return;
    if (fotoAnterior.current) URL.revokeObjectURL(fotoAnterior.current);
    const url = URL.createObjectURL(archivo);
    fotoAnterior.current = url;
    setResultado(null);
    setError("");
    setFoto(url);
  }

  const listo = Boolean(modelo && etiquetas.length > 0);
  const etiquetasDistintas = etiquetas.some((etiqueta) => !CLASES.includes(etiqueta));

  return (
    <section className="panel" aria-labelledby="titulo-clasificar">
      <div className="encabezado-panel">
        <p className="etiqueta">RÍORUTAS · VISIÓN</p>
        <h1 id="titulo-clasificar">¿Qué embarcación es?</h1>
        <p className="introduccion">
          Elige una foto. La clasificación ocurre en este navegador y la imagen no se envía a ningún servidor. Solo se guarda la clase y la confianza.
        </p>
      </div>
      <label className="archivo">Foto de la embarcación
        <input type="file" accept="image/*" disabled={!listo} onChange={elegirFoto} />
      </label>
      {!listo && !errorModelo && <p>Cargando modelo…</p>}
      {errorModelo && <p className="error" role="alert">{errorModelo}</p>}
      {etiquetasDistintas && (
        <p className="aviso" role="status">
          El modelo tiene clases distintas de lancha, rapido, ferry y otro. Django solo acepta esos nombres, en minúsculas y sin tildes.
        </p>
      )}
      {foto && <img ref={img} className="foto" src={foto} onLoad={clasificar} alt="Foto a clasificar" width={300} />}
      {clasificando && <p role="status">Clasificando…</p>}
      {resultado && (
        <h2>{nombreVisible(resultado.tipo)} · {Math.round(resultado.confianza * 100)} %</h2>
      )}
      {error && <p className="error" role="alert">{error}</p>}
      <h2>Últimas clasificaciones</h2>
      {errorHistorial && <p className="error" role="alert">{errorHistorial}</p>}
      {historial.length === 0 && !errorHistorial
        ? <p>Aún no hay clasificaciones.</p>
        : (
          <ul className="historial">
            {historial.map((c) => (
              <li key={c.id}>{nombreVisible(c.tipo)} · {Math.round(c.confianza * 100)} % · {c.origen}</li>
            ))}
          </ul>
        )}
    </section>
  );
}
