# The game

![the loading screen](imagenes/carga.png)

*The loading screen (0x8800 in `pantal.asm`).*

Phantomas enters a castle of 95 screens to do away with Count Dracula. The count is in his coffin, at the very top of the tower, and to be able to open it **nine things** have to be done first: opening the castle's six windows and finding the cross, the stake and the hammer.

![the game begins](imagenes/empieza.gif)

*The beginning, played with the keys.*

## The controls

| | Keyboard | Joystick |
|---|---|---|
| Walk | left and right | left and right |
| Long jump | **up** | up |
| Short jump | **down** | down |
| Fire | space | button |
| Quit | ESC | |
| Pause | STOP, and fire to resume | |

In the air Phantomas **keeps moving by himself** the way he is facing. To slow him down you have to press the other way (0x9F04). Fire is good for nothing until the fight at the end.

![the title screen](imagenes/presentacion.png)

## Strength and lives

- Each enemy, dart, ray or fire takes one point of strength **for as long as you touch it**. The bar holds 88.
- You start **with no lives in reserve** (0x9240).
- Food gives 80 points. What is left over once the bar is full becomes a life (0x8E7A). There are 57 pieces of food, and with nine lives you can eat no more.
- What comes loose from the ceiling does not take strength: it costs **a whole life**.
- Falling into the moat at the entrance ends the game, however many lives you have (0xA506).

![eating](imagenes/comida.gif)

*Eating.*

![crushed](imagenes/aplastado.gif)

*What falls from the ceiling.*

![the moat](imagenes/foso.gif)

*The moat, with its car.*

| To eat | Not to eat |
|---|---|
| ![food](imagenes/comida_04.png) ![food](imagenes/comida_08.png) ![food](imagenes/comida_0e.png) ![food](imagenes/comida_1c.png) ![food](imagenes/comida_24.png) | ![poison](imagenes/veneno_06.png) ![poison](imagenes/veneno_28.png) |

*Poison takes strength and never runs out. The last one looks very much like an ornamental block.*

## The windows

![a window](imagenes/ventana.gif)

![bolts](imagenes/cerrojos.gif)

Each window opens by touching all its bolts, two or three, spread over the same screen.

| | |
|---|---|
| ![closed](imagenes/ventana_cerrada.png) closed | ![open](imagenes/ventana_abierta.png) open |
| ![left bolt](imagenes/cerrojo_pared_izquierda.png) ![right bolt](imagenes/cerrojo_pared_derecha.png) | ![ceiling bolt](imagenes/cerrojo_techo.png) the bolts, on and off |

## The keys

| You take | It is at | It is used at | What it opens |
|---|---|---|---|
| ![sparkle](imagenes/destello.png) sparkle | (0,8) | ![its place](imagenes/sitio_del_destello.png) (1,8) | the entrance to the castle |
| ![square key](imagenes/llave_cuadrada.png) square key | (6,5) | ![lock](imagenes/cerradura_cuadrada.png) (2,7) | the left tower |
| ![triangular key](imagenes/llave_triangular.png) triangular key | (1,4) | ![lock](imagenes/cerradura_triangular.png) (5,3) | the ceiling |
| ![piece](imagenes/pieza.png) broken piece | (5,2) | ![hole](imagenes/hueco_de_la_pieza.png) (2,9) | the way down to the caves |
| ![round key](imagenes/llave_redonda.png) round key | (5,5) | ![lock](imagenes/cerradura_redonda.png) (4,8) | the way to (5,8) |
| ![brick](imagenes/ladrillo.png) brick | (7,12) | ![hole](imagenes/hueco_del_ladrillo.png) (8,13) | the great cave |
| ![cross key](imagenes/llave_de_cruz.png) cross key | (12,10) | ![lock](imagenes/cerradura_de_cruz.png) (4,3) | the ceiling, towards the coffin |

The numbers are the column and the row on [the map](THE-CASTLE.html).

![a key](imagenes/llave_cuadrada.gif)

![a lock](imagenes/cerradura_y_muro.gif)

*Taking the square key, and opening a wall with it.*

![the hammer](imagenes/martillo.png) ![the stake](imagenes/estaca.png) ![the cross](imagenes/cruz.png)

*The hammer, the stake and the cross.*

**You can only carry three things.** And those three are never let go, so each one takes away a place for the rest of the game: better leave them for the end.

![taking the cross](imagenes/cruz.gif)

## The motorbike

![the wheel](imagenes/rueda.png) ![the motorbike](imagenes/moto.png)

In the cave on the right there is a motorbike without a wheel. Once the wheel is on, you have to press right and left in turn, very fast: if the marker reaches the top, Phantomas flies across; if it reaches zero, the game is over (0x90E3).

![the motorbike starts](imagenes/moto.gif)

![the motorbike does not start](imagenes/moto_falla.gif)

## The fight

![the coffin](imagenes/ataud.png)

![the fight](imagenes/combate.gif)

![the count](imagenes/conde.png)

*Dracula is a star that chases Phantomas. At the tenth hit he turns into a heart, and at the sixteenth he dies (0xA821).*

Here **lives do not count**: you start with 64 points of strength, and if they run out, that is that (0xA648).

![the ending](imagenes/final.gif)

![the final screen](imagenes/final.png)

The scenes on this site are played on our emulator. On the separate screens we **placed Phantomas** by writing his position into memory; in the crushing one we gave him a life, and in the one where the motorbike fails, the wheel.
