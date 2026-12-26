# Phantomas 2 - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Phantomas 2** (Dinamic, 1987) para MSX, una cinta con un cargador en BASIC, una pantalla de carga, las 95 pantallas y el juego.

- **100 %** del binario explicado: 7.997 bytes de código y 36.848 de datos con nombre; ni un byte sin asignar.
- **49,9 %** de las instrucciones comentadas, 405 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- El mapa, las 95 pantallas y el camino hasta el ataúd: [EL CASTILLO](docs/es/EL-CASTILLO.md).
- El truco para ir a cualquier pantalla y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/Phantomas2-disassembly/es/>
(en inglés: <https://antxiko.github.io/Phantomas2-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `phantomas2.tsx` (sha1 `c83a5e0a...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
