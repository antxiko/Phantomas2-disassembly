#!/usr/bin/env python3
"""Los formatos de Phantomas 2, leidos de los ficheros de la cinta (work/*.raw) tal como los leen las rutinas del juego.

Memoria: el fichero "juego" esta en 0x8598-0xDB00; el bloque de datos del fichero "mapa" (0x85FC en la carga) acaba en 0x4000-0x7BCF.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
CARGA = 0x8598
N_MAPA = 0x3BD0            # ld bc,0x3BD0 de 0x85E4 (mapa)


def lee(nombre):
    with open(os.path.join(W, nombre + ".raw"), "rb") as f:
        return f.read()


def memoria():
    """La RAM con el juego cargado, antes de arrancar: el mapa en 0x4000 y el juego en 0x8598."""
    m = bytearray(0x10000)
    d = lee("datos")[:N_MAPA]
    m[0x4000:0x4000 + len(d)] = d
    j = lee("juego")
    m[CARGA:CARGA + len(j)] = j
    # 0x8687: el simbolo del copyright ocupa el sitio de '!'
    m[0xD174:0xD17C] = m[0x876B:0x8773]
    return m


M = memoria()


def b(a):
    return M[a & 0xFFFF]


def w(a):
    return M[a & 0xFFFF] | M[(a + 1) & 0xFFFF] << 8


N_SALAS = 0x5F             # ld b,0x5F de 0x9255


def salas():
    """Las 95 salas de 0x4000: cada una con sus once listas, en el orden en que las recorre 0x9316."""
    out = []
    a = 0x4000
    for _ in range(N_SALAS):
        s = {"dir": a, "x": b(a), "y": b(a + 1), "largo": b(a + 2)}
        p = a + 3

        def lista(p, n):
            k = b(p)
            return p + 1 + k * n, [[p + 1 + i * n] + list(M[p + 1 + i * n:p + 1 + i * n + n]) for i in range(k)]
        p, s["tiras"] = lista(p, 6)
        p, s["dibujos"] = lista(p, 4)
        p, s["enemigos"] = lista(p, 8)
        p, s["caen"] = lista(p, 7)
        p, s["dardos"] = lista(p, 4)
        p, s["ascensores"] = lista(p, 6)
        p, s["rayos"] = lista(p, 5)
        p, s["fuegos"] = lista(p, 5)
        n = b(p)
        s["cerrojos"] = []
        s["cerradura"] = None
        if n:
            s["cerradura"] = (p + 1, b(p + 1), b(p + 2), b(p + 3))
            s["cerrojos"] = [[p + 4 + i * 4] + list(M[p + 4 + i * 4:p + 8 + i * 4]) for i in range(n)]
            p += 4 + n * 4
        else:
            p += 1
        p, s["objetos"] = lista(p, 6)
        s["fin"] = p
        out.append(s)
        a += s["largo"]
    return out


if __name__ == "__main__":
    for s in salas():
        print("%04X (%2d,%2d) largo %3d resto %d" % (s["dir"], s["x"], s["y"], s["largo"], s["dir"] + s["largo"] - s["fin"]))
        for k in ("tiras", "dibujos", "enemigos", "caen", "dardos", "ascensores", "rayos", "fuegos", "cerrojos", "objetos"):
            if s[k]:
                print("   %-10s %s" % (k, "  ".join(" ".join("%02X" % v for v in r[1:]) for r in s[k])))
        if s["cerradura"]:
            print("   cerradura", ["%02X" % v for v in s["cerradura"]])
