#!/usr/bin/env python3
"""La cinta ejecutada: un MSX1 a 50 Hz (tools/maquina.c, compilado con gcc y manejado con ctypes) con la BIOS y el BASIC de un ordenador
europeo de verdad, que no se distribuyen (variable MSX_BIOS). La grabadora no se imita: cuando la BIOS pide un bloque o un byte (TAPION,
TAPIN), se le dan los de la cinta.

    m = Maquina(); m.enciende()       arranca, escribe RUN"CAS:" y carga la cinta hasta la presentacion (0x8758, espera el disparo)
    m.empieza()                       pulsa espacio y llega a la primera vuelta del juego (0x9C15) en la pantalla (0,8)
    m.vueltas(n, "der", ...)          n vueltas del bucle del juego con esas teclas apretadas

El TMS9918 no apunta choques ni quintos sprites en su registro de estado: el juego solo lee ese registro para quitar la interrupcion
(RDVDP en 0x8622, 0x8628 y 0x8749) y no mira lo que devuelve.
"""
import ctypes as ct
import hashlib
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from modulos import BASIC, FICHEROS  # noqa: E402

FUENTE = os.path.join(AQUI, "maquina.c")
with open(FUENTE, "rb") as _f:
    DLL = os.path.join(RAIZ, "work", "maquina_%s.dll" % hashlib.md5(_f.read()).hexdigest()[:8])
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
CICLOS_CUADRO = 228 * 313
RELOJ = 3579545
HZ = RELOJ / CICLOS_CUADRO
JIFFY = 0xFC9E
VUELTA = 0x9C15                                                        # el principio de la vuelta del juego
PRESENTACION = 0x8758                                                  # espera el disparo

# el teclado de un MSX internacional: fila y bit de cada tecla
_FILAS = ["01234567", "89-=\\[];", "'`,./\0AB", "CDEFGHIJ", "KLMNOPQR", "STUVWXYZ"]
TECLA = {c: (f, b, False) for f, r in enumerate(_FILAS) for b, c in enumerate(r) if c != "\0"}
TECLA.update({'"': (2, 0, True), ":": (1, 7, True), "(": (1, 1, True), ")": (0, 0, True), " ": (8, 0, False), "\r": (7, 7, False), "return": (7, 7, False),
              "izq": (8, 4, False), "arriba": (8, 5, False), "abajo": (8, 6, False), "der": (8, 7, False), "graph": (6, 2, False), "code": (6, 4, False), "esc": (7, 2, False), "stop": (7, 4, False)})


def lee_bios():
    r = os.environ.get("MSX_BIOS")
    if r and os.path.exists(r):
        with open(r, "rb") as f:
            return f.read()
    raise SystemExit("hace falta la ROM de un MSX1 europeo: pon su ruta en la variable MSX_BIOS (el Makefile lo hace)")


def bloques():
    """Los ocho bloques de la cinta, en orden: cabecera y datos de cada fichero."""
    o = []
    for marca, nombre, bloque in [(0xEA,) + BASIC] + [(0xD0, x[0], x[1]) for x in FICHEROS]:
        o.append(bytes([marca] * 10) + nombre.encode())
        with open(os.path.join(RAIZ, "work", "cinta", bloque), "rb") as f:
            o.append(f.read())
    return o


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]
    hl = property(lambda s: s.h << 8 | s.l)
    de = property(lambda s: s.d << 8 | s.e)
    bc = property(lambda s: s.b << 8 | s.c)


def compila():
    if not os.path.exists(DLL):
        subprocess.check_call([GCC, "-O3", "-shared", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
    return DLL


class Maquina:
    def __init__(self):
        d = self.d = ct.CDLL(compila())                                # una maquina por proceso
        v = lambda n, t: t.in_dll(d, n)                                # noqa: E731
        self.mem, self.vram, self.vr = v("ram", ct.c_uint8 * 65536), v("vram", ct.c_uint8 * 16384), v("vr", ct.c_uint8 * 8)
        self.teclas, self.z, self.psg, self.a8 = v("teclas", ct.c_uint8 * 16), v("z", Z), v("psg", ct.c_uint8 * 16), v("a8", ct.c_uint8)
        self.palanca = v("palanca", ct.c_uint8)
        self.visto, self.leido = v("visto", ct.c_uint8 * 65536), v("leido_de", ct.c_uint8 * 65536)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self._cuadro, self._reloj = v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        self._para, self._parado = v("para", ct.c_uint8 * 65536), v("parado", ct.c_int)
        b = lee_bios()
        ct.memmove(v("bios", ct.c_uint8 * 0x8000), b[:0x8000], 0x8000)
        self.CHGET, self.TAPION, self.TAPIN, self.TAPIOF = (b[a + 1] | b[a + 2] << 8 for a in (0x9F, 0xE1, 0xE4, 0xE7))
        self.pintor = None                                             # si se pone (tools/pista.py), sigue lo que pinta el juego
        self.cada_cuadro = None                                        # si se pone, se llama al acabar cada cuadro
        d.prepara()

    cuadro = property(lambda s: s._cuadro.value)
    reloj = property(lambda s: s._reloj.value)

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    # ------------------------------------------------------------ correr
    def cuadros(self, n):
        fin = self.cuadro + n
        while self.cuadro < fin:
            self._tramo((), fin)

    def hasta(self, *dirs, tope=20000):
        """Corre hasta que toque ejecutar una de esas direcciones (si ya esta en ella, hasta la proxima vez) y devuelve cual, o None."""
        fin = self.cuadro + tope
        while self.cuadro < fin:
            p = self._tramo(dirs, fin)
            if p is not None:
                return p
        return None

    def _tramo(self, dirs, fin):
        ganchos = self.pintor.ganchos if self.pintor else ()
        for n in dirs:
            self._para[n] = 1
        for n in ganchos:
            self._para[n] = 1
        c = self.cuadro
        self.d.corre(1 if self.cada_cuadro else fin - c)
        p = self._parado.value
        for n in dirs:
            self._para[n] = 0
        for n in ganchos:
            self._para[n] = 0
        if self.cada_cuadro and self.cuadro != c:
            self.cada_cuadro(self)
        if p >= 0 and p in ganchos:
            self.pintor.gancho(self, p)
        return p if p >= 0 and p in dirs else None

    # ------------------------------------------------------------ los mandos
    def suelta(self):
        for i in range(16):
            self.teclas[i] = 0xFF

    def pulsa(self, *que):
        """Esas teclas apretadas, y ninguna mas."""
        self.suelta()
        for q in que:
            f, b, mayus = TECLA[q]
            self.teclas[f] &= ~(1 << b) & 0xFF
            if mayus:
                self.teclas[6] &= 0xFE

    def teclea(self, t, baja=5, sube=5):                               # la BIOS mira el teclado una de cada tres interrupciones
        for c in t:
            self.pulsa(c)
            self.cuadros(baja)
            self.suelta()
            self.cuadros(sube)

    # ------------------------------------------------------------ la cinta
    def _grabadora(self, p):
        z = self.z
        z.f &= 0xFE
        if p == self.TAPION:
            self._bloque = iter(next(self._cinta))
        elif p == self.TAPIN:
            z.a = next(self._bloque)
            self.leidos += 1
        z.iff = 0
        z.pc = self.w(z.sp)
        z.sp += 2

    def enciende(self, hasta=(PRESENTACION,), cinta=None):
        """Del encendido hasta la presentacion (o hasta otra direccion). `cinta`: otros bloques en vez de los de la cinta."""
        self.d.prepara()
        self._cinta, self.leidos = iter(cinta or bloques()), 0
        assert self.hasta(self.CHGET) == self.CHGET                    # el BASIC espera ordenes
        self.cuadros(20)
        self.teclea('RUN"CAS:"')
        self.pulsa("\r")                                               # en cuanto lo vea empieza a pedir la cinta
        fin = self.cuadro + 9000
        cinta = (self.TAPION, self.TAPIN, self.TAPIOF)
        while self.cuadro < fin:
            if self.cuadro > fin - 8995:
                self.suelta()
            p = self.hasta(*cinta, *hasta, tope=fin - self.cuadro)
            if p in cinta and not self.a8.value & 3:
                self._grabadora(p)
            elif p in hasta:
                return self
        raise AssertionError("no carga")

    # ------------------------------------------------------------ jugar
    def empieza(self, *ademas):
        """Pulsa espacio (y esas otras teclas) en la presentacion, y llega a la primera vuelta del juego."""
        self.cuadros(10)
        self.pulsa(" ")
        self.cuadros(10)
        self.pulsa(*ademas)
        assert self.hasta(VUELTA) == VUELTA
        self.suelta()
        return self

    def vuelta(self, *que):
        """Una vuelta del juego con esas teclas. Devuelve la direccion donde ha parado: 0x9C15, o 0x8758 si se acabo la partida."""
        self.pulsa(*que)
        return self.hasta(VUELTA, PRESENTACION)

    def vueltas(self, n, *que):
        for _ in range(n):
            self.vuelta(*que)

    pantalla_xy = property(lambda s: (s.mem[0x9506], s.mem[0x9507]))
    sitio = property(lambda s: (s.mem[0x960B], s.mem[0x960C]))
    fuerza = property(lambda s: s.mem[0x9491])
    vidas = property(lambda s: s.mem[0x9492])

    # ------------------------------------------------------------ guardar
    def guarda(self):
        b = (ct.c_uint8 * self.d.estado(None, 1))()
        self.d.estado(b, 1)
        return b

    def recupera(self, e):
        self.d.estado(e, 0)

    # ------------------------------------------------------------ lo que se ve y lo que se oye
    def indices(self, sprites=1):
        b = (ct.c_uint8 * (256 * 192))()
        self.d.pantalla(b, sprites)
        return bytes(b)

    def indices_de(self, vram, vr=None, sprites=1):
        """La pantalla de esa VRAM (con los registros de ahora si no se dan)."""
        b = (ct.c_uint8 * (256 * 192))()
        self.d.pantalla_de(b, (ct.c_uint8 * 16384).from_buffer_copy(bytes(vram)), (ct.c_uint8 * 8).from_buffer_copy(bytes(vr or self.vr)), sprites)
        return bytes(b)

    def sonidos(self):
        """[(ciclo, registro, valor)] escritos en el PSG desde la ultima vez."""
        o = [(self._sont[i], self._son[i] >> 8, self._son[i] & 255) for i in range(self._ns.value)]
        self._ns.value = 0
        return o


def imagen(ind, escala=1):
    """Los 256 x 192 indices de color, en una imagen con la paleta del MSX."""
    from PIL import Image
    from vdp import PALETA
    im = Image.frombytes("P", (256, 192), ind)
    im.putpalette([x for c in PALETA for x in c])
    return im.resize((256 * escala, 192 * escala), Image.NEAREST) if escala > 1 else im
