# El juego

![la pantalla de carga](../imagenes/carga.png)

*La pantalla de carga (0x8800 de `pantal.asm`).*

Phantomas entra en un castillo de 95 pantallas para acabar con el conde Drácula. El conde está en su ataúd, en lo más alto de la torre, y para poder abrirlo hay que haber hecho antes **nueve cosas**: abrir las seis ventanas del castillo y encontrar la cruz, la estaca y el martillo.

![empieza la partida](../imagenes/empieza.gif)

*El principio, jugado con las teclas.*

## Los mandos

| | Teclado | Joystick |
|---|---|---|
| Andar | izquierda y derecha | izquierda y derecha |
| Salto largo | **arriba** | arriba |
| Salto corto | **abajo** | abajo |
| Fuego | espacio | botón |
| Abandonar | ESC | |
| Pausa | STOP, y se sigue con el fuego | |

En el aire Phantomas **avanza solo** hacia donde mira. Para frenarlo hay que pulsar hacia el otro lado (0x9F04). El fuego no sirve para nada hasta el combate del final.

![la presentación](../imagenes/presentacion.png)

## La fuerza y las vidas

- Cada enemigo, dardo, rayo o fuego quita un punto de fuerza **mientras se le está tocando**. La barra tiene 88.
- Se empieza **sin ninguna vida de reserva** (0x9240).
- La comida da 80 puntos. Lo que sobra al llenarse la barra se convierte en una vida (0x8E7A). Hay 57 comidas, y con nueve vidas ya no se puede comer más.
- Lo que se desprende del techo no quita fuerza: cuesta **una vida entera**.
- Caer al foso de la entrada acaba la partida, se tengan las vidas que se tengan (0xA506).

![comer](../imagenes/comida.gif)

*Comer.*

![aplastado](../imagenes/aplastado.gif)

*Lo que cae del techo.*

![el foso](../imagenes/foso.gif)

*El foso, con su coche.*

| Se come | No se come |
|---|---|
| ![comida](../imagenes/comida_04.png) ![comida](../imagenes/comida_08.png) ![comida](../imagenes/comida_0e.png) ![comida](../imagenes/comida_1c.png) ![comida](../imagenes/comida_24.png) | ![veneno](../imagenes/veneno_06.png) ![veneno](../imagenes/veneno_28.png) |

*El veneno quita fuerza y no se gasta. El segundo se parece mucho a un bloque de adorno.*

## Las ventanas

![una ventana](../imagenes/ventana.gif)

![cerrojos](../imagenes/cerrojos.gif)

Cada ventana se abre tocando todos sus cerrojos, dos o tres, que están repartidos por la misma pantalla.

| | |
|---|---|
| ![cerrada](../imagenes/ventana_cerrada.png) cerrada | ![abierta](../imagenes/ventana_abierta.png) abierta |
| ![cerrojo de la izquierda](../imagenes/cerrojo_pared_izquierda.png) ![cerrojo de la derecha](../imagenes/cerrojo_pared_derecha.png) | ![cerrojo del techo](../imagenes/cerrojo_techo.png) los cerrojos, encendidos y apagados |

## Las llaves

| Se coge | Está en | Se usa en | Qué abre |
|---|---|---|---|
| ![destello](../imagenes/destello.png) destello | (0,8) | ![su sitio](../imagenes/sitio_del_destello.png) (1,8) | la entrada al castillo |
| ![llave cuadrada](../imagenes/llave_cuadrada.png) llave cuadrada | (6,5) | ![cerradura](../imagenes/cerradura_cuadrada.png) (2,7) | la torre izquierda |
| ![llave triangular](../imagenes/llave_triangular.png) llave triangular | (1,4) | ![cerradura](../imagenes/cerradura_triangular.png) (5,3) | el techo |
| ![pieza](../imagenes/pieza.png) pieza partida | (5,2) | ![hueco](../imagenes/hueco_de_la_pieza.png) (2,9) | la bajada a las cuevas |
| ![llave redonda](../imagenes/llave_redonda.png) llave redonda | (5,5) | ![cerradura](../imagenes/cerradura_redonda.png) (4,8) | el paso a la (5,8) |
| ![ladrillo](../imagenes/ladrillo.png) ladrillo | (7,12) | ![hueco](../imagenes/hueco_del_ladrillo.png) (8,13) | la gran cueva |
| ![llave de cruz](../imagenes/llave_de_cruz.png) llave de cruz | (12,10) | ![cerradura](../imagenes/cerradura_de_cruz.png) (4,3) | el techo, hacia el ataúd |

Los números son la columna y la fila en [el mapa](EL-CASTILLO.html).

![una llave](../imagenes/llave_cuadrada.gif)

![una cerradura](../imagenes/cerradura_y_muro.gif)

*Coger la llave cuadrada, y abrir con ella un muro.*

![el martillo](../imagenes/martillo.png) ![la estaca](../imagenes/estaca.png) ![la cruz](../imagenes/cruz.png)

*El martillo, la estaca y la cruz.*

**Solo caben tres cosas.** Y esas tres no se sueltan nunca, así que cada una quita un hueco para el resto de la partida: conviene dejarlas para el final.

![coger la cruz](../imagenes/cruz.gif)

## La moto

![la rueda](../imagenes/rueda.png) ![la moto](../imagenes/moto.png)

En la cueva de la derecha hay una moto sin rueda. Con la rueda puesta hay que pulsar derecha e izquierda alternando, muy deprisa: si la marca llega arriba, Phantomas cruza volando; si llega a cero, se acaba la partida (0x90E3).

![la moto arranca](../imagenes/moto.gif)

![la moto no arranca](../imagenes/moto_falla.gif)

## El combate

![el ataúd](../imagenes/ataud.png)

![el combate](../imagenes/combate.gif)

![el conde](../imagenes/conde.png)

*Drácula es una estrella que persigue a Phantomas. Al décimo acierto se vuelve corazón, y al dieciséis, muere (0xA821).*

Aquí **las vidas no cuentan**: se empieza con 64 puntos de fuerza, y si se acaban, se acabó (0xA648).

![el final](../imagenes/final.gif)

![la pantalla del final](../imagenes/final.png)

Las escenas de esta web están jugadas en nuestro emulador. En las pantallas sueltas hemos **colocado a Phantomas** escribiendo su sitio en la memoria; en la del aplastado le hemos dado una vida, y en la de la moto que no arranca, la rueda.
