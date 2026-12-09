from http.server import HTTPServer, BaseHTTPRequestHandler
from urllib.parse import parse_qs
from html import escape
import sqlite3

DB = "/data/reservas.db"

with sqlite3.connect(DB) as conn:
    conn.execute("""
        CREATE TABLE IF NOT EXISTS reservas (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT NOT NULL,
            aula TEXT NOT NULL
        )
    """)

class App(BaseHTTPRequestHandler):

    def do_GET(self):
        with sqlite3.connect(DB) as conn:
            reservas = conn.execute(
                "SELECT nombre, aula FROM reservas"
            ).fetchall()

        pagina = """
        <meta charset="UTF-8">
        <h1>Operacion Esclusa</h1>
        <h2>Sistema de reservas de aulas</h2>
        <form method="POST">
            Nombre: <input name="nombre" required>
            Aula: <input name="aula" required>
            <button>Reservar</button>
        </form>
        <h2>Reservas registradas</h2>
        """

        for nombre, aula in reservas:
            pagina += f"<p>{escape(nombre)} - {escape(aula)}</p>"

        self.send_response(200)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.end_headers()
        self.wfile.write(pagina.encode("utf-8"))

    def do_POST(self):
        datos = parse_qs(
            self.rfile.read(int(self.headers["Content-Length"])).decode()
        )

        with sqlite3.connect(DB) as conn:
            conn.execute(
                "INSERT INTO reservas (nombre, aula) VALUES (?, ?)",
                (datos["nombre"][0], datos["aula"][0])
            )

        self.send_response(303)
        self.send_header("Location", "/")
        self.end_headers()

HTTPServer(("0.0.0.0", 8080), App).serve_forever()
