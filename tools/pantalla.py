#!/usr/bin/env python3
"""La pantalla del MSX (SCREEN 2, 256 x 192) y las rutinas de dibujo de Phantomas 2, transcritas de su listado.

Sirve para dibujar cualquier sala desde los datos de la cinta, sin ejecutar el juego. El cotejo con lo que pinta el juego de verdad en el
emulador esta en tests/test_juego.py.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from formatos import b, w  # noqa: E402
from vdp import PALETA  # noqa: E402


class Pantalla:
    def __init__(self):
        self.pat = bytearray(0x1800)
        self.col = bytearray([0xF1] * 0x1800)
        self.sat = []                       # (x, y, color, 32 bytes de patron)
        self.solido = bytearray(0x300)      # 0x7E00: el mapa de choques, una casilla de 8 x 8 por byte

    # ---------------- 0x895C
    def dibuja(self, dir_, de, atrib, xor=False, marca=True):
        """Un dibujo: ancho y alto en casillas y 8 bytes por casilla. de = (altura << 8) | x en pasos de 4 pixeles."""
        ancho, alto = b(dir_), b(dir_ + 1)
        d, e = de >> 8 & 0xFF, de & 0xFF
        if marca:
            self.marca(d, e, ancho, alto, atrib)
        color = b(0x8953 + (atrib & 7))
        p = dir_ + 2
        for _ in range(alto):
            y0 = (0xB0 - d) & 0xFF
            for cx in range(ancho):
                for k in range(8):
                    y = y0 + k
                    a = (y >> 3) * 256 + (y & 7) + e * 4 + cx * 8      # la tabla de 0x81B0 mas e * 4
                    v = b(p)
                    p += 1
                    if 0 <= a < 0x1800:
                        self.pat[a] = self.pat[a] ^ v if xor else v
                        self.col[a] = color
            d = (d - 8) & 0xFF
        return p

    # ---------------- 0x9440
    def marca(self, d, e, ancho, alto, atrib):
        a = ((atrib & 0xC0) ^ 0x40)
        o = self.celda(d, e)
        for f in range(alto):
            for c in range(ancho):
                i = o + f * 32 + c
                if 0 <= i < 0x300:
                    self.solido[i] = a

    @staticmethod
    def celda(d, e):                        # 0x9466
        return ((0xB0 - d) & 0xF8) * 4 + (e >> 1)

    # ---------------- 0x8649: texto con el juego de letras de 0xD06C (o el de `base`)
    def texto(self, de, dir_, base=None):
        base = base or w(0x8640)
        fila, col = de >> 8, de & 0xFF
        while b(dir_) & 0x7F:
            c = b(dir_) & 0x7F
            for k in range(8):
                self.pat[fila * 256 + col * 8 + k] = b(base + c * 8 + k)
            col += 1
            if b(dir_) & 0x80:
                break
            dir_ += 1
        return dir_

    # ---------------- 0x9387
    def tiras(self, lista):
        for r in lista:
            e, d, grupo, sentido, veces, atrib = r[1:]
            suma = sum(b(0x94F5 + i) for i in range(grupo + 1))
            cuantos = b(0x94F5 + grupo + 1)
            k = 0
            for _ in range(veces):
                k = k + 1 if k < cuantos else 1
                p = w(0x94A3 + 2 * suma + 2 * (k - 1))
                self.dibuja(p, d << 8 | e, atrib)
                an, al = b(p), b(p + 1)
                if sentido == 0:
                    e = (e + 2 * an) & 0xFF
                elif sentido == 1:
                    d = (d - 8 * al) & 0xFF
                elif sentido == 2:
                    e = (e - 2) & 0xFF
                    d = (d + 8 * al) & 0xFF
                else:
                    e = (e + 2) & 0xFF
                    d = (d + 8 * al) & 0xFF

    def fondo(self, sala):                  # 0x9316: tiras y dibujos sueltos
        self.tiras(sala["tiras"])
        for r in sala["dibujos"]:
            e, d, i, atrib = r[1:]
            self.dibuja(w(0x8A02 + 2 * i), d << 8 | e, atrib)

    # ---------------- lo que se pinta una vez al entrar (0xA59E = 1)
    def cerrojos(self, sala, encendidos=True):
        if not sala["cerradura"]:
            return
        _, quedan, e, d = sala["cerradura"]
        self.dibuja(w(0x8D83 + 2 * (0 if quedan else 1)), d << 8 | e, 0x07, xor=True)
        for r in sala["cerrojos"]:
            x, y, tipo = r[2], r[3], r[4]
            estado = 1 if encendidos else 0
            self.dibuja(w(0x8D83 + 2 * ((tipo + 1) * 2 + estado)), y << 8 | x, 0x46)

    def objeto(self, r, atrib=None):
        x, y, dib, clase, _, at = r[1:]
        p = w(0x8A94 + dib)
        self.dibuja(p, y << 8 | x, at if atrib is None else atrib, xor=clase != 0x0B)

    def objetos(self, sala):
        for r in sala["objetos"]:
            self.objeto(r)

    def rayos(self, sala):                  # 0xA3C3 (tumbados) y 0xA3E3 (de pie)
        for r in sala["rayos"]:
            tipo, reloj, x, y, hasta = r[1:]
            if not 0 < reloj < 0x20:        # apagado
                continue
            if tipo:
                while y != hasta:
                    self.dibuja(0xCC32, y << 8 | x, 0x47, xor=True)
                    y -= 8
            else:
                while x != hasta:
                    self.dibuja(0xB95A, y << 8 | x, 0x47, xor=True)
                    x += 2

    def fuegos(self, sala, fase=None):      # 0xA4A2
        for r in sala["fuegos"]:
            reloj, tipo, f, x, y = r[1:]
            if not 0 < reloj < 0x30:        # apagado
                continue
            f = f if fase is None else fase
            p = (0xCC8A + 0x0A * (f + 1)) if tipo == 0 else (0xCC9A + 0x22 * (f + 1))
            self.dibuja(p, y << 8 | x, 0x42, xor=True)

    def caen(self, sala):                   # 0xA121
        for r in sala["caen"]:
            _, x, y, dib, _, _, at = r[1:]
            self.dibuja(w(0x8AC8 + dib), y << 8 | x, at, xor=True)

    # ---------------- sprites: 0x969B y sus ocho formas
    FORMAS = {f: (b(0x9F7A + 2 * f), b(0x9F7B + 2 * f)) for f in range(8)}    # ancho y alto en casillas

    def sprite(self, dir_, forma, x, y, color):
        """x en pasos de 4 pixeles, y como altura (0xB0 - y)."""
        an, al = self.FORMAS[forma]
        celdas = [[[b(dir_ + (f * an + c) * 8 + k) for k in range(8)] for c in range(an)] for f in range(al)]
        self.sat.append((int(x * 4) & 0xFF, (0xB0 - y) & 0xFF, color, celdas))

    def enemigos(self, sala, fase=0):
        for r in sala["enemigos"]:
            tipo, vel, eje, x, y, _, _, paso = r[1:]
            self.enemigo(tipo, x, y, fase, paso)

    def enemigo(self, tipo, x, y, fase, paso):
        p = 0x8ADC + 4 * tipo
        self.sprite(w(p) + fase * (paso or 256), b(p + 2), x, y, b(p + 3))

    def ascensores(self, sala):
        for r in sala["ascensores"]:
            self.sprite(0xCC3E, 2, r[3], r[4], 0x0B)

    def fantomas(self, x, y, fase=0):
        self.sprite(0x6626 + 32 * fase, 2, x, y, 0x0F)

    # ---------------- el marcador: 0x8864
    def marcador(self, vidas=0, fuerza=0x58, bolsillos=()):
        for i in range(40):
            x, y, n = F.M[0xD476 + 3 * i:0xD479 + 3 * i]
            self.dibuja(w(0x88FD + 2 * n), ((y - 0x50) & 0xFF) << 8 | x >> 2, 0x06, marca=False)
        self.texto(0x1303, 0x88EE, 0x6526)
        self.texto(0x1403, 0x88F1, 0x6526)
        for i in range(12):
            self.dibuja(0xD454, 0x1012 + 2 * i, 0x02, marca=False)
        self.texto(0x1503, 0x88F4)
        self.texto(0x130B, 0x88F7)
        for k in range(8):
            self.pat[21 * 256 + 4 * 8 + k] = b(0xD06C + (0x30 + vidas % 10) * 8 + k)
        for i, d in enumerate(bolsillos):
            if d is not None:
                self.dibuja(w(0x8A94 + d), w(0x8FE5 + 2 * i), 0x07, xor=True, marca=False)
        self.sprite(0xD5F0, 0, (0x48 + fuerza) / 4, 0x10, 0x0F)

    def presentacion(self):                 # 0x86BF
        self.dibuja(0xD762, 0xB010, 0x06, marca=False)
        a = 0x86CA
        while b(a) == 0x11:                 # ld de,fila y columna; ld hl,texto; call 0x8649
            self.texto(w(a + 1), w(a + 4))
            a += 9
            if b(a + 6) != 0xCD:
                break

    def final(self):                        # 0xA945
        self.dibuja(0xABE7, 0x801A, 0x07, marca=False)
        for a in range(0xA956, 0xA983, 9):
            self.texto(w(a + 1), w(a + 4))

    # ---------------- a imagen
    def indices(self, sprites=True, tope=True):
        """256 x 192 indices de color. Con `tope`, cuatro sprites de 16 x 16 por linea, como el VDP; sin el, todos."""
        out = bytearray(256 * 192)
        for y in range(192):
            for cx in range(32):
                a = (y >> 3) * 256 + cx * 8 + (y & 7)
                v, c = self.pat[a], self.col[a]
                for k in range(8):
                    out[y * 256 + cx * 8 + k] = (c >> 4 if v & (0x80 >> k) else c & 15) or 1
        if not sprites:
            return bytes(out)
        # cada dibujo, troceado en sprites de 16 x 16
        trozos = []
        for x, y, color, celdas in self.sat:
            for f in range(0, len(celdas), 2):
                for c in range(0, len(celdas[0]), 2):
                    trozos.append((int(x + c * 8) & 0xFF, (y + f * 8) & 0xFF, color, [fila[c:c + 2] for fila in celdas[f:f + 2]]))
        for y in range(192):
            n, puesto = 0, set()
            for x, y0, color, t in trozos:
                k = (y - y0 - 1) & 0xFF
                if k >= 16:
                    continue
                n += 1
                if tope and n > 4:
                    break
                for c in range(2):
                    v = t[k >> 3][c][k & 7] if (k >> 3) < len(t) and c < len(t[k >> 3]) else 0
                    for bit in range(8):
                        q = x + c * 8 + bit
                        if v & (0x80 >> bit) and q < 256 and q not in puesto:
                            puesto.add(q)
                            out[y * 256 + q] = color
        return bytes(out)

    def rgb(self, sprites=True, alto=192, tope=False):
        return b"".join(bytes(PALETA[c]) for c in self.indices(sprites, tope)[:256 * alto])


def sala_completa(s, sprites=True, fantomas=None):
    """La sala recien montada, como la deja el juego: fondo, cerrojos, objetos, rayos, llamas, lo que cae y los sprites."""
    p = Pantalla()
    p.fondo(s)
    p.cerrojos(s)
    p.objetos(s)
    p.rayos(s)
    p.fuegos(s)
    p.caen(s)
    if fantomas:
        p.fantomas(*fantomas)
    if sprites:
        p.enemigos(s)
        p.ascensores(s)
    return p


def carga():
    """La pantalla de carga: los puntos de 0x8800 con el orden del Spectrum y un byte de color por casilla en 0xA000 (fichero pantal)."""
    d = F.lee("pantal")
    p = Pantalla()
    t = d[0x859B - F.CARGA:0x859B - F.CARGA + 8]
    for i in range(768):
        a = d[0xA000 - F.CARGA + i]
        for k in range(8):
            p.pat[i * 8 + k] = d[0x8800 - F.CARGA + (i >> 8) * 2048 + k * 256 + (i & 255)]
            p.col[i * 8 + k] = t[a & 7] << 4 | t[a >> 3 & 7]
    return p
