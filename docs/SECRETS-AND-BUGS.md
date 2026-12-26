# Secrets and bugs

Found by reading the listing and checked by running the game, except where stated.

## The cheat to go to any screen

![the cheat](imagenes/truco.gif)

1. On the title screen, hold down **H, E and D** and press fire to start (0x88E2).
2. During the game, press fire: the column and the row appear below.
3. Choose with the cursors and press fire again.

And if at step 3 you press **STOP**, you go straight to the fight with Dracula, without having taken anything (0x9DA3).

## What is inherited from the previous game

On starting a game, the program empties the pockets and closes the windows, but **forgets the cross, the stake and the hammer** (0x922A). Whoever took them and lost already has them in the next game, even though the panel does not show them: the six windows are enough. (When testing it, we set the windows open by hand.)

## The rays burn further than they look

The lying rays take strength up to **twice as far** as they are drawn. One routine gives the length in pieces of four dots and the one that checks the contact counts them as eight (0xA37F). We measured it on screen (2,10).

## A tune that never plays

At 0xD4EE there are 66 pairs of numbers that look very much like music: the first is always 2, 4 or 8, and the second always falls on the seven notes of a major scale. Nobody reads it. It is probably from another version of the game; that is a guess, and as the tape gives neither the speed nor the pitch, we have not made it play.

## Drawings

![the unused drawing](imagenes/dibujo_sin_uso.png)

*A drawing that appears on no screen (0xC3A6).*

The thorny plant has eight drawings, and the fifth looks nothing like the others: it jumps every time it is shown. It is the same in the English edition. That it is a mistake is a guess.

![the thorny plant](imagenes/0f_espina.png)

## Leftovers

After the texts there are scraps of another version: `R` and `STOP` on the title screen (0x8858), and `ROE` at the ending (0xAA0E). And there are three routines nobody calls (0x85E3, 0x8661 and 0x8670).

## The copy that starts on more computers

There is another copy of this tape around in which one whole file looks different. **It is the same game**: neither the screens, nor the drawings, nor the rules change by one byte. What changes is the program that puts it in memory.

The original takes it for granted that all the computer's memory is in the same slot (0x85B4 in `mapa.asm`). The other copy **looks for it** slot by slot, and so it should start on more models. It does not say who made the fix. Both give the same game, pass by pass, on the emulator; that the other starts on more computers we have read, not tested.
