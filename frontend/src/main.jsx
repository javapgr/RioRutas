import React from "react";
import { createRoot } from "react-dom/client";
import EstimarTiempo from "./pages/EstimarTiempo.jsx";
import "./styles.css";

createRoot(document.getElementById("root")).render(
  <>
    <header><nav aria-label="Menú principal">
      <a className="marca" href="/">RíoRutas</a>
      <a href="/estimar" aria-current={location.pathname === "/estimar" ? "page" : undefined}>Estimar tiempo</a>
    </nav></header>
    <main>{["/", "/estimar", "/estimar/"].includes(location.pathname)
      ? <EstimarTiempo />
      : <p>Página no disponible. <a href="/estimar">Estimar tiempo</a></p>}
    </main>
  </>
);
