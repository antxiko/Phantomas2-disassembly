#!/usr/bin/env python3
"""Jugar en el emulador un camino de teclas y compararlo, vuelta a vuelta, con las reglas de tools/reglas.c."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as Q  # noqa: E402

NOMBRES = ((1, "arriba"), (2, "abajo"), (4, "izq"), (8, "der"))


def teclas(b):
    return [n for v, n in NOMBRES if b & v]


def moto(m):
    """Con la rueda en el bolsillo, en la pantalla (12,10): derecha e izquierda alternando hasta que Phantomas sale volando (0x91B1)."""
    while True:
        p = m.hasta(0x9107, 0x91B1, Q.PRESENTACION)
        if p != 0x9107:
            return p
        m.pulsa("izq" if m.mem[0x91B0] else "der")


def vuelta(m, *que):
    """Una vuelta del juego; si empieza la moto, la lleva hasta el final."""
    m.pulsa(*que)
    p = m.hasta(Q.VUELTA, Q.PRESENTACION, 0x90E3, 0xA600)
    if p == 0x90E3:
        moto(m)
        m.pulsa(*que)
        p = m.hasta(Q.VUELTA, Q.PRESENTACION)
    return p


def compara(m, r, camino, verboso=True):
    """Juega `camino` en los dos sitios. Devuelve (vueltas iguales, None) o (vuelta, diferencia)."""
    for i, t in enumerate(camino):
        p = vuelta(m, *teclas(t))
        q = r.paso(t)
        a = (m.pantalla_xy, m.sitio, m.fuerza, m.vidas, m.mem[0xA5A2], m.mem[0x8F2D], tuple(m.mem[0x8D9F + 3 * k] for k in range(3)))
        b = (r.xy, (r.px, r.py), r.fuerza, r.vidas, r.salto, r.ventanas, r.bolsillos)
        if p != Q.VUELTA or q != 0 or a != b:
            return i, (hex(p or 0), a, q, b)
    return len(camino), None


def mandos_del_combate(m):
    """Que pulsar en la vuelta que empieza en 0xA600: mirar hacia el conde, ponerse a su altura y disparar cuando esta a tiro (0xA7EB:
    delante, y con su parte de arriba entre 7 pixeles por debajo y 8 por encima de la cabeza de Phantomas)."""
    M = m.mem
    px, py, cx, cy, izq = M[0x960B], M[0x960C], M[0x950B], M[0x950C], M[0x948D]
    k = []
    if izq != (cx < px):
        k.append("izq" if cx < px else "der")
    if py - 8 < cy <= py + 8:
        k.append(" ")
    elif cy > py:
        k.append("arriba")
    else:
        k.append("abajo")
    return k


def combate(m, cada=None):
    """Desde la primera vuelta del combate (0xA600) hasta el final (0xA945) o la presentacion. Devuelve la direccion donde acaba.

    En cada vuelta prueba, desde una copia de la maquina, lo que haria mandos_del_combate y las otras direcciones, tres vueltas cada una, y
    se queda con la que acierta mas y pierde menos fuerza."""
    otras = [("izq",), ("der",), ("arriba",), ("abajo",), ("izq", " "), ("der", " "), ("arriba", " "), ("abajo", " "), (" ",)]
    while True:
        e = m.guarda()
        mejor = None
        for q in [tuple(mandos_del_combate(m))] + otras:
            for _ in range(3):
                m.pulsa(*q)
                p = m.hasta(0xA600, 0xA945, Q.PRESENTACION)
                if p != 0xA600:
                    break
            nota = 1000 if p == 0xA945 else -1000 if p != 0xA600 else 4 * m.mem[0xA93B] + m.fuerza
            if mejor is None or nota > mejor[0]:
                mejor = (nota, q)
            m.recupera(e)
        m.pulsa(*mejor[1])
        if cada:
            cada(m)
        p = m.hasta(0xA600, 0xA945, Q.PRESENTACION)
        if p != 0xA600:
            m.suelta()
            return p


def solucion():
    """[(meta, x, y, k, teclas)] de tools/solucion.json."""
    import json
    with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "solucion.json"), encoding="utf-8") as f:
        return [(a, b, c, d, bytes.fromhex(t)) for a, b, c, d, t in json.load(f)]
