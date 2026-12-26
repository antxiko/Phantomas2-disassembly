"""Los ficheros BIN de la cinta y los listados que salen de cada uno.

FICHEROS: nombre en la cinta, bloque de datos, carga y arranque de la cabecera, y los listados que lo componen, en orden.
MODULOS: listado -> (fichero, bloque, origen del listado, primer byte y ultimo + 1 dentro del fichero).

Los tres ficheros cargan en 0x8598 y arrancan ahi (BLOAD ... ,R), uno detras de otro: cada uno pisa al anterior. El fichero "mapa" lleva
100 bytes de programa que copian lo que hay detras a la RAM de 0x4000; por eso da dos listados: "mapa", en la direccion de carga, y
"datos", en la direccion donde el juego lo lee. El cargador BASIC esta aparte, en src/phant2.bas. Los 6 bytes de cabecera de cada fichero
(carga, final y arranque) los pone tools/monta_cinta.py: el final sale de la carga y del tamano.
"""
FICHEROS = [
    ("pantal", "block07.raw", 0x8598, 0x8598, ["pantal"]),        # la pantalla de carga
    ("mapa  ", "block09.raw", 0x8598, 0x8598, ["mapa", "datos"]),  # las salas y los sprites
    ("juego ", "block11.raw", 0x8598, 0x8598, ["juego"]),         # el juego
]
MODULOS = {
    "pantal": ("pantal", "block07.raw", 0x8598, 0, 7529),
    "mapa":   ("mapa  ", "block09.raw", 0x8598, 0, 100),
    "datos":  ("mapa  ", "block09.raw", 0x4000, 100, 15451),
    "juego":  ("juego ", "block11.raw", 0x8598, 0, 21865),
}
CODIGO = list(MODULOS)
BASIC = ("phant2", "block05.raw")
