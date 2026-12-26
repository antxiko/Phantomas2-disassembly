#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas desde los datos de la cinta con tools/pantalla.py (tools/coteja.py las compara con el emulador).

    carga, presentacion, final, partida     pantallas enteras, a doble tamano
    salas/pantalla_XX_YY                    las 95 pantallas con lo que llevan, a doble tamano
    mapa, mapa_en                           el mapa entero a tamano real, con rotulos en espanol y en ingles; _peq, a la tercera parte
    recorrido                               el mismo mapa con el camino de la solucion; _peq tambien
    objetos, enemigos, phantomas            cada dibujo, por separado, a seis veces su tamano

Uso: imagenes.py <carpeta>"""
import os
import sys

from PIL import Image, ImageDraw, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla as P  # noqa: E402
from formatos import b, w  # noqa: E402
from vdp import PALETA  # noqa: E402

SALAS = {(s["x"], s["y"]): s for s in F.salas()}
FUENTE = r"C:\Windows\Fonts\consolab.ttf"

OBJETOS = {   # clase -> (fichero, espanol, ingles)
    0x01: ("llave_cuadrada", "llave cuadrada", "square key"), 0x02: ("llave_triangular", "llave triangular", "triangular key"),
    0x03: ("llave_redonda", "llave redonda", "round key"), 0x04: ("ladrillo", "ladrillo suelto", "loose brick"),
    0x05: ("cerradura_cuadrada", "cerradura cuadrada", "square lock"), 0x06: ("cerradura_triangular", "cerradura triangular", "triangular lock"),
    0x07: ("cerradura_redonda", "cerradura redonda", "round lock"), 0x08: ("hueco_del_ladrillo", "hueco del ladrillo", "brick hole"),
    0x09: ("llave_de_cruz", "llave de cruz", "cross key"), 0x0A: ("cerradura_de_cruz", "cerradura de cruz", "cross lock"),
    0x0B: ("ataud", "ATAUD DE DRACULA", "DRACULA'S COFFIN"), 0x0C: ("martillo", "MARTILLO", "HAMMER"), 0x0D: ("estaca", "ESTACA", "STAKE"),
    0x0F: ("pieza", "pieza partida", "broken piece"), 0x10: ("hueco_de_la_pieza", "hueco de la pieza", "piece slot"),
    0x11: ("destello", "destello", "sparkle"), 0x12: ("sitio_del_destello", "sitio del destello", "sparkle slot"),
    0x13: ("cruz", "CRUZ", "CROSS"), 0x14: ("rueda", "rueda de la moto", "motorbike wheel")}


def rgb(p, alto=192, sprites=True):
    return Image.frombytes("RGB", (256, alto), p.rgb(sprites, alto))


def doble(im, z=2):
    return im.resize((im.size[0] * z, im.size[1] * z), Image.NEAREST)


def sala(x, y):
    return rgb(P.sala_completa(SALAS[x, y], fantomas=(4, 0x58, 0) if (x, y) == (0, 8) else None), 128)


# -------------------------------------------------------------------- las conexiones
def solidos(x, y, abre=()):
    """El mapa de choques de la pantalla, con los muros de `abre` ya abiertos (0x90BF)."""
    p = P.sala_completa(SALAS[x, y], sprites=False)
    for k in abre:
        c, f, an, al = F.M[0x90BF + 4 * k:0x90C3 + 4 * k]
        for j in range(al):
            for i in range(an):
                p.solido[(f + j) * 32 + c + i] = 0
    return p.solido


CERRADURAS = list(F.M[0x908F:0x9096])


def muros(x, y):
    return [CERRADURAS.index(r[4]) for r in SALAS[x, y]["objetos"] if r[4] in CERRADURAS]


def pasos(abiertos=True):
    """Por donde se pasa de cada pantalla a la de al lado (0x9D16) y a la de abajo (0x9D45): los huecos de dos casillas libres en las dos.
    Devuelve [(x, y, "der" o "aba", desde, hasta)] en casillas."""
    s = {k: solidos(*k, abre=muros(*k) if abiertos else ()) for k in SALAS}
    o = []

    def tramos(libres):
        i = 0
        while i < len(libres):
            j = i
            while j < len(libres) and libres[j]:
                j += 1
            if j - i >= 2:
                yield i, j
            i = max(j, i + 1)
    for (x, y), a in s.items():
        if (x + 1, y) in s:
            c = s[x + 1, y]
            for i, j in tramos([not (a[f * 32 + 30] or a[f * 32 + 31] or c[f * 32] or c[f * 32 + 1]) for f in range(16)]):
                o.append((x, y, "der", i, j))
        if (x, y + 1) in s:
            c = s[x, y + 1]
            for i, j in tramos([not (a[14 * 32 + q] or a[15 * 32 + q] or c[q] or c[32 + q]) for q in range(32)]):
                o.append((x, y, "aba", i, j))
    return o


# -------------------------------------------------------------------- el mapa
PASO_X, PASO_Y, MARGEN = 256 + 10, 128 + 24, 30


def rotulo(s, en):
    o = []
    for r in s["objetos"]:
        if r[4] in OBJETOS:
            t = OBJETOS[r[4]][2 if en else 1]
            if t not in o:
                o.append(t)
    if s["cerradura"]:
        o.append("WINDOW" if en else "VENTANA")
    if (s["x"], s["y"]) == (0, 8):
        o.append("START" if en else "SALIDA")
    if (s["x"], s["y"]) == (12, 10):
        o.append("motorbike" if en else "moto")
    if s["y"] == 9 and s["x"] < 2:
        o.append("moat: game over" if en else "foso: fin de partida")
    return ", ".join(o)


def lienzo():
    xs, ys = [k[0] for k in SALAS], [k[1] for k in SALAS]
    return Image.new("RGB", (MARGEN + (max(xs) + 1) * PASO_X, MARGEN + (max(ys) + 1) * PASO_Y), (24, 24, 40))


def esquina(x, y):
    return MARGEN + x * PASO_X, MARGEN + y * PASO_Y + 14


def mapa(en=False, textos=True):
    im = lienzo()
    d = ImageDraw.Draw(im)
    f, g = ImageFont.truetype(FUENTE, 12), ImageFont.truetype(FUENTE, 20)
    if textos:
        for x in range(13):
            d.text((MARGEN + x * PASO_X + 128, 4), str(x), font=g, fill=(255, 255, 255), anchor="ma")
        for y in range(16):
            d.text((14, MARGEN + y * PASO_Y + 78), str(y), font=g, fill=(255, 255, 255), anchor="mm")
    for (x, y), s in SALAS.items():
        a, c = esquina(x, y)
        im.paste(sala(x, y), (a, c))
        if textos:
            d.text((a, c - 14), rotulo(s, en), font=f, fill=(255, 230, 90))
    cerrado = set(pasos(False))
    for x, y, h, i, j in pasos():
        a, c = esquina(x, y)
        # verde, paso abierto desde el principio; naranja, el que abre una cerradura
        col = (60, 230, 90) if any(q[:3] == (x, y, h) and q[3] <= i and q[4] >= j for q in cerrado) else (255, 140, 0)
        if h == "der":
            d.rectangle((a + 258, c + i * 8, a + 263, c + j * 8 - 1), fill=col)
        else:
            d.rectangle((a + i * 8, c + 130, a + j * 8 - 1, c + 135), fill=col)
    return im


def recorrido():
    """El camino de tools/solucion.json sobre el mapa, con las reglas de tools/reglas.c."""
    import partida
    from reglas import Reglas
    im = Image.blend(mapa(textos=False), lienzo(), 0.35)
    d = ImageDraw.Draw(im)
    f = ImageFont.truetype(FUENTE, 22)
    r = Reglas(1000, 100)
    ant = None
    marcas = []
    n = 0
    total = len(partida.solucion())
    for q, (meta, x, y, _, t) in enumerate(partida.solucion()):
        for k in t:
            r.paso(k)
            a, c = esquina(*r.xy)
            p = (a + r.px * 4 + 8, c + 0xB0 - r.py + 8)
            if ant and abs(ant[0] - p[0]) < 60 and abs(ant[1] - p[1]) < 60:
                d.line((ant, p), fill=(255, 80, 200), width=3)
            ant = p
        if meta in ("objeto", "ventana", "moto", "combate") and not (meta == "objeto" and F.salas()[r.sala] and SALAS[x, y]["objetos"] and _clase(x, y, _) == 0):
            n += 1
            marcas.append((n, ant, meta, x, y, _))
    for n, p, *_ in marcas:
        d.ellipse((p[0] - 15, p[1] - 15, p[0] + 15, p[1] + 15), fill=(255, 255, 255), outline=(0, 0, 0), width=2)
        d.text(p, str(n), font=f, fill=(0, 0, 0), anchor="mm")
    assert total
    return im, marcas


def _clase(x, y, k):
    return SALAS[x, y]["objetos"][k][4] if k < len(SALAS[x, y]["objetos"]) else None


# -------------------------------------------------------------------- los dibujos sueltos
def dibujo(p, tinta):
    an, al = b(p), b(p + 1)
    im = Image.new("RGB", (an * 8, al * 8))
    col = b(0x8953 + tinta) >> 4
    for i in range(an * al * 8):
        for t in range(8):
            if b(p + 2 + i) & (0x80 >> t):
                im.putpixel((i // 8 % an * 8 + t, i // 8 // an * 8 + i % 8), PALETA[col])
    return im


def sprite(p, forma, color):
    an, al = P.Pantalla.FORMAS[forma]
    im = Image.new("RGB", (an * 8, al * 8))
    for i in range(an * al * 8):
        for t in range(8):
            if b(p + i) & (0x80 >> t):
                im.putpixel((i // 8 % an * 8 + t, i // 8 // an * 8 + i % 8), PALETA[color])
    return im


def tira(ims, hueco=2):
    im = Image.new("RGB", (sum(i.size[0] + hueco for i in ims) + hueco, max(i.size[1] for i in ims) + 2 * hueco), (60, 60, 80))
    x = hueco
    for i in ims:
        im.paste(i, (x, hueco))
        x += i.size[0] + hueco
    return im


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes"
    for c in ("", "salas", "objetos", "enemigos"):
        os.makedirs(os.path.join(d, c), exist_ok=True)

    def g(im, n):
        im.save(os.path.join(d, n + ".png"), optimize=True)
    g(doble(rgb(P.carga(), sprites=False)), "carga")
    p = P.Pantalla()
    p.presentacion()
    g(doble(rgb(p, sprites=False)), "presentacion")
    p = P.Pantalla()
    p.marcador(vidas=7, bolsillos=(0x2C, 0x10, 0x2E))
    p.sat.clear()
    p.final()
    g(doble(rgb(p)), "final")
    p = P.sala_completa(SALAS[0, 8], fantomas=(4, 0x58, 0))
    p.marcador()
    g(doble(rgb(p)), "partida")
    for x, y in SALAS:
        g(doble(sala(x, y)), "salas/pantalla_%02d_%02d" % (x, y))
    for en in (False, True):
        m = mapa(en)
        n = "mapa_en" if en else "mapa"
        g(m, n)
        g(m.resize((m.size[0] // 3, m.size[1] // 3), Image.BOX), n + "_peq")
    m, marcas = recorrido()
    g(m, "recorrido")
    g(m.resize((m.size[0] // 3, m.size[1] // 3), Image.BOX), "recorrido_peq")
    with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "work", "recorrido.txt"), "w", encoding="utf-8") as f:
        for n, _, meta, x, y, k in marcas:
            f.write("%d (%d,%d) %s\n" % (n, x, y, OBJETOS[_clase(x, y, k)][1] if meta == "objeto" else meta))
    # objetos: uno por clase, y las comidas y el veneno por dibujo
    hechos = {}
    for s in F.salas():
        for r in s["objetos"]:
            if r[4] in OBJETOS:
                hechos[OBJETOS[r[4]][0]] = dibujo(w(0x8A94 + r[3]), 6)
            else:
                hechos[{0: "comida", 0x0E: "veneno"}[r[4]] + "_%02x" % r[3]] = dibujo(w(0x8A94 + r[3]), 6)
    hechos["ventana_cerrada"], hechos["ventana_abierta"] = dibujo(0xB77C, 7), dibujo(0xB7DE, 7)
    for i, n in enumerate(("cerrojo_pared_izquierda", "cerrojo_techo", "cerrojo_pared_derecha")):
        hechos[n] = tira([dibujo(w(0x8D83 + 2 * (2 * i + 3)), 6), dibujo(w(0x8D83 + 2 * (2 * i + 2)), 6)])
    hechos["moto"] = tira([dibujo(0xD5A6 + 82 * i, 6) for i in range(1, 5)])
    hechos["dibujo_sin_uso"] = dibujo(0xC3A6, 7)
    for n, i in hechos.items():
        g(doble(i, 6), "objetos/" + n)
    from escenas import nombres
    paso = {r[1]: r[8] for s in F.salas() for r in s["enemigos"]}
    for t, n in nombres().items():
        a = 0x8ADC + 4 * t
        g(doble(tira([sprite(w(a) + i * paso[t], b(a + 2), b(a + 3)) for i in range(8 if b(0x8B3C + t) else 4)]), 4), "enemigos/%02x_%s" % (t, n))
    g(doble(tira([sprite(0x6626 + 32 * i, 2, 15) for i in range(10)]), 4), "phantomas")
    g(doble(tira([sprite(0xB73A, 2, 10), sprite(0xD5CE, 2, 6)] + [sprite(0xCED0 + 0x22 * i, 2, 15) for i in range(4)]), 4), "conde")
    print("  %d imagenes" % sum(len(f) for _, _, f in os.walk(d)))


if __name__ == "__main__":
    main()
