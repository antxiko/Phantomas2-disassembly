# The pictures

Drawn from the tape's bytes (`tools/pantalla.py`) and compared with the running game: the loading screen, the title screen, the panel, the ending and the 95 screens come out identical, dot by dot.

![Phantomas](imagenes/phantomas.png)

*The ten drawings of Phantomas (0x6626 in `datos.asm`).*

![the first screen](imagenes/partida.png)

*The first screen with its panel.*

![the objects](imagenes/objetos.gif)

*The objects and bolts change colour all the time, eight colours in a row (0x8953). One of them is black on black: that is why they flicker.*

![the lifts](imagenes/ascensores.gif)

*The lifts. Each one carries on from where it was, even if you leave the screen.*

The walls do not look repeated because they are not: each screen is a list of strips, and each strip **keeps changing drawing** among several similar ones (0x9387). A whole screen takes between 31 and 179 bytes.
