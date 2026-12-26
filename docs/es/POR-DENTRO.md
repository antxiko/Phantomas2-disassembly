# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `phantomas2.tsx` (45.536 bytes, sha1 `c83a5e0a101d1494854e083dc4a1346447021edb`):

    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas del listado y las del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make web          # las páginas, con Jekyll

`make verify` reensambla los cuatro listados, vuelve a montar la cinta con ellos y la compara entera con la original.

## Las cifras

| | |
|---|---|
| bytes de los tres ficheros | 44.845 |
| de ellos, código | 7.997 |
| y datos, con nombre | 36.848 |
| bytes sin identificar | 0 |
| instrucciones | 4.016 |
| instrucciones comentadas | 2.004 (49,9 %) |
| rutinas y etiquetas | 405 |

Las reglas del juego están también escritas aparte (`tools/reglas.c`). En la partida entera, 15.135 vueltas, las nuestras y las del juego coinciden en todo: sitio, fuerza, vidas, ventanas y bolsillos.

El ritmo sale de contar ciclos en nuestro emulador, a 50 Hz: no está comparado con un MSX.

## La cinta

| Fichero | Direcciones | Qué es |
|---|---|---|
| `phant2` | texto | cuatro líneas de BASIC que cargan los demás |
| `pantal` | 0x8598-0xA300 | la pantalla de carga |
| `mapa` | 0x8598-0xC1F2 | las pantallas y los dibujos, y el programa que los lleva a 0x4000 |
| `juego` | 0x8598-0xDB00 | el juego |

Los tres se cargan en el mismo sitio, uno encima de otro. El listado `mapa.asm` es el programa que copia, y `datos.asm`, lo copiado, donde se usa.

## Una vuelta del juego

El bucle está en 0x9C15. Mueve los enemigos, lo que cae, los dardos, los ascensores, los rayos, los fuegos, los cerrojos y a Phantomas, unas nueve veces por segundo.

La espera se calcula en cada pantalla (0x9BE5): cuantas más cosas hay, menos se espera, para que todas vayan a la misma velocidad.

| | |
|---|---|
| `vuelta` (0x9C15) | una vuelta |
| `mueve_enemigos` (0x9F46) | los enemigos |
| `mueve_lo_que_cae` (0xA150) | lo que cae |
| `mueve_dardos` (0xA067) | los dardos |
| `mueve_ascensores` (0xA220) | los ascensores |
| `mueve_rayos` (0xA330) | los rayos |
| `mueve_fuegos` (0xA40A) | los fuegos |
| `cerrojos_y_objetos` (0x8C54) | cerrojos y objetos |
| `tira` (0x9387) | una tira de muro |
| `combate` (0xA5B0) | el combate |
| `final` (0xA945) | el final |
| `suena` (0xAB03) | los efectos de sonido |

## La memoria

| Zona | Qué hay |
|---|---|
| 0x4000-0x6625 | las 95 pantallas |
| 0x6626-0x7BCF | los dibujos que se mueven |
| 0x7E00 | el mapa de choques de la pantalla |
| 0x8598-0xABE6 | el programa |
| 0xABE7-0xD16B | los dibujos fijos |
| 0xD16C | las letras |

El juego **escribe encima de sus propias pantallas** mientras se juega: apunta en ellas lo que se ha cogido y por dónde va cada ascensor. Al empezar otra partida las repasa todas (0x9252).

## Restos del Spectrum

- La pantalla de carga tiene la forma de la del Spectrum, y el programa la traduce (0x8624 de `pantal.asm`).
- Los colores de los dibujos están guardados como en el Spectrum (0x8941). El bit del brillo no se usa para pintar: dice si algo es pared (0x944F).
- El azul de aquellos colores sale aquí verde (0x8954).

La cinta no dice que el juego venga de allí; es lo que indican estas cosas.
