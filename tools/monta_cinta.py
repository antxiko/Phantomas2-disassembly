#!/usr/bin/env python3
"""Monta la cinta con lo que dan los listados ensamblados y el cargador BASIC, y comprueba que sale la original.

El cargador (src/phant2.bas) va en ASCII: cabecera de diez 0xEA y su nombre, y un bloque de 256 bytes con las lineas acabadas en CR LF y
relleno con 0x1A. Cada fichero binario: cabecera de diez 0xD0 y el nombre, y detras las tres palabras carga, final y arranque mas los
bytes de sus listados ensamblados (work/monta/<listado>.bin). Los parametros de cada bloque del TSX (pausas, pilotos, metadatos del volcado)
vienen de src/cinta.json.
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import BASIC, FICHEROS  # noqa: E402
SHA = "08942d84427da2bbbb61a7650723e8130fb9b9d5febabdfdfafa01a2e848c6bb"


def basic():
    with open(os.path.join(RAIZ, "src", "phant2.bas"), encoding="ascii") as f:
        t = "".join(ln.rstrip("\r\n") + "\r\n" for ln in f)
    return t.encode("ascii").ljust(256, b"\x1a")


def bloques(carpeta):
    out = [bytes([0xEA] * 10) + BASIC[0].encode(), basic()]
    for nombre, _, carga, arranque, listados in FICHEROS:
        d = b""
        for m in listados:
            with open(os.path.join(carpeta, m + ".bin"), "rb") as f:
                d += f.read()
        out.append(bytes([0xD0] * 10) + nombre.encode())
        out.append(struct.pack("<3H", carga, carga + len(d) - 1, arranque) + d)
    return out


def monta(carpeta):
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    datos = iter(bloques(carpeta))
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        pay = next(datos) if b.get("data") else b""
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay)) + head + pay
        else:
            out += head + pay
    return bytes(out)


def main():
    t = monta(os.path.join(RAIZ, "work", "monta"))
    h = hashlib.sha256(t).hexdigest()
    with open(os.path.join(RAIZ, "work", "monta", "cinta.tsx"), "wb") as f:
        f.write(t)
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    sys.exit(0 if h == SHA else 1)


if __name__ == "__main__":
    main()
