#!/usr/bin/env python3
"""Que datos del juego no lee nadie. Juega la partida entera (presentacion, solucion, combate, final) y otra con el truco que visita las 95
pantallas y espera en cada una, apuntando cada byte de la RAM que se lee, y cruza lo leido con las zonas de datos de las notas.
Escribe work/lecturas.json: zona -> bytes leidos y total. Lo que sale con 0 no lo lee nada en esas partidas, que no es lo mismo que nunca."""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as Q  # noqa: E402
import partida as J  # noqa: E402
import trucos as T  # noqa: E402
import formatos as F  # noqa: E402

RAIZ = Q.RAIZ


def main():
    m = Q.Maquina()
    m.enciende()
    e = m.guarda()
    for i in range(65536):
        m.leido[i] = m.visto[i] = 0
    m.empieza()
    p = None
    for _, _, _, _, t in J.solucion():
        for k in t:
            p = J.vuelta(m, *J.teclas(k))
    assert p == 0xA600
    assert J.combate(m) == 0xA945
    assert m.hasta(Q.PRESENTACION, tope=20000) == Q.PRESENTACION
    solo = sum(m.visto[a] for a in range(0x8598, 0xDB01))
    for s in F.salas():
        m.recupera(e)
        T.con_truco(m)
        assert T.elector(m)
        T.va_a(m, s["x"], s["y"])
        for i in range(140):
            m.mem[0x9491] = 0x58                                       # que no se quede sin fuerza mientras mira
            if m.vuelta(*(("der", "izq")[i // 20 % 2], "arriba")) != Q.VUELTA or m.pantalla_xy != (s["x"], s["y"]):
                break
    ins = set()
    with open(os.path.join(RAIZ, "src", "juego.asm"), encoding="utf-8") as f:
        for ln in f:
            q = re.match(r"^\t(?!def)[^;]+;([0-9a-f]{4})\b", ln)
            if q:
                ins.add(int(q.group(1), 16))
    hechas = sum(1 for a in ins if m.visto[a])
    print("instrucciones del fichero juego ejecutadas: %d de %d (%.1f %%)" % (hechas, len(ins), 100.0 * hechas / len(ins)))
    print("sin ejecutar: " + " ".join("%04X" % a for a in sorted(ins) if not m.visto[a]))
    out = {}
    for n in ("juego", "datos"):
        with open(os.path.join(RAIZ, "src", n + ".notes"), encoding="utf-8") as f:
            for ln in f:
                c = ln.split(None, 4)
                if c and c[0] == "D":
                    a, b = int(c[1], 0), int(c[2], 0)
                    out[c[3]] = [a, sum(m.leido[i] for i in range(a, b)), b - a]
    with open(os.path.join(RAIZ, "work", "lecturas.json"), "w", encoding="utf-8") as f:
        json.dump({"ejecutadas": hechas, "instrucciones": len(ins), "bytes_partida": solo, "zonas": out}, f, indent=0)
    for z, (a, n, t) in out.items():
        if n < t and not (n and z.startswith("pantalla_")):
            print("  %04X %-28s leidos %5d de %5d" % (a, z, n, t))


if __name__ == "__main__":
    main()
