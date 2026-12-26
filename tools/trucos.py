#!/usr/bin/env python3
"""Los secretos y los fallos del juego, provocados en el emulador. Lo usan tests/test_juego.py y tools/escenas.py."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as Q  # noqa: E402
import partida as J  # noqa: E402


def con_truco(m, teclas="HED"):
    """En la presentacion, empieza la partida con esas letras apretadas. Con H, E y D a la vez queda puesto el truco (0x88ED = 0)."""
    m.cuadros(10)
    m.pulsa(" ", *teclas)
    m.cuadros(20)
    m.pulsa(*teclas)
    assert m.hasta(Q.VUELTA) == Q.VUELTA
    m.suelta()


def elector(m):
    """El disparo abre el elector de pantallas (0x9DA0). Devuelve si se ha abierto."""
    m.pulsa(" ")
    p = m.hasta(0x9D99, tope=100)
    m.suelta()
    return p == 0x9D99 and m.hasta(0x9DA0) == 0x9DA0


def va_a(m, x, y, cada=None):
    """En el elector, busca la pantalla (x, y) con los cursores y entra con el disparo."""
    while m.pantalla_xy != (x, y):
        a, b = m.pantalla_xy
        dx, dy = (x - a) % 16, (y - b) % 16
        m.pulsa(("der" if dx < 8 else "izq") if dx else ("abajo" if dy < 8 else "arriba"))
        m.hasta(0x9DD7)
        m.suelta()
        m.hasta(0x9DA0)
        if cada:
            cada(m)
    m.pulsa(" ")
    p = m.hasta(Q.VUELTA, 0xA5B0)
    m.suelta()
    return p


def juega_hasta(m, meta, x, y, cada=None):
    """La partida de tools/solucion.json, desde la primera vuelta hasta cumplir esa meta (incluida)."""
    for a, b, c, _, t in J.solucion():
        for k in t:
            p = J.vuelta(m, *J.teclas(k))
            if cada:
                cada(m)
        if (a, b, c) == (meta, x, y):
            return p
    raise AssertionError("no esta en la solucion")


def cruz_heredada(m):
    """Acaba una partida con la cruz, el martillo y la estaca, y empieza otra: los tres apuntes siguen a 1 (0x9224 no los borra)."""
    m.empieza()
    juega_hasta(m, "objeto", 2, 3)
    antes = [m.mem[a] for a in range(0x8F2A, 0x8F2E)]
    m.pulsa("esc")
    assert m.hasta(Q.PRESENTACION) == Q.PRESENTACION
    m.suelta()
    m.cuadros(5)
    con_truco(m)
    return antes, [m.mem[a] for a in range(0x8F2A, 0x8F2E)], [m.mem[0x8D9F + 3 * k] for k in range(3)]


def alcance_del_rayo(m, x, vueltas=90):
    """En la pantalla (2,10), quieto en el suelo en esa X: la fuerza que se pierde en `vueltas` vueltas. El rayo tumbado se ve de X = 6 a 0x12."""
    con_truco(m)
    assert elector(m)
    va_a(m, 2, 10)
    m.mem[0x960B], m.mem[0x960C] = x, 0x50
    f = m.fuerza
    m.vueltas(vueltas)
    return f - m.fuerza, m.sitio
