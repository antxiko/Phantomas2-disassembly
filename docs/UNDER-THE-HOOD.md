# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `phantomas2.tsx` (45,536 bytes, sha1 `c83a5e0a101d1494854e083dc4a1346447021edb`):

    make              # trace, listings, the tape put together byte by byte and checks
    make test         # the tests of the listing and of the game (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make web          # the pages, with Jekyll

`make verify` reassembles the four listings, puts the tape back together with them and compares all of it with the original.

## The figures

| | |
|---|---|
| bytes in the three files | 44,845 |
| of which, code | 7,997 |
| and data, all named | 36,848 |
| unidentified bytes | 0 |
| instructions | 4,016 |
| commented instructions | 2,004 (49.9%) |
| routines and labels | 405 |

The rules of the game are also written out separately (`tools/reglas.c`). In the whole game, 15,135 passes, ours and the game's agree on everything: position, strength, lives, windows and pockets.

The pace comes from counting cycles on our emulator, at 50 Hz: it has not been compared with an MSX.

## The tape

| File | Addresses | What it is |
|---|---|---|
| `phant2` | text | four lines of BASIC that load the others |
| `pantal` | 0x8598-0xA300 | the loading screen |
| `mapa` | 0x8598-0xC1F2 | the screens and the drawings, and the program that takes them to 0x4000 |
| `juego` | 0x8598-0xDB00 | the game |

All three load in the same place, one on top of another. The listing `mapa.asm` is the program that copies, and `datos.asm`, what is copied, where it is used.

## One pass of the game

The loop is at 0x9C15. It moves the enemies, what falls, the darts, the lifts, the rays, the fires, the bolts and Phantomas, some nine times a second.

The wait is worked out on each screen (0x9BE5): the more things there are, the less it waits, so that they all run at the same speed.

| | |
|---|---|
| `vuelta` (0x9C15) | one pass |
| `mueve_enemigos` (0x9F46) | the enemies |
| `mueve_lo_que_cae` (0xA150) | what falls |
| `mueve_dardos` (0xA067) | the darts |
| `mueve_ascensores` (0xA220) | the lifts |
| `mueve_rayos` (0xA330) | the rays |
| `mueve_fuegos` (0xA40A) | the fires |
| `cerrojos_y_objetos` (0x8C54) | bolts and objects |
| `tira` (0x9387) | a strip of wall |
| `combate` (0xA5B0) | the fight |
| `final` (0xA945) | the ending |
| `suena` (0xAB03) | the sound effects |

## The memory

| Area | What is there |
|---|---|
| 0x4000-0x6625 | the 95 screens |
| 0x6626-0x7BCF | the drawings that move |
| 0x7E00 | the collision map of the screen |
| 0x8598-0xABE6 | the program |
| 0xABE7-0xD16B | the fixed drawings |
| 0xD16C | the letters |

The game **writes over its own screens** as it is played: it notes on them what has been taken and where each lift has got to. On starting another game it goes over them all (0x9252).

## Traces of the Spectrum

- The loading screen has the shape of the Spectrum's, and the program translates it (0x8624 in `pantal.asm`).
- The colours of the drawings are stored as on the Spectrum (0x8941). The brightness bit is not used for painting: it says whether something is a wall (0x944F).
- The blue of those colours comes out green here (0x8954).

The tape does not say that the game comes from there; it is what these things point to.
