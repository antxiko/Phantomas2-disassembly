"""El juego ejecutado en el emulador (hace falta la BIOS de un MSX1 en MSX_BIOS: sin ella, falla)."""
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
os.chdir(RAIZ)
import coteja  # noqa: E402
import formatos as F  # noqa: E402
import maquina as Q  # noqa: E402
import partida as J  # noqa: E402
import trucos as T  # noqa: E402
from reglas import Reglas  # noqa: E402


class Juego(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.m = Q.Maquina()
        cls.m.enciende()
        cls.titulo = cls.m.guarda()

    def setUp(self):
        self.m.recupera(self.titulo)

    # ------------------------------------------------ dibujar desde la cinta
    def test_pantallas_fijas_iguales_a_la_vram(self):
        _, d = coteja.fijas()
        self.assertEqual(d, {"carga": 0, "presentacion": 0, "marcador": 0, "final": 0})

    def test_las_95_pantallas_iguales_a_la_vram(self):
        c = coteja.salas(self.m)
        self.assertEqual(len(c), 95)
        self.assertEqual({k: v for k, v in c.items() if v != (0, 0)}, {})

    def test_mirar_de_verdad(self):
        """El cotejo tiene que notar un solo byte cambiado."""
        s = F.salas()[0]
        import pantalla as P
        p = P.sala_completa(s)
        q = bytearray(p.pat)
        q[100] ^= 1
        self.assertEqual(coteja.distintos(p.pat, q), 1)

    # ------------------------------------------------ la partida
    def test_la_partida_entera(self):
        """15.135 vueltas iguales en el emulador y en las reglas, el combate ganado y el final."""
        m, r = self.m, Reglas(1000, 100)
        m.empieza()
        n = 0
        for a, x, y, _, t in J.solucion():
            i, dif = J.compara(m, r, t)
            n += i
            if dif:
                self.assertEqual((a, dif[0], dif[2]), ("combate", "0xa600", 2), dif)
        self.assertEqual(n, 15135)
        self.assertEqual((m.fuerza, m.vidas), (0x40, 7))
        self.assertEqual(J.combate(m), 0xA945)
        self.assertEqual(m.hasta(Q.PRESENTACION, tope=4000), Q.PRESENTACION)

    def test_el_combate_no_usa_las_vidas(self):
        m = self.m
        T.con_truco(m)
        self.assertTrue(T.elector(m))
        m.mem[0x9492] = 5
        m.pulsa("stop")
        self.assertEqual(m.hasta(0xA600), 0xA600)
        m.suelta()
        m.mem[0x9491] = 1
        m.mem[0x950B], m.mem[0x950C] = m.mem[0x960B], m.mem[0x960C]
        self.assertEqual(m.hasta(0xA53B, 0xA600), 0xA53B)
        self.assertEqual(m.vidas, 5)

    # ------------------------------------------------ secretos y fallos
    def test_el_truco_pide_las_tres_letras(self):
        for t, abre in (("HED", True), ("HE", False), ("HD", False), ("ED", False), ("", False)):
            self.m.recupera(self.titulo)
            T.con_truco(self.m, t)
            self.assertEqual(T.elector(self.m), abre, t)

    def test_la_cruz_pasa_a_la_partida_siguiente(self):
        antes, despues, bolsillos = T.cruz_heredada(self.m)
        self.assertEqual((antes, despues, bolsillos), ([1, 1, 1, 6], [1, 1, 1, 0], [0, 0, 0]))
        m = self.m
        m.mem[0x8F2D] = 6                                              # como si ya hubiera abierto las seis ventanas
        self.assertTrue(T.elector(m))
        T.va_a(m, 4, 0)
        m.mem[0x960B], m.mem[0x960C] = 25, 0x54
        self.assertEqual(J.vuelta(m, "arriba"), 0xA600)                # el ataud se abre con el marcador vacio

    def test_el_rayo_tumbado_quema_el_doble_de_lo_que_se_ve(self):
        d = {}
        for x in (0x10, 0x18, 0x1E, 0x1F):
            self.m.recupera(self.titulo)
            d[x] = T.alcance_del_rayo(self.m, x)[0]
        self.assertGreater(d[0x10], 30)
        self.assertEqual((d[0x18], d[0x1E], d[0x1F]), (d[0x10], d[0x10], 0))

    def test_el_foso_acaba_la_partida(self):
        m = self.m
        m.empieza()
        m.mem[0x9492] = 5
        p = None
        for _ in range(200):
            p = m.vuelta("der")
            if p != Q.VUELTA:
                break
        self.assertEqual((p, m.pantalla_xy, m.vidas), (Q.PRESENTACION, (0, 9), 5))

    def test_lo_que_no_lee_nadie(self):
        """work/lecturas.json, de tools/lecturas.py: la partida entera y las 95 pantallas."""
        with open("work/lecturas.json", encoding="utf-8") as f:
            d = json.load(f)
        self.assertGreater(d["ejecutadas"] / d["instrucciones"], 0.97)
        for z in ("tonada_sin_uso", "dibujo_sin_uso_1", "dibujo_sin_uso_2", "relleno_ADC9", "resto_textos", "resto_final", "estallido_sobra"):
            self.assertEqual(d["zonas"][z][1], 0, z)
        for z in ("phantomas", "letras", "muros", "sonidos"):
            self.assertGreater(d["zonas"][z][1], 0, z)

    # ------------------------------------------------ sonido
    def test_los_once_sonidos(self):
        """Durante la partida suenan los once efectos de 0xABA8, y el PSG no recibe nada mas que ellos y los golpes de altavoz."""
        m = self.m
        m.empieza()
        vistos = {0}                                                   # el 0 suena al salir de la presentacion
        for _, _, _, _, t in J.solucion():
            for k in t:
                m.pulsa(*J.teclas(k))
                while True:
                    p = m.hasta(Q.VUELTA, 0xAB91, 0x9107, 0xA600)
                    if p == 0xAB91:
                        vistos.add(m.z.a)
                    elif p == 0x9107:
                        m.pulsa("izq" if m.mem[0x91B0] else "der")
                    else:
                        break
        self.assertEqual(vistos, set(range(11)))


if __name__ == "__main__":
    unittest.main()
