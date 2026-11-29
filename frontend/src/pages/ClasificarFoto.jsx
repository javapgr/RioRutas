import React, { useEffect, useRef, useState } from "react";
import * as tf from "@tensorflow/tfjs";

const MODELO_URL = "/modelo-embarcaciones/";
const API = (import.meta.env.VITE_ML_URL || "http://localhost:8000").replace(/\/$/, "");

const NOMBRES = {
  lancha: "Lancha",
  rapido: "Rapido",
  ferry: "Ferry",
  otro: "Otro",
};

function etiquetaBonita(tipo) {
  return NOMBRES[tipo] || tipo;
}

export default function ClasificarFoto() {
  const [modelo, setModelo] = useState(null);
  const [labels, setLabels] = useState([]);
  const [preview, setPreview] = useState(null);
  const [resultado, setResultado] = useState(null);
  const [historial, setHistorial] = useState([]);
  const [error, setError] = useState("");
  const [msgModelo, setMsgModelo] = useState("");
  const [trabajando, setTrabajando] = useState(false);

  const imgRef = useRef(null);
  const urlVieja = useRef(null);

  async function traerHistorial() {
    try {
      const res = await fetch(API + "/api/clasificaciones/");
      const data = await res.json();
      if (!res.ok || !Array.isArray(data)) {
        setError("No se pudo leer el historial");
        return;
      }
      // solo muestro  5  recientes
      setHistorial(data.slice(0, 5));
    } catch (e) {
      setError("API apagada? No cargue el historial.");
    }
  }

  //  modelo + historial al entrar
  useEffect(() => {
    let vivo = true;

    async function iniciar() {
      try {
        const metaRes = await fetch(MODELO_URL + "metadata.json");
        const metaTxt = await metaRes.text();
        if (!metaRes.ok || metaTxt.trim().startsWith("<")) {
          throw new Error("falta metadata");
        }
        const meta = JSON.parse(metaTxt);
        if (!meta.labels || meta.labels.length === 0) {
          throw new Error("metadata sin labels");
        }

        const red = await tf.loadLayersModel(MODELO_URL + "model.json");
        if (!vivo) {
          red.dispose();
          return;
        }
        setModelo(red);
        setLabels(meta.labels);
      } catch (e) {
        if (vivo) {
          setMsgModelo(
            "Falta el modelo. Copia model.json, metadata.json y weights.bin en frontend/public/modelo-embarcaciones/"
          );
        }
      }
    }

    iniciar();
    traerHistorial();

    return () => {
      vivo = false;
    };
  }, []);

  // limpieza de objectURL al salir
  useEffect(() => {
    return () => {
      if (urlVieja.current) URL.revokeObjectURL(urlVieja.current);
    };
  }, []);

  function onElegirFoto(e) {
    const file = e.target.files && e.target.files[0];
    if (!file) return;

    if (urlVieja.current) URL.revokeObjectURL(urlVieja.current);
    const url = URL.createObjectURL(file);
    urlVieja.current = url;

    setResultado(null);
    setError("");
    setPreview(url);
  }

  async function clasificar() {
    if (!modelo || !imgRef.current || labels.length === 0) return;

    setTrabajando(true);
    setError("");
    let tensorSalida = null;

    try {
      // Teachable Machine
      tensorSalida = tf.tidy(() => {
        const pixels = tf.browser.fromPixels(imgRef.current);
        const h = pixels.shape[0];
        const w = pixels.shape[1];
        const lado = Math.min(h, w);
        const y0 = Math.floor((h - lado) / 2);
        const x0 = Math.floor((w - lado) / 2);
        const crop = pixels.slice([y0, x0, 0], [lado, lado, 3]);
        const resized = tf.image.resizeBilinear(crop, [224, 224]);
        const normalizado = resized.toFloat().div(127.5).sub(1).expandDims(0);
        return modelo.predict(normalizado);
      });

      const probs = Array.from(await tensorSalida.data());
      let mejor = 0;
      for (let i = 1; i < probs.length; i++) {
        if (probs[i] > probs[mejor]) mejor = i;
      }

      const tipo = labels[mejor];
      if (!tipo) throw new Error("Clase rara del modelo");

      const item = {
        tipo: tipo,
        confianza: probs[mejor],
        origen: "web",
      };
      setResultado(item);

      // solo tipo + confianza
      const res = await fetch(API + "/api/clasificaciones/", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(item),
      });
      if (!res.ok) {
        throw new Error("No se guardo en el historial (HTTP " + res.status + ")");
      }
      await traerHistorial();
    } catch (e) {
      setError(e.message || "Fallo al clasificar");
    }

    if (tensorSalida) tensorSalida.dispose();
    setTrabajando(false);
  }

  const listo = modelo && labels.length > 0;

  return (
    <section className="panel">
      <h1>Clasificar foto</h1>
      <p className="intro">
        La clasificacion corre en tu navegador. Solo se guarda la clase y la confianza, no la imagen.
      </p>

      <label className="archivo">
        Elegir foto
        <input type="file" accept="image/*" disabled={!listo} onChange={onElegirFoto} />
      </label>

      {!listo && !msgModelo && <p>Cargando modelo...</p>}
      {msgModelo && <p className="error">{msgModelo}</p>}

      {preview && (
        <img
          ref={imgRef}
          className="foto"
          src={preview}
          alt="foto a clasificar"
          width={300}
          onLoad={clasificar}
        />
      )}

      {trabajando && <p>Clasificando...</p>}

      {resultado && (
        <h2>
          {etiquetaBonita(resultado.tipo)} · {Math.round(resultado.confianza * 100)} %
        </h2>
      )}

      {error && <p className="error">{error}</p>}

      <h2>Ultimas clasificaciones</h2>
      {historial.length === 0 ? (
        <p>Aun no hay nada en el historial.</p>
      ) : (
        <ul className="historial">
          {historial.map((c) => (
            <li key={c.id}>
              {etiquetaBonita(c.tipo)} · {Math.round(c.confianza * 100)} % · {c.origen}
            </li>
          ))}
        </ul>
      )}
    </section>
  );
}
