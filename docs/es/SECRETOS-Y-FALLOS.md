# Secretos y fallos

Encontrados leyendo el listado y comprobados ejecutando el juego, salvo donde se dice.

## El truco para ir a cualquier pantalla

![el truco](../imagenes/truco.gif)

1. En la presentación, dejar apretadas **H, E y D** y pulsar el fuego para empezar (0x88E2).
2. Durante la partida, pulsar el fuego: abajo salen la columna y la fila.
3. Elegir con los cursores y pulsar el fuego otra vez.

Y si en el paso 3 se pulsa **STOP**, se va directo al combate con Drácula, sin haber cogido nada (0x9DA3).

## Lo que se hereda de la partida anterior

Al empezar una partida, el juego vacía los bolsillos y cierra las ventanas, pero **se olvida de la cruz, la estaca y el martillo** (0x922A). Quien los cogió y perdió, en la partida siguiente ya los tiene, aunque no salgan en el marcador: le basta con las seis ventanas. (Al probarlo, las ventanas las hemos puesto abiertas a mano.)

## Los rayos queman más de lo que se ve

Los rayos tumbados quitan fuerza hasta **el doble de lejos** de donde se dibujan. Una rutina da el largo en trozos de cuatro puntos y la que mira si toca los cuenta como de ocho (0xA37F). Lo hemos medido en la pantalla (2,10).

## Una melodía que no suena

En 0xD4EE hay 66 parejas de números que tienen toda la pinta de ser una música: el primero siempre es 2, 4 u 8, y el segundo cae siempre en las siete notas de una escala mayor. No la lee nadie. Será la de otra versión del juego; eso es una suposición, y como la cinta no dice ni la velocidad ni el tono, no la hemos puesto a sonar.

## Dibujos

![el dibujo sin usar](../imagenes/dibujo_sin_uso.png)

*Un dibujo que no sale en ninguna pantalla (0xC3A6).*

La planta de espinas tiene ocho dibujos, y el quinto no se parece a los demás: da un salto cada vez que lo enseña. Está igual en la edición inglesa. Que sea un error es una suposición.

![la planta de espinas](../imagenes/0f_espina.png)

## Restos

Detrás de los textos quedan trozos de otra versión: `R` y `STOP` en la presentación (0x8858), y `ROE` en el final (0xAA0E). Y hay tres rutinas que no llama nadie (0x85E3, 0x8661 y 0x8670).

## La copia que arranca en más ordenadores

Circula otra copia de esta cinta en la que un fichero entero parece distinto. **Es el mismo juego**: ni las pantallas, ni los dibujos, ni las reglas cambian en un byte. Lo que cambia es el programa que lo coloca en la memoria.

El original da por hecho que toda la memoria del ordenador está en la misma ranura (0x85B4 de `mapa.asm`). La otra copia **la busca** ranura por ranura, y por eso debería arrancar en más modelos. Quién hizo el arreglo no lo dice. Las dos dan la misma partida, vuelta a vuelta, en el emulador; que la otra arranque en más ordenadores lo hemos leído, no probado.
