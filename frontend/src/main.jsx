import React, { lazy, Suspense } from "react";
import { createRoot } from "react-dom/client";
import EstimarTiempo from "./pages/EstimarTiempo.jsx";
import "./styles.css";

const ClasificarFoto = lazy(() => import("./pages/ClasificarFoto.jsx"));

const ruta = location.pathname.replace(/\/$/, "") || "/";
const pagina = ruta === "/clasificar"
  ? "clasificar"
  : (ruta === "/" || ruta === "/estimar" ? "estimar" : "otra");

document.title = pagina === "clasificar" ? "Clasificar foto | RíoRutas" : "Estimar tiempo | RíoRutas";

createRoot(document.getElementById("root")).render(
  <>
    <header><nav aria-label="Menú principal">
      <a className="marca" href="/">RíoRutas</a>
      <span className="enlaces">
        <a href="/estimar" aria-current={ruta === "/estimar" ? "page" : undefined}>Estimar tiempo</a>
        <a href="/clasificar" aria-current={ruta === "/clasificar" ? "page" : undefined}>Clasificar foto</a>
      </span>
    </nav></header>
    <main>
      {pagina === "estimar" && <EstimarTiempo />}
      {pagina === "clasificar" && (
        <Suspense fallback={<p>Cargando…</p>}>
          <ClasificarFoto />
        </Suspense>
      )}
      {pagina === "otra" && <p>Página no disponible. <a href="/estimar">Estimar tiempo</a></p>}
    </main>
  </>
);
