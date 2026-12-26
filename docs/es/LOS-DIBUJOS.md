# Los dibujos

Dibujados con los bytes de la cinta (`tools/pantalla.py`) y comparados con el juego ejecutado: la pantalla de carga, la presentación, el marcador, el final y las 95 pantallas salen iguales, punto por punto.

![Phantomas](../imagenes/phantomas.png)

*Los diez dibujos de Phantomas (0x6626 de `datos.asm`).*

![la primera pantalla](../imagenes/partida.png)

*La primera pantalla con su marcador.*

![los objetos](../imagenes/objetos.gif)

*Los objetos y los cerrojos cambian de color sin parar, ocho colores seguidos (0x8953). Uno es negro sobre negro: por eso parpadean.*

![los ascensores](../imagenes/ascensores.gif)

*Los ascensores. Cada uno sigue por donde se quedó, aunque se salga de la pantalla.*

Los muros no se ven repetidos porque no lo son: cada pantalla es una lista de tiras, y cada tira **va cambiando de dibujo** entre varios parecidos (0x9387). Una pantalla entera ocupa entre 31 y 179 bytes.
