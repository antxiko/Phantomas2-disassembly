#!/usr/bin/env python3
"""Busca la partida entera con las reglas de tools/reglas.c y la deja en work/solucion_nueva.json (la publicada es tools/solucion.json): meta a meta, las teclas de cada vuelta.

El orden de las metas lo impone el listado: cada cerradura pide su llave (0x8ED9 a 0x8F09), solo hay tres huecos en el marcador, y la cruz,
el martillo y la estaca los ocupan ya para siempre (no hay rutina que los saque)."""
import ctypes as ct
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from reglas import Reglas  # noqa: E402
import formatos as F  # noqa: E402

S = {(s["x"], s["y"]): s for s in F.salas()}


def obj(x, y, clase):
    for i, o in enumerate(S[x, y]["objetos"]):
        if o[4] == clase:
            return ("objeto", x, y, i)


PLAN=[obj(0,8,0x11),obj(1,8,0x12),obj(6,5,1),obj(2,7,5),obj(1,4,2),obj(5,3,6),("ventana",5,3,0),obj(5,2,0xF),
("ventana",4,4,0),obj(5,5,3),("ventana",6,6,0),("ventana",6,7,0),("ventana",2,4,0),obj(4,8,7),obj(2,9,0x10),("sala",2,10,0),
("objeto",3,10,0),("objeto",3,10,1),("objeto",3,10,2),("objeto",2,11,0),("objeto",2,11,1),("objeto",2,11,2),("objeto",2,11,3),("sala",2,14,0),obj(2,13,0xD),("sala",3,13,0),("sala",3,12,0),("sala",3,10,0),("sala",4,10,0),("sala",5,10,0),("sala",5,11,0),("objeto",5,11,0),obj(3,11,0x14),
("sala",5,11,0),("sala",5,10,0),("sala",6,10,0),("objeto",6,10,0),("sala",6,11,0),("sala",7,11,0),("objeto",7,12,0),obj(7,12,4),
("sala",3,13,0),("sala",3,14,0),("sala",4,15,0),("sala",5,15,0),("sala",5,14,0),("sala",6,14,0),("sala",6,13,0),("sala",7,13,0),obj(8,13,8),
("sala",9,13,0),("altura",12,12,0x50),("altura",12,12,0x70),("altura",12,12,0x88),("altura",11,12,0x70),("altura",10,12,0x98),("altura",9,12,0xA8),("altura",9,11,0x50),("altura",9,10,0x68),("altura",9,10,0x70),("altura",9,10,0x90),("altura",9,10,0xA0),("altura",10,10,0x88),("sala",11,10,0),("moto",12,10,0),obj(12,10,9),
("sala",9,13,0),("sala",8,13,0),("sala",7,13,0),("sala",6,14,0),("sala",6,15,0),("sala",7,15,0),obj(7,14,0xC),
("sala",6,15,0),("sala",6,14,0),("sala",5,14,0),("sala",4,14,0),("sala",3,13,0),("sala",3,12,0),("sala",3,10,0),("sala",2,10,0),("sala",2,9,0),
obj(4,3,0xA),("ventana",4,2,0),obj(2,3,0x13),("sala",4,1,0),("combate",4,0,0)]


def main():
    r = Reglas(6000000)
    k_, d_ = ct.c_int.in_dll(r.d, "maximo"), ct.c_int.in_dll(r.d, "detalle")
    o = []
    for g in PLAN:
        d_.value = g[0] == "ventana"
        for peso, k in ((p, q) for p in (4, 12, 1, 30) for q in (3, 2, 30, 1)):
            k_.value = k
            c = r.busca(*g, peso=peso)
            if isinstance(c, bytes):
                break
        else:
            raise SystemExit("no se llega a %s" % (g,))
        r.juega(c)
        o.append(list(g) + [c.hex()])
        print(g, len(c), "vueltas; fuerza", r.fuerza, "vidas", r.vidas, "ventanas", r.ventanas, flush=True)
    with open(os.path.join(F.RAIZ, "work", "solucion_nueva.json"), "w", encoding="utf-8", newline="\n") as f:
        json.dump(o, f, indent=0)
        f.write("\n")


if __name__ == "__main__":
    main()
