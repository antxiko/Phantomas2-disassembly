#!/usr/bin/env python3
"""De los bloques de la cinta (work/cinta, de tools/tsx_parse.py) a los binarios sin cabecera (work/<listado>.raw), y de paso comprueba
que la cabecera de cada fichero es la que dice tools/modulos.py. Guarda en src/cinta.json los parametros de cada bloque del TSX (pausas,
pilotos, metadatos del volcado), que hacen falta para volver a montar la cinta."""
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import FICHEROS, MODULOS  # noqa: E402


def main():
    w = os.path.join(RAIZ, "work")
    for nombre, bloque, carga, arranque, listados in FICHEROS:
        with open(os.path.join(w, "cinta", bloque), "rb") as f:
            d = f.read()
        assert struct.unpack("<3H", d[:6]) == (carga, carga + len(d) - 7, arranque), nombre
        d = d[6:]
        assert sum(MODULOS[m][4] - MODULOS[m][3] for m in listados) == len(d)
        for m in listados:
            _, _, org, a, z = MODULOS[m]
            with open(os.path.join(w, m + ".raw"), "wb") as f:
                f.write(d[a:z])
            print("  %-7s 0x%04X-0x%04X  %5d bytes" % (m, org, org + z - a - 1, z - a))
    with open(os.path.join(w, "cinta", "manifest.json"), encoding="utf-8") as f:
        man = json.load(f)
    with open(os.path.join(RAIZ, "src", "cinta.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump(man, f, indent=1)
        f.write("\n")


main()
