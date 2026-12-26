# Phantomas 2 (Dinamic, MSX) - desensamblado
#
# Una cinta con un cargador BASIC (phant2) y tres ficheros BIN que cargan los tres en 0x8598, uno detras de otro: "pantal" (la pantalla de
# carga), "mapa" (los datos del castillo, que se copian a la RAM de 0x4000) y "juego". tools/modulos.py los lista.
#
# El orden: sacar los ficheros de la cinta -> trazar y generar los listados -> reensamblarlos, volver a montar la cinta y
# comprobar que sale byte a byte -> las comprobaciones que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta en la raiz phantomas2.tsx, y `make comprueba` verifica su sha256.

TSX    = phantomas2.tsx
SHA    = 08942d84427da2bbbb61a7650723e8130fb9b9d5febabdfdfafa01a2e848c6bb
SRC    = src
WORK   = work
W      = $(WORK)
PY    ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
export MSX_BIOS W

MODS       = pantal mapa datos juego
ORG_pantal = 0x8598
ORG_mapa   = 0x8598
ORG_datos  = 0x4000
ORG_juego  = 0x8598
TIT_pantal = PHANTOMAS 2 - MSX - la pantalla de carga (fichero pantal)
TIT_mapa   = PHANTOMAS 2 - MSX - el que copia los datos (principio del fichero mapa)
TIT_datos  = PHANTOMAS 2 - MSX - las salas y los sprites (resto del fichero mapa, copiado a 0x4000)
TIT_juego  = PHANTOMAS 2 - MSX - el juego (fichero juego)

all: listado verify sanity

$(TSX):
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Es la cinta de Phantomas 2 (Dinamic) para MSX, en formato TSX."
	@echo "     sha256: $(SHA)"
	@echo "=================================================================="
	@false

comprueba: $(TSX)
	@echo "$(SHA)  $(TSX)" | shasum -a 256 -c -

cinta: $(W)/.extraido
$(W)/.extraido: $(TSX) tools/tsx_parse.py tools/prepara.py tools/modulos.py
	@echo "$(SHA)  $(TSX)" | shasum -a 256 -c -
	@mkdir -p $(W)/cinta
	$(PY) tools/tsx_parse.py $(TSX) $(W)/cinta --manifest >/dev/null
	$(PY) tools/prepara.py
	@touch $@

# El trazado sigue el flujo desde los puntos de entrada. Los que no se pueden deducir estaticamente (el gancho de la interrupcion, lo
# que llama el cargador) estan en el .entries, cada uno con su porque.
$(W)/%.trace.json: $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py $(W)/.extraido
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes $(WORK)/msx.sym $@ "$(TIT_$*)"

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: cada listado da su fichero, y con todos se monta la cinta entera.
verify: comprueba listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do o=`sed -n "s/^ORG_$$m *= *//p" Makefile`; \
	  sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw $$o sin $(W)/monta || exit 1; done
	@echo "== la cinta, montada con lo reensamblado =="
	@$(PY) tools/monta_cinta.py

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo. El binario sale identico igual.
sanity: trace listado
	@echo "== ningun byte declarado como datos puede salir como codigo =="
	@for m in $(MODS); do $(PY) tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode || exit 1; done
	@$(PY) tools/check_datos_como_codigo.py $(W) $(SRC)
	@echo "== ningun punto de entrada puede caer dentro de una zona de datos =="
	@for m in $(MODS); do $(PY) tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode || exit 1; \
	  $(PY) tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm || exit 1; done
	@echo "== ni un byte de la cinta sin asignar =="
	@$(PY) tools/presupuesto.py $(W) $(SRC)

densidad:
	@for m in pantal mapa juego; do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test: test_listado test_juego

test_listado:
	$(PY) -m unittest tests.test_listado -v

test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

# ---------------------------------------------------------------------------
# Lo que sale de la cinta y de ejecutarla: gcc, PIL y lameenc (el python de Programs) y la ROM de un MSX1 europeo (MSX_BIOS).
# ---------------------------------------------------------------------------
SALIDA ?= $(W)/web

imagenes: listado
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif: listado
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos: $(W)/.extraido
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

lecturas: verify
	$(PYIMG) tools/lecturas.py

.PHONY: imagenes gif sonidos lecturas
.PHONY: all comprueba cinta trace listado verify sanity densidad test test_listado test_juego
.PRECIOUS: $(W)/%.trace.json

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
