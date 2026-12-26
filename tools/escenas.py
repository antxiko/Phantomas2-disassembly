#!/usr/bin/env python3
"""Los GIF: el juego en marcha en el emulador, a 50 cuadros por segundo de MSX (una imagen cada dos cuadros, 40 ms).

Dos clases: trozos de la partida de tools/solucion.json, jugados con sus teclas, y pantallas sueltas. A las segundas se entra
como lo hace el truco del propio juego: escribiendo la columna y la fila (0x9506 y 0x9507) y siguiendo en 0x9D53. Phantomas se coloca
escribiendo su X y su altura (0x960B y 0x960C) en un sitio donde pueda estar de pie. Se dice en el informe.

Uso: escenas.py <carpeta> [nombre ...]"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import maquina as Q  # noqa: E402
import pantalla as P  # noqa: E402
import partida as J  # noqa: E402
import trucos as T  # noqa: E402

ESCALA = 2
SALAS = {(s["x"], s["y"]): s for s in F.salas()}


class Rueda:
    """Una pelicula: apunta la pantalla cada dos cuadros mientras corre la maquina."""

    def __init__(self, m, cada=2, sprites=1):
        self.m, self.cada, self.n, self.t = m, cada, 0, []
        m.cada_cuadro = self.cuadro

    def cuadro(self, m):
        self.n += 1
        if self.n % self.cada == 0:
            self.t.append(m.indices())

    def para(self):
        self.m.cada_cuadro = None
        return self

    def guarda(self, ruta, ms=None, escala=ESCALA, alto=192):
        from PIL import Image
        ms = ms or 20 * self.cada
        ims, dur = [], []
        ant = None
        for q in self.t:
            q = q[:256 * alto]
            if q == ant:
                dur[-1] += ms
                continue
            ant = q
            im = Image.frombytes("P", (256, alto), q)
            im.putpalette(paleta())
            ims.append(im.resize((256 * escala, alto * escala), Image.NEAREST) if escala > 1 else im)
            dur.append(ms)
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=dur, loop=0, optimize=False, disposal=1)
        return len(ims), sum(dur) / 1000.0


def paleta():
    from vdp import PALETA
    return [x for c in PALETA for x in c]


class Estudio:
    def __init__(self):
        self.m = Q.Maquina()
        self.m.enciende()
        self.titulo = self.m.guarda()

    # ---------------------------------------------------------------- pantallas sueltas
    def entra(self, x, y, sitio=None):
        m = self.m
        m.recupera(self.titulo)
        m.empieza()
        if (x, y) != (0, 8) or sitio:
            m.mem[0x9506], m.mem[0x9507] = x, y
            if sitio:
                m.mem[0x960B], m.mem[0x960C] = sitio
            m.z.pc = 0x9D53                                            # lo que hace el truco al elegir pantalla, sin escribir los numeros
            assert m.hasta(Q.VUELTA) == Q.VUELTA
        return m

    def sitios(self, x, y):
        """Donde cabe Phantomas de pie en esa pantalla: suelo debajo y sitio para el cuerpo (el mapa de choques de tools/pantalla.py)."""
        p = P.sala_completa(SALAS[x, y], sprites=False)
        o = []
        for py in range(0xB0, 0x47, -8):
            for px in range(0, 61, 2):
                c = P.Pantalla.celda(py, px)
                pie = P.Pantalla.celda(py - 16, px)
                if pie + 1 < 0x200 and not any(p.solido[c + k] for k in (0, 1, 32, 33)) and any(p.solido[pie + k] for k in (0, 1)):
                    o.append((px, py))
        return o

    def tranquilo(self, x, y, vueltas=60, cond=None):
        """El sitio donde menos fuerza pierde quieto (o el que cumple `cond` al final), probandolos todos en el emulador."""
        mejor = None
        for s in self.sitios(x, y):
            m = self.entra(x, y, s)
            f, v, vis = m.fuerza, m.vidas, 0
            for _ in range(vueltas):
                if m.vuelta() != Q.VUELTA:
                    break
                vis += bool(cond and cond(m))
            else:
                if m.pantalla_xy == (x, y) and m.vidas == v and abs(m.sitio[1] - s[1]) < 3:
                    n = (vis * 10 - (f - m.fuerza) * (1 if cond else 10), abs(s[0] - 30) < 20)
                    if mejor is None or n > mejor[0]:
                        mejor = (n, s)
        return mejor[1] if mejor else None

    def quieta(self, x, y, segundos, cond=None):
        s = self.tranquilo(x, y, cond=cond)
        m = self.entra(x, y, s)
        r = Rueda(m)
        fin = m.cuadro + int(50 * segundos)
        while m.cuadro < fin:
            m.vuelta()
        return r.para()

    # ---------------------------------------------------------------- trozos de la partida
    def partida(self):
        """Juega la solucion entera una vez y se queda con los trozos."""
        m = self.m
        m.recupera(self.titulo)
        m.empieza()
        pel = {}
        sol = J.solucion()

        def corre(teclas, r=None):
            p = None
            for k in teclas:
                p = J.vuelta(m, *J.teclas(k))
            return p
        # nombre: (meta donde acaba, vueltas de antes, vueltas de despues); -1 = la meta entera
        quiero = {("objeto", 0, 8, 0): ("empieza", -1, 200), ("objeto", 6, 5, 0): ("llave_cuadrada", 70, 25), ("objeto", 2, 7, 0): ("cerradura_y_muro", 60, 30),
                  ("ventana", 5, 3, 0): ("ventana", -1, 20), ("objeto", 3, 10, 0): ("comida", 45, 35),
                  ("altura", 9, 10, 0xA0): ("ascensores", 95, 60), ("objeto", 2, 3, 0): ("cruz", 60, 20), ("moto", 12, 10, 0): ("moto", 6, 45)}
        cola = 0
        r = None
        nombre = None
        for a, x, y, k, t in sol:
            q = quiero.get((a, x, y, k))
            for i, b in enumerate(t):
                if r and cola and i == cola:
                    pel[nombre] = r.para()
                    r, cola = None, 0
                if q and not r and (q[1] < 0 or i >= len(t) - q[1]):
                    r, nombre, cola = Rueda(m), q[0], 0
                p = J.vuelta(m, *J.teclas(b))
            if r and cola and len(t) <= cola:
                cola -= len(t)
            elif q and r and not cola:
                cola = q[2]
        assert p == 0xA600
        r = Rueda(m)
        assert J.combate(Calla(m, r)) == 0xA945
        pel["combate"] = r.para()
        r = Rueda(m)
        m.hasta(Q.PRESENTACION, tope=700)
        pel["final"] = r.para()
        return pel


class Calla:
    """La maquina, pero sin apuntar imagenes mientras J.combate prueba jugadas que luego deshace."""

    def __init__(self, m, r):
        self.__dict__.update(_m=m, _r=r, _marca=None)

    def __getattr__(self, n):
        return getattr(self._m, n)

    def guarda(self):
        self.__dict__["_marca"] = (len(self._r.t), self._r.n)
        return self._m.guarda()

    def recupera(self, e):
        del self._r.t[self._marca[0]:]
        self._r.n = self._marca[1]
        self._m.recupera(e)


# una pantalla para ver cada enemigo; el nombre es el de src/datos.notes
def donde(tipo):
    c = [(len(s["enemigos"]), s["x"], s["y"]) for s in F.salas() if any(r[1] == tipo for r in s["enemigos"])]
    return min(c)[1:]


def nombres():
    import re
    o = {}
    with open(os.path.join(Q.RAIZ, "src", "datos.notes"), encoding="utf-8") as f:
        for ln in f:
            q = re.match(r"D 0x\w+ 0x\w+ (\w+) Enemigo 0x(\w\w)", ln)
            if q:
                o[int(q.group(2), 16)] = q.group(1)
    return o


def dardo_volando(sentido):
    def f(m):
        a = m.mem[0x9509] | m.mem[0x950A] << 8
        return any(m.mem[a + 16 * i + 4] == 3 and m.mem[a + 16 * i + 10] == sentido for i in range(m.mem[0xA5AD]))
    return f


def main():
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/gif"
    solo = set(sys.argv[2:])
    os.makedirs(d, exist_ok=True)
    e = Estudio()

    def g(n, f, **k):
        if solo and n not in solo:
            return
        r = f()
        i, s = r.guarda(os.path.join(d, n + ".gif"), **k)
        print("  %-28s %4d imagenes %6.1f s %7.0f KB" % (n, i, s, os.path.getsize(os.path.join(d, n + ".gif")) / 1024), flush=True)

    for t, n in nombres().items():
        if t == 0:                                                     # el coche del foso acaba la partida al tocarlo: esta en foso.gif
            continue
        x, y = donde(t)
        g("enemigo_%02x_%s" % (t, n), lambda: e.quieta(x, y, 6))
    g("dardo_derecha", lambda: e.quieta(3, 9, 6, dardo_volando(0)))
    g("dardo_izquierda", lambda: e.quieta(1, 8, 6, dardo_volando(2)))
    g("dardo_techo", lambda: e.quieta(5, 6, 6, dardo_volando(1)))
    g("rayo_de_pie", lambda: e.quieta(2, 6, 7))
    g("rayo_tumbado", lambda: e.quieta(3, 4, 7))
    g("fuego", lambda: e.quieta(4, 8, 7))
    g("velas", lambda: e.quieta(4, 6, 7))
    g("cerrojos", lambda: e.quieta(6, 6, 5))
    g("objetos", lambda: e.quieta(2, 11, 4))

    def cae():
        m = e.entra(6, 13, (0x1C, 0x50))
        r = Rueda(m)
        m.vueltas(70, "der")
        return r.para()
    g("lo_que_cae", cae)

    def aplastado():                                                   # empieza al lado, se mete debajo y se queda
        m = e.entra(6, 13, (0x14, 0x50))
        m.mem[0x9492] = 1                                              # con una vida de reserva, para ver como la pierde
        r = Rueda(m)
        m.vueltas(12, "der")
        m.vueltas(45)
        assert m.vidas == 0
        return r.para()
    g("aplastado", aplastado)

    def foso():
        m = e.m
        m.recupera(e.titulo)
        m.empieza()
        r = Rueda(m)
        for _ in range(140):
            if m.vuelta("der") != Q.VUELTA:
                break
        m.suelta()
        m.cuadros(60)
        return r.para()
    g("foso", foso)

    def truco():
        m = e.m
        m.recupera(e.titulo)
        T.con_truco(m)
        r = Rueda(m)
        m.vueltas(10)
        T.elector(m)
        T.va_a(m, 6, 15, cada=lambda m: m.cuadros(6))
        m.vueltas(25)
        return r.para()
    g("truco", truco)

    def moto_falla():
        m = e.entra(11, 10)
        m.mem[0x8D9E], m.mem[0x8D9F], m.mem[0x8DA0], m.mem[0x8DA1] = 1, 0x14, 0x40, 0xD7   # la rueda, en el bolsillo
        m.mem[0x960B], m.mem[0x960C] = 0x3A, 0x68
        r = Rueda(m)
        for _ in range(20):                                            # por la derecha, a la pantalla de la moto
            m.pulsa("der")
            if m.hasta(Q.VUELTA, 0x90E3) == 0x90E3:
                break
        m.pulsa("der", "izq")                                          # las dos a la vez no valen: la marca baja
        assert m.hasta(Q.PRESENTACION, tope=3000) == Q.PRESENTACION
        m.suelta()
        m.cuadros(25)
        return r.para()
    g("moto_falla", moto_falla)

    if not solo or solo & {"empieza", "llave_cuadrada", "cerradura_y_muro", "ventana", "comida", "ascensores", "cruz", "moto", "combate", "final"}:
        for n, r in e.partida().items():
            g(n, lambda: r)
    if not solo or "solucion_rapida" in solo:
        rapida(d)
    if not solo or "solucion" in solo:
        texto(os.path.join(d, "..", "solucion.txt"))


def rapida(d, cada=14):
    """La partida entera, una imagen cada `cada` vueltas del juego: va unas quince veces mas deprisa que el MSX."""
    m = Q.Maquina()
    m.enciende()
    m.empieza()
    r = Rueda(m)
    r.para()
    i = 0
    for _, _, _, _, t in J.solucion():
        for k in t:
            if i % cada == 0:
                r.t.append(m.indices())
            i += 1
            J.vuelta(m, *J.teclas(k))
    r.t.append(m.indices())
    n, s = r.guarda(os.path.join(d, "solucion_rapida.gif"), ms=80, escala=1)
    print("  solucion_rapida: %d vueltas, %.0f s de MSX, %d imagenes, %.0f s, %.0f KB" % (
        i, m.cuadro / Q.HZ, n, s, os.path.getsize(os.path.join(d, "solucion_rapida.gif")) / 1024))


def texto(ruta):
    """Las teclas de la solucion, para repetirla: por cada meta, tandas de 'teclas x vueltas'."""
    n = {0: "-", 1: "ARRIBA", 2: "ABAJO", 4: "IZQ", 8: "DER", 5: "IZQ+ARRIBA", 9: "DER+ARRIBA", 6: "IZQ+ABAJO", 10: "DER+ABAJO"}
    with open(ruta, "w", encoding="utf-8", newline="\n") as f:
        f.write("Phantomas 2 (MSX): la partida entera en teclas. Cada numero son vueltas del bucle del juego (0x9C15) con esas teclas apretadas.\n"
                "Empieza en la primera vuelta, en la pantalla (0,8). La saca tools/camino.py y la comprueba tests/test_juego.py.\n\n")
        for a, x, y, _, t in J.solucion():
            o = []
            for k in t:
                if o and o[-1][0] == k:
                    o[-1][1] += 1
                else:
                    o.append([k, 1])
            f.write("%s (%d,%d), %d vueltas: %s\n" % (a, x, y, len(t), " ".join("%s x%d" % (n[k], c) for k, c in o)))


if __name__ == "__main__":
    main()
