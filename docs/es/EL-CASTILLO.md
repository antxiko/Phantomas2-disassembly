# El castillo

[![el mapa](../imagenes/mapa_peq.png)](../imagenes/mapa.png)

*Las 95 pantallas en su sitio; al pinchar, a su tamaño. Las barras son los pasos: verdes, abiertos desde el principio; naranjas, los que abre una cerradura.*

El mapa lo hemos montado nosotros con los datos del juego (0x4000 de `datos.asm`). Cada pantalla se nombra por su columna y su fila: la partida empieza en la (0,8) y el ataúd está en la (4,0).

## El camino

[![el recorrido](../imagenes/recorrido_peq.png)](../imagenes/recorrido.png)

*El camino de la partida entera, con sus 26 paradas.*

**1** El destello. **2** Su sitio. **3** La llave cuadrada. **4** Su cerradura. **5** La llave triangular. **6** Su cerradura. **7** Ventana. **8** La pieza. **9** Ventana. **10** La llave redonda. **11, 12 y 13** Ventanas. **14** La cerradura redonda. **15** El hueco de la pieza. **16** La estaca. **17** La rueda. **18** El ladrillo. **19** Su hueco. **20** La moto. **21** La llave de cruz. **22** El martillo. **23** La cerradura de cruz. **24** La última ventana. **25** La cruz. **26** El ataúd.

![la partida entera](../imagenes/solucion_rapida.gif)

*La partida entera, **acelerada**: 27 minutos en minuto y medio.*

No la ha jugado una persona. El camino lo ha buscado un programa con las reglas sacadas del listado (`tools/camino.py`), y luego se ha jugado en el emulador con las teclas, sin tocar la memoria. Acaba con siete vidas. No es la más corta posible. Las teclas están en `tools/solucion.json`.

## Pantalla a pantalla

|  |  |  |
|---|---|---|
| **(4,0)** el ataúd <img src="../imagenes/pantalla_04_00.png" width="256" alt="(4,0)"> | **(4,1)** <img src="../imagenes/pantalla_04_01.png" width="256" alt="(4,1)"> | **(4,2)** ventana <img src="../imagenes/pantalla_04_02.png" width="256" alt="(4,2)"> |
| **(5,2)** la pieza <img src="../imagenes/pantalla_05_02.png" width="256" alt="(5,2)"> | **(2,3)** la cruz <img src="../imagenes/pantalla_02_03.png" width="256" alt="(2,3)"> | **(4,3)** cerradura de cruz <img src="../imagenes/pantalla_04_03.png" width="256" alt="(4,3)"> |
| **(5,3)** cerradura triangular; ventana <img src="../imagenes/pantalla_05_03.png" width="256" alt="(5,3)"> | **(1,4)** llave triangular <img src="../imagenes/pantalla_01_04.png" width="256" alt="(1,4)"> | **(2,4)** ventana <img src="../imagenes/pantalla_02_04.png" width="256" alt="(2,4)"> |
| **(3,4)** <img src="../imagenes/pantalla_03_04.png" width="256" alt="(3,4)"> | **(4,4)** ventana <img src="../imagenes/pantalla_04_04.png" width="256" alt="(4,4)"> | **(5,4)** <img src="../imagenes/pantalla_05_04.png" width="256" alt="(5,4)"> |
| **(1,5)** <img src="../imagenes/pantalla_01_05.png" width="256" alt="(1,5)"> | **(2,5)** <img src="../imagenes/pantalla_02_05.png" width="256" alt="(2,5)"> | **(3,5)** <img src="../imagenes/pantalla_03_05.png" width="256" alt="(3,5)"> |
| **(4,5)** <img src="../imagenes/pantalla_04_05.png" width="256" alt="(4,5)"> | **(5,5)** llave redonda <img src="../imagenes/pantalla_05_05.png" width="256" alt="(5,5)"> | **(6,5)** llave cuadrada <img src="../imagenes/pantalla_06_05.png" width="256" alt="(6,5)"> |
| **(1,6)** <img src="../imagenes/pantalla_01_06.png" width="256" alt="(1,6)"> | **(2,6)** <img src="../imagenes/pantalla_02_06.png" width="256" alt="(2,6)"> | **(3,6)** <img src="../imagenes/pantalla_03_06.png" width="256" alt="(3,6)"> |
| **(4,6)** <img src="../imagenes/pantalla_04_06.png" width="256" alt="(4,6)"> | **(5,6)** <img src="../imagenes/pantalla_05_06.png" width="256" alt="(5,6)"> | **(6,6)** ventana <img src="../imagenes/pantalla_06_06.png" width="256" alt="(6,6)"> |
| **(1,7)** <img src="../imagenes/pantalla_01_07.png" width="256" alt="(1,7)"> | **(2,7)** cerradura cuadrada <img src="../imagenes/pantalla_02_07.png" width="256" alt="(2,7)"> | **(3,7)** <img src="../imagenes/pantalla_03_07.png" width="256" alt="(3,7)"> |
| **(4,7)** <img src="../imagenes/pantalla_04_07.png" width="256" alt="(4,7)"> | **(5,7)** <img src="../imagenes/pantalla_05_07.png" width="256" alt="(5,7)"> | **(6,7)** ventana <img src="../imagenes/pantalla_06_07.png" width="256" alt="(6,7)"> |
| **(0,8)** empieza aquí; el destello <img src="../imagenes/pantalla_00_08.png" width="256" alt="(0,8)"> | **(1,8)** el sitio del destello <img src="../imagenes/pantalla_01_08.png" width="256" alt="(1,8)"> | **(2,8)** <img src="../imagenes/pantalla_02_08.png" width="256" alt="(2,8)"> |
| **(3,8)** <img src="../imagenes/pantalla_03_08.png" width="256" alt="(3,8)"> | **(4,8)** cerradura redonda <img src="../imagenes/pantalla_04_08.png" width="256" alt="(4,8)"> | **(5,8)** <img src="../imagenes/pantalla_05_08.png" width="256" alt="(5,8)"> |
| **(0,9)** el foso <img src="../imagenes/pantalla_00_09.png" width="256" alt="(0,9)"> | **(1,9)** el foso <img src="../imagenes/pantalla_01_09.png" width="256" alt="(1,9)"> | **(2,9)** el hueco de la pieza <img src="../imagenes/pantalla_02_09.png" width="256" alt="(2,9)"> |
| **(3,9)** <img src="../imagenes/pantalla_03_09.png" width="256" alt="(3,9)"> | **(4,9)** <img src="../imagenes/pantalla_04_09.png" width="256" alt="(4,9)"> | **(5,9)** <img src="../imagenes/pantalla_05_09.png" width="256" alt="(5,9)"> |
| **(2,10)** <img src="../imagenes/pantalla_02_10.png" width="256" alt="(2,10)"> | **(3,10)** <img src="../imagenes/pantalla_03_10.png" width="256" alt="(3,10)"> | **(4,10)** <img src="../imagenes/pantalla_04_10.png" width="256" alt="(4,10)"> |
| **(5,10)** <img src="../imagenes/pantalla_05_10.png" width="256" alt="(5,10)"> | **(6,10)** <img src="../imagenes/pantalla_06_10.png" width="256" alt="(6,10)"> | **(7,10)** <img src="../imagenes/pantalla_07_10.png" width="256" alt="(7,10)"> |
| **(9,10)** <img src="../imagenes/pantalla_09_10.png" width="256" alt="(9,10)"> | **(10,10)** <img src="../imagenes/pantalla_10_10.png" width="256" alt="(10,10)"> | **(11,10)** <img src="../imagenes/pantalla_11_10.png" width="256" alt="(11,10)"> |
| **(12,10)** la moto y la llave de cruz <img src="../imagenes/pantalla_12_10.png" width="256" alt="(12,10)"> | **(2,11)** <img src="../imagenes/pantalla_02_11.png" width="256" alt="(2,11)"> | **(3,11)** la rueda <img src="../imagenes/pantalla_03_11.png" width="256" alt="(3,11)"> |
| **(4,11)** <img src="../imagenes/pantalla_04_11.png" width="256" alt="(4,11)"> | **(5,11)** <img src="../imagenes/pantalla_05_11.png" width="256" alt="(5,11)"> | **(6,11)** <img src="../imagenes/pantalla_06_11.png" width="256" alt="(6,11)"> |
| **(7,11)** <img src="../imagenes/pantalla_07_11.png" width="256" alt="(7,11)"> | **(9,11)** <img src="../imagenes/pantalla_09_11.png" width="256" alt="(9,11)"> | **(10,11)** <img src="../imagenes/pantalla_10_11.png" width="256" alt="(10,11)"> |
| **(11,11)** <img src="../imagenes/pantalla_11_11.png" width="256" alt="(11,11)"> | **(12,11)** <img src="../imagenes/pantalla_12_11.png" width="256" alt="(12,11)"> | **(2,12)** <img src="../imagenes/pantalla_02_12.png" width="256" alt="(2,12)"> |
| **(3,12)** <img src="../imagenes/pantalla_03_12.png" width="256" alt="(3,12)"> | **(4,12)** <img src="../imagenes/pantalla_04_12.png" width="256" alt="(4,12)"> | **(5,12)** <img src="../imagenes/pantalla_05_12.png" width="256" alt="(5,12)"> |
| **(6,12)** <img src="../imagenes/pantalla_06_12.png" width="256" alt="(6,12)"> | **(7,12)** el ladrillo <img src="../imagenes/pantalla_07_12.png" width="256" alt="(7,12)"> | **(9,12)** <img src="../imagenes/pantalla_09_12.png" width="256" alt="(9,12)"> |
| **(10,12)** <img src="../imagenes/pantalla_10_12.png" width="256" alt="(10,12)"> | **(11,12)** <img src="../imagenes/pantalla_11_12.png" width="256" alt="(11,12)"> | **(12,12)** <img src="../imagenes/pantalla_12_12.png" width="256" alt="(12,12)"> |
| **(2,13)** la estaca <img src="../imagenes/pantalla_02_13.png" width="256" alt="(2,13)"> | **(3,13)** <img src="../imagenes/pantalla_03_13.png" width="256" alt="(3,13)"> | **(4,13)** <img src="../imagenes/pantalla_04_13.png" width="256" alt="(4,13)"> |
| **(5,13)** <img src="../imagenes/pantalla_05_13.png" width="256" alt="(5,13)"> | **(6,13)** <img src="../imagenes/pantalla_06_13.png" width="256" alt="(6,13)"> | **(7,13)** <img src="../imagenes/pantalla_07_13.png" width="256" alt="(7,13)"> |
| **(8,13)** el hueco del ladrillo <img src="../imagenes/pantalla_08_13.png" width="256" alt="(8,13)"> | **(9,13)** <img src="../imagenes/pantalla_09_13.png" width="256" alt="(9,13)"> | **(10,13)** <img src="../imagenes/pantalla_10_13.png" width="256" alt="(10,13)"> |
| **(11,13)** <img src="../imagenes/pantalla_11_13.png" width="256" alt="(11,13)"> | **(12,13)** <img src="../imagenes/pantalla_12_13.png" width="256" alt="(12,13)"> | **(2,14)** <img src="../imagenes/pantalla_02_14.png" width="256" alt="(2,14)"> |
| **(3,14)** <img src="../imagenes/pantalla_03_14.png" width="256" alt="(3,14)"> | **(4,14)** <img src="../imagenes/pantalla_04_14.png" width="256" alt="(4,14)"> | **(5,14)** <img src="../imagenes/pantalla_05_14.png" width="256" alt="(5,14)"> |
| **(6,14)** <img src="../imagenes/pantalla_06_14.png" width="256" alt="(6,14)"> | **(7,14)** el martillo <img src="../imagenes/pantalla_07_14.png" width="256" alt="(7,14)"> | **(2,15)** <img src="../imagenes/pantalla_02_15.png" width="256" alt="(2,15)"> |
| **(3,15)** <img src="../imagenes/pantalla_03_15.png" width="256" alt="(3,15)"> | **(4,15)** <img src="../imagenes/pantalla_04_15.png" width="256" alt="(4,15)"> | **(5,15)** <img src="../imagenes/pantalla_05_15.png" width="256" alt="(5,15)"> |
| **(6,15)** <img src="../imagenes/pantalla_06_15.png" width="256" alt="(6,15)"> | **(7,15)** <img src="../imagenes/pantalla_07_15.png" width="256" alt="(7,15)"> |  |
