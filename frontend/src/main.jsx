import React from "react";
import { createRoot } from "react-dom/client";
import EstimarTiempo from "./pages/EstimarTiempo.jsx";
import ClasificarFoto from "./pages/ClasificarFoto.jsx";
import "./styles.css";

// rutas sin react-router
let path = window.location.pathname;
if (path.endsWith("/") && path.length > 1) {
  path = path.slice(0, -1);
}
if (path === "") path = "/";

let pagina = "otra";
if (path === "/" || path === "/estimar") {
  pagina = "estimar";
} else if (path === "/clasificar") {
  pagina = "clasificar";
}

if (pagina === "clasificar") {
  document.title = "Clasificar foto | RioRutas";
} else {
  document.title = "Estimar tiempo | RioRutas";
}

createRoot(document.getElementById("root")).render(
  <>
    <header>
      <nav>
        <a className="marca" href="/">RioRutas</a>
        <span className="enlaces">
          <a href="/estimar">Estimar tiempo</a>
          <a href="/clasificar">Clasificar foto</a>
        </span>
      </nav>
    </header>
    <main>
      {pagina === "estimar" && <EstimarTiempo />}
      {pagina === "clasificar" && <ClasificarFoto />}
      {pagina === "otra" && (
        <p>
          Pagina no encontrada. <a href="/estimar">Ir a estimar</a>
        </p>
      )}
    </main>
  </>
);
