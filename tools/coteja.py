#!/usr/bin/env python3
"""Coteja lo que dibuja tools/pantalla.py desde la cinta con lo que pinta el juego en el emulador: la pantalla de carga, la presentacion,
el final y las 95 pantallas recien montadas (en el primer 0x9C15), fondo y sprites. Escribe work/cotejo.json."""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import maquina as Q  # noqa: E402
import partida as J  # noqa: E402
import pantalla as P  # noqa: E402
import trucos as T  # noqa: E402


def distintos(a, b):
    return sum(1 for x, y in zip(a, b) if x != y)


def fijas():
    m = Q.Maquina()
    out = {}
    m.enciende(hasta=(0x85F7,))
    out["carga"] = distintos(P.carga().indices(False), m.indices(0))
    m.enciende()
    p = P.Pantalla()
    p.presentacion()
    out["presentacion"] = distintos(p.indices(False), m.indices(0))
    e = m.guarda()
    T.con_truco(m)
    p.__init__()
    p.marcador()
    out["marcador"] = distintos(p.indices()[128 * 256:], m.indices(1)[128 * 256:])
    assert T.elector(m)
    m.pulsa("stop")                                                    # del elector, directo al combate
    assert m.hasta(0xA600) == 0xA600
    m.suelta()
    assert J.combate(m) == 0xA945 and m.hasta(0xA983) == 0xA983
    p.__init__()
    p.marcador()
    p.final()
    out["final"] = distintos(p.indices(False)[:128 * 256], m.indices(0)[:128 * 256])
    m.recupera(e)
    return m, out


def salas(m):
    """{(x, y): (bytes de VRAM distintos en el fondo, puntos distintos con sprites)}"""
    e = m.guarda()
    out = {}
    for s in F.salas():
        m.recupera(e)
        T.con_truco(m)
        if (s["x"], s["y"]) != (0, 8):                                 # en esta empieza la partida
            assert T.elector(m)
            T.va_a(m, s["x"], s["y"])
        p = P.sala_completa(s, fantomas=(m.sitio[0], m.sitio[1], 0))
        p.marcador()
        # lo del truco (0x9BA6): seis cifras en la fila 16 que no son de la pantalla; solo se miran las 16 filas del juego
        fondo = distintos(p.pat[:0x1000], m.vram[0:0x1000]) + distintos(p.col[:0x1000], m.vram[0x2000:0x3000])
        todo = distintos(p.indices()[:128 * 256], m.indices(1)[:128 * 256])
        out[s["x"], s["y"]] = (fondo, todo)
    return out


def main():
    m, d = fijas()
    print(d)
    c = salas(m)
    malas = {k: v for k, v in c.items() if v != (0, 0)}
    print("%d pantallas iguales de %d; distintas: %s" % (len(c) - len(malas), len(c), malas))
    with open(os.path.join(Q.RAIZ, "work", "cotejo.json"), "w", encoding="utf-8") as f:
        json.dump({"fijas": d, "salas": {"%d,%d" % k: v for k, v in c.items()}}, f, indent=0)


if __name__ == "__main__":
    main()
