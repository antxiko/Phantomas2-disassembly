#!/usr/bin/env python3
"""Las reglas del juego (tools/reglas.c) desde Python: jugar vuelta a vuelta sin el emulador y buscar caminos.

    r = Reglas()                      partida nueva
    r.paso(8)                         una vuelta con la derecha apretada; bits de 0x859B: 1 arriba, 2 abajo, 4 izquierda, 8 derecha
    r.busca("sala", 0, 7)             las teclas para llegar a la pantalla (0,7) con el menor coste, sin moverse de donde esta
"""
import ctypes as ct
import hashlib
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FUENTE = os.path.join(AQUI, "reglas.c")
with open(FUENTE, "rb") as _f:
    DLL = os.path.join(RAIZ, "work", "reglas_%s.dll" % hashlib.md5(_f.read()).hexdigest()[:8])
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
VUELTA, FIN, COMBATE, COLGADO, LLENO = range(5)
CAMPOS = "sala px py mira salto baja pasos total fuerza vidas bandera ex ey ventanas cruz martillo estaca rueda".split()
METAS = {"sala": 0, "objeto": 1, "ventana": 2, "combate": 3, "moto": 4, "altura": 6, "borde": 7, "nada": 8, "todo": 5}


class Reglas:
    def __init__(self, estados=1500000, mundos=20000):
        if not os.path.exists(DLL):
            subprocess.check_call([GCC, "-O3", "-shared", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        self.d = ct.CDLL(DLL)
        self.d.prepara((ct.c_uint8 * 65536).from_buffer_copy(bytes(F.M)), estados, mundos)
        self.S = F.salas()
        self.s = (ct.c_uint8 * self.d.tamano())()
        self.w = (ct.c_uint8 * self.d.tamano_mundo())()
        self.nueva()

    def nueva(self):
        self.d.nueva(self.s, self.w)

    def __getattr__(self, n):
        if n in CAMPOS:
            return self.s[CAMPOS.index(n)]
        raise AttributeError(n)

    def pon(self, **k):
        for n, v in k.items():
            self.s[CAMPOS.index(n)] = v

    bolsillos = property(lambda r: tuple(r.s[len(CAMPOS):len(CAMPOS) + 3]))
    xy = property(lambda r: (r.S[r.sala]["x"], r.S[r.sala]["y"]))

    def guarda(self):
        return bytes(self.s), bytes(self.w)

    def recupera(self, e):
        self.s, self.w = (type(self.s).from_buffer_copy(e[0]), type(self.w).from_buffer_copy(e[1]))

    def paso(self, teclas):
        return self.d.paso(self.s, self.w, teclas)

    def busca(self, meta, x=0, y=0, k=0, peso=4, solo=0, maximo=40000):
        cam = (ct.c_uint8 * maximo)()
        n = self.d.busca(self.s, self.w, METAS[meta], self.d.sala_de(x, y) if x >= 0 else -1, k, peso, cam, maximo, None, solo)
        return bytes(cam[:n]) if n >= 0 else n

    def visitas(self, peso=4):
        v = (ct.c_int * len(self.S))()
        r = self.d.busca(self.s, self.w, 5, 0, 0, peso, None, 0, v, 0)
        return r, {(self.S[i]["x"], self.S[i]["y"]): v[i] for i in range(len(self.S)) if v[i] >= 0}

    def juega(self, teclas):
        """Todas esas vueltas seguidas; devuelve lo que devolvio la ultima."""
        r = None
        for t in teclas:
            r = self.paso(t)
        return r
