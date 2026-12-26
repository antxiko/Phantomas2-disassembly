#!/usr/bin/env python3
"""Todo lo que suena, sacado de ejecutar el juego: lo que escribe en el PSG, con su ciclo, pasado a sonido.

El juego no tiene musica. Suena de dos maneras: once efectos del PSG (tabla 0xABA8), que avanzan con la interrupcion, y golpes de altavoz
(0xAA1D), que abren y cierran el canal A en el mezclador mientras el programa espera.

Uso: sonidos.py <carpeta>"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import maquina as Q  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import trucos as T  # noqa: E402

FINO = 160                                                             # trozos por cuadro: los golpes de altavoz cambian dentro de un cuadro


def graba(m, que):
    """Lo que escribe en el PSG mientras corre `que`: (trozos de escrituras, registros al empezar)."""
    psg = {r: m.psg[r] for r in range(14)}
    m.sonidos()
    t0 = m.reloj
    que()
    paso = Q.CICLOS_CUADRO // FINO
    o = [[] for _ in range((m.reloj - t0) // paso + 1)]
    for t, r, v in m.sonidos():
        if r < 14:
            o[((t - t0) & 0xFFFFFFFF) // paso].append((r, v))
    return o, psg


def llama(m, dir_, a=0, hl=0, iy=0x960B):
    """Llama a una rutina del juego y vuelve: con A, HL e IY puestos."""
    z = m.z
    vuelve = z.pc
    z.a, z.h, z.l, z.iy = a, hl >> 8, hl & 255, iy
    z.sp -= 2
    m.mem[z.sp], m.mem[z.sp + 1] = vuelve & 255, vuelve >> 8
    z.pc = dir_
    assert m.hasta(vuelve, tope=2000) == vuelve


def todos():
    m = Q.Maquina()
    m.enciende()
    titulo = m.guarda()
    r = {}
    # los efectos cuya ficha no cambia: se ponen con la misma rutina del juego (0xAB91) mientras la presentacion espera
    for n, a in (("empezar", 0), ("cerrojo", 2), ("dardo", 3), ("rayo", 4), ("muro", 5), ("objeto", 6), ("ventana", 10)):
        m.recupera(titulo)

        def f():
            llama(m, 0xAB91, a)
            m.cuadros(12)
        r[n] = graba(m, f)
    # los que dependen de la altura o de andar, jugados
    def juego():
        m.recupera(titulo)
        m.empieza()
        m.vueltas(3)
    juego()
    r["andar"] = graba(m, lambda: m.vueltas(16, "der"))
    juego()
    r["salto_largo"] = graba(m, lambda: (m.vuelta("arriba"), m.vueltas(19, "izq")))
    juego()
    r["salto_corto"] = graba(m, lambda: (m.vuelta("abajo"), m.vueltas(9, "izq")))
    juego()
    m.mem[0x9506], m.mem[0x9507], m.mem[0x960B], m.mem[0x960C] = 6, 13, 0x14, 0x50
    m.z.pc = 0x9D53
    m.hasta(Q.VUELTA)
    m.mem[0x9492] = 1
    m.vueltas(9, "der")
    vidas = m.vidas

    def cae():
        m.pulsa("der")
        m.hasta(Q.VUELTA)
        m.hasta(Q.VUELTA)
        m.hasta(Q.VUELTA)
        m.suelta()
        assert m.hasta(0xA1E5, tope=1000) == 0xA1E5
    r["lo_que_cae"] = graba(m, cae)

    def pierde():
        m.hasta(Q.VUELTA)
    r["pierde_una_vida"] = graba(m, pierde)
    assert m.vidas == vidas - 1
    # tocar un enemigo: el muneco azul de la primera pantalla, esperandolo
    juego()
    m.mem[0x960B], m.mem[0x960C] = 0x30, 0x58
    f0 = m.fuerza
    for _ in range(300):
        if m.fuerza < f0:
            break
        m.vuelta()
    r["pierde_fuerza"] = graba(m, lambda: m.vueltas(8))
    assert m.fuerza < f0 - 4
    # la moto, el combate y el final
    m.recupera(titulo)
    m.empieza()
    m.mem[0x8D9E], m.mem[0x8D9F], m.mem[0x8DA0], m.mem[0x8DA1] = 1, 0x14, 0x40, 0xD7
    m.mem[0x9506], m.mem[0x9507] = 12, 10
    m.z.pc = 0x9D53
    assert m.hasta(0x9107) == 0x9107

    def moto():
        assert J.moto(m) == 0x91B1
    r["moto"] = graba(m, moto)
    m.recupera(titulo)
    T.con_truco(m)
    T.elector(m)
    m.pulsa("stop")
    assert m.hasta(0xA600) == 0xA600
    m.pulsa(" ")
    r["rayo_del_combate"] = graba(m, lambda: m.hasta(0xA600))
    m.pulsa()
    m.mem[0x950B], m.mem[0x950C] = m.mem[0x960B], m.mem[0x960C]

    def toca():
        for _ in range(6):
            m.hasta(0xA600)
            m.mem[0x950B], m.mem[0x950C] = m.mem[0x960B], m.mem[0x960C]
    r["toca_al_conde"] = graba(m, toca)
    m.hasta(0xA600)
    m.z.pc = 0xA945
    assert m.hasta(0xA983) == 0xA983
    r["final"] = graba(m, lambda: m.hasta(Q.PRESENTACION, tope=4000))
    return r


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    for n, (c, psg) in todos().items():
        assert not ps.sonido_mudo(c) or psg[8] or psg[9], n
        c = c + [[] for _ in range(int(Q.HZ * FINO / 4) - len(c))]
        ps.a_mp3(ps.sintetiza(c, Q.HZ * FINO, psg), os.path.join(d, n + ".mp3"), 0, Q.HZ * FINO)
        print("  %-18s %6.2f s  %6d escrituras" % (n, len(c) / Q.HZ / FINO, sum(len(x) for x in c)), flush=True)


if __name__ == "__main__":
    main()
