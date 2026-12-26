"""Lo que se puede comprobar sin emulador ni bibliotecas: la cinta, los listados y los formatos."""
import hashlib
import json
import os
import re
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
os.chdir(RAIZ)


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def raw(p):
    with open(os.path.join(RAIZ, p), "rb") as f:
        return f.read()


def bytes_del_listado(nombre):
    """Los bytes que escribe el listado en sus defb/defw/defs, con la direccion que lleva cada fila."""
    o = {}
    for ln in lee("src", nombre + ".asm").splitlines():
        m = re.match(r"^\tdef([bw])\s+([^;]+);\s*([0-9a-f]{4})\b", ln)
        if m:
            a = int(m.group(3), 16)
            for v in m.group(2).split(","):
                v = v.strip()
                n = int(v[:-1], 16) if v.endswith("h") else int(v, 0) if re.match(r"^(0x)?[0-9a-fA-F]+$", v) else None
                if n is None:
                    break
                if m.group(1) == "b":
                    o[a] = n
                    a += 1
                else:
                    o[a], o[a + 1] = n & 255, n >> 8
                    a += 2
    return o


class Cinta(unittest.TestCase):
    def test_la_original(self):
        import monta_cinta
        self.assertEqual(hashlib.sha256(raw("phantomas2.tsx")).hexdigest(), monta_cinta.SHA)

    def test_montada_con_lo_reensamblado(self):
        """work/monta lo deja `make verify`: aqui se vuelve a montar la cinta con esos binarios."""
        import monta_cinta
        t = monta_cinta.monta(os.path.join(RAIZ, "work", "monta"))
        self.assertEqual(hashlib.sha256(t).hexdigest(), monta_cinta.SHA)
        self.assertEqual(len(t), 45536)

    def test_lo_reensamblado_no_es_viejo(self):
        for m in ("pantal", "mapa", "datos", "juego"):
            self.assertGreaterEqual(os.path.getmtime("work/monta/%s.bin" % m), os.path.getmtime("src/%s.asm" % m) - 1, "haz `make verify`")

    def test_el_cargador(self):
        import monta_cinta
        self.assertEqual(monta_cinta.basic(), raw("work/cinta/block05.raw"))
        self.assertIn("&HFD9A,201", lee("src", "phant2.bas"))


class Listados(unittest.TestCase):
    def test_los_datos_del_listado_son_los_de_la_cinta(self):
        for n, org in (("datos", 0x4000), ("juego", 0x8598), ("pantal", 0x8598)):
            b, d = bytes_del_listado(n), raw("work/%s.raw" % n)
            self.assertGreater(len(b), 1000)
            for a, v in b.items():
                self.assertEqual(d[a - org], v, "%s %04X" % (n, a))

    def test_ni_un_byte_sin_explicar(self):
        r = subprocess.run([sys.executable, "tools/presupuesto.py", "work", "src"], capture_output=True, text=True)
        self.assertEqual(r.returncode, 0, r.stdout)

    def test_comentarios(self):
        t = c = 0
        for ln in lee("src", "juego.asm").splitlines():
            m = re.match(r"^\t(?!def|org)[^;]+;[0-9a-f]{4}\s*(;.*)?$", ln)
            if m:
                t += 1
                c += bool(m.group(1) and not m.group(1).startswith("; BIOS"))
        self.assertEqual(t, 3894)
        self.assertGreater(c / t, 0.48)

    def test_toda_rutina_llamada_tiene_nombre(self):
        self.assertEqual(re.findall(r"\tcall [^\n]*\bL_[0-9A-F]{4}", lee("src", "juego.asm")), [])

    def test_nada_de_otros_juegos(self):
        malo = re.compile(r"basket|basketmaster|highway|vorton|trueno|grand national|camelot|stardust|\bconsola\b", re.I)
        fs = [os.path.join("src", f) for f in os.listdir("src")] + ["Makefile"] + [
            os.path.join("tools", f) for f in ("modulos.py", "formatos.py", "pantalla.py", "partida.py", "reglas.py", "reglas.c", "escenas.py",
                                               "imagenes.py", "sonidos.py", "trucos.py", "coteja.py", "camino.py", "lecturas.py", "maquina.py")]
        if os.path.exists("work/INFORME-WEB.md"):
            fs.append("work/INFORME-WEB.md")
        for f in fs:
            m = malo.search(lee(f))
            self.assertIsNone(m, "%s: %s" % (f, m and m.group(0)))


class Formatos(unittest.TestCase):
    def setUp(self):
        import formatos
        self.F = formatos
        self.S = formatos.salas()

    def test_las_95_pantallas_encajan(self):
        self.assertEqual(len(self.S), 95)
        self.assertEqual(len({(s["x"], s["y"]) for s in self.S}), 95)
        sobra = {(s["x"], s["y"]): s["dir"] + s["largo"] - s["fin"] for s in self.S[:-1] if s["dir"] + s["largo"] != s["fin"]}
        self.assertEqual(sobra, {(4, 9): 1})                            # una lleva un byte de mas
        self.assertEqual((self.S[-1]["largo"], self.S[-1]["fin"]), (0, 0x661A))

    def test_el_plano_dice_las_mismas(self):
        M = self.F.M
        plano = {(i % 16, i // 16) for i in range(256) if M[0x8B54 + i] != 0x5C}
        salas = {(s["x"], s["y"]) for s in self.S}
        self.assertEqual(plano - salas, set(PLANO_DE_MAS))
        self.assertEqual(salas - plano, set(PLANO_DE_MENOS))

    def test_lo_que_hay(self):
        n = {k: sum(len(s[k]) for s in self.S) for k in ("enemigos", "caen", "dardos", "ascensores", "rayos", "fuegos", "cerrojos", "objetos")}
        self.assertEqual(n, CUENTAS)
        self.assertEqual(sum(1 for s in self.S if s["cerradura"]), 6)

    def test_cada_objeto_importante_una_vez(self):
        c = [r[4] for s in self.S for r in s["objetos"] if r[4] not in (0, 0x0E)]
        self.assertEqual(sorted(c), sorted([1, 2, 3, 4, 5, 6, 7, 8, 9, 0x0A, 0x0B, 0x0C, 0x0D, 0x0F, 0x10, 0x11, 0x12, 0x13, 0x14]))

    def test_la_tonada_sin_uso(self):
        M = self.F.M
        t = bytes(M[0xD4EE:0xD573])
        self.assertEqual((len(t), t[-1]), (133, 0xFF))
        self.assertEqual(set(t[0:132:2]), {2, 4, 8})
        self.assertLessEqual({(v - 256 if v > 127 else v) % 12 for v in t[1:132:2]}, {0, 2, 4, 5, 7, 9, 11})

    def test_la_solucion(self):
        d = json.loads(lee("tools", "solucion.json"))
        self.assertEqual(sum(len(x[4]) // 2 for x in d), 15136)
        self.assertEqual(d[-1][:3], ["combate", 4, 0])


PLANO_DE_MAS, PLANO_DE_MENOS = [], []
CUENTAS = {'enemigos': 123, 'caen': 57, 'dardos': 97, 'ascensores': 68, 'rayos': 37, 'fuegos': 26, 'cerrojos': 15, 'objetos': 91}

if __name__ == "__main__":
    unittest.main()
