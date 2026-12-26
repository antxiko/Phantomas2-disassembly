; ==========================================================================
; PHANTOMAS 2 - MSX - el juego (fichero juego)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08598


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l85e5h:	equ 0x085e5

; ======================================================================
; CODIGO 0x8598..0x85e6  (78 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; EL JUEGO. El BLOAD ,R entra aqui.
;
; Phantomas recorre un castillo de 95 pantallas (0x4000, que dejo ahi el fichero "mapa") y tiene que quitarle el sitio al conde
; Dracula: abrir las seis ventanas y llevar la cruz, el martillo y la estaca al ataud de la torre (0x8F0E).
;
; Coordenadas: X va en pasos de 4 pixeles (0 a 60) y la Y es una altura, 0xB0 menos la linea de la pantalla: 0xB0 es arriba del todo.
; Las pantallas ocupan las 16 filas de arriba (alturas 0xB0 a 0x38).
;
; El color de cada dibujo lleva la forma del Spectrum: los tres bits bajos son la tinta (0x8953 los pasa a colores del MSX) y el bit 6,
; que alli es el brillo, dice si se puede pasar por delante (1) o es un obstaculo (0): lo mira 0x9440.
;
; Variables que no estan dentro de este fichero:
; 0x7E00-0x80FF mapa de choques: un byte por casilla de 8 x 8 (0x40 = obstaculo), 32 por fila
; 0x81B0-0x832F direccion en la VRAM de cada una de las 192 lineas de la pantalla (la escribe 0x8608)
; 0xFD9A gancho H.KEYI de la interrupcion   0xFD9C ranura de la RAM de la pagina 1 (la apunto el fichero "mapa")
; ----------------------------------------------------------------------
arranque:
	jp empieza		;8598   ; salta por encima de las rutinas: el programa empieza en 0x867A

; ----------------------------------------------------------------------
; Los mandos: junta el teclado y los dos joysticks en A y en 0x85E4. Bit 0 arriba, 1 abajo, 2 izquierda, 3 derecha, 4 fuego,
; 6 STOP, 7 ESC.
; ----------------------------------------------------------------------
lee_mandos:
	push hl			;859b
	push de			;859c
	push bc			;859d
	ld b,003h		;859e   ; tres mandos: el 0 es el teclado (cursores y espacio)
	ld c,000h		;85a0   ; en C se junta el disparo
L_85A2:
	ld a,b			;85a2   ; el mando, de 2 a 0
	dec a			;85a3   ; el mando es B - 1: 2, 1, 0
	push bc			;85a4
	call 000d8h		;85a5   ; BIOS GTTRIG - Returns current trigger status | GTTRIG: 0xFF si el boton esta pulsado
	pop bc			;85a8
	and 010h		;85a9   ; el disparo, en el bit 4
	or c			;85ab   ; lo suma a los disparos de los otros
	ld c,a			;85ac
	ld a,b			;85ad
	dec a			;85ae   ; el mando que toca
	push bc			;85af
	call 000d5h		;85b0   ; BIOS GTSTCK - Returns the joystick status | GTSTCK: direccion de 0 a 8
	pop bc			;85b3
	and a			;85b4   ; el centro?
	jr nz,L_85BD		;85b5   ; la primera que no sea 0 manda
	djnz L_85A2		;85b7   ; el mando siguiente
	xor a			;85b9   ; ninguna: solo el disparo
	or c			;85ba
	jr L_85C6		;85bb   ; sin direccion
L_85BD:
	ld e,a			;85bd   ; la direccion, a su combinacion de bits
	ld d,000h		;85be
	ld hl,l85e5h		;85c0   ; tabla desde 1 (la direccion 0 no llega aqui)
	add hl,de			;85c3
	ld a,(hl)			;85c4   ; los bits de esa direccion
	or c			;85c5   ; mas el disparo
L_85C6:
	push af			;85c6
	ld a,007h		;85c7   ; fila 7 del teclado: RET SEL BS STOP TAB ESC F5 F4
	call 00141h		;85c9   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT: un 0 es una tecla pulsada
	ld h,000h		;85cc
	bit 2,a		;85ce   ; bit 2: ESC
	jr nz,L_85D4		;85d0   ; no esta pulsada
	set 7,h		;85d2   ; ESC es el bit 7
L_85D4:
	bit 4,a		;85d4   ; bit 4: STOP
	jr nz,L_85DA		;85d6   ; no esta pulsada
	set 6,h		;85d8   ; STOP es el bit 6
L_85DA:
	pop af			;85da
	or h			;85db   ; junta direccion, disparo, STOP y ESC
	ld (085e4h),a		;85dc   ; lo guarda en el operando de 0x85E3
	pop bc			;85df
	pop de			;85e0
	pop hl			;85e1
	ret			;85e2   ; tambien los devuelve en A

; ----------------------------------------------------------------------
; Devolveria lo ultimo leido sin volver a mirar. No la llama nadie en el fichero.
; ----------------------------------------------------------------------
mandos_de_antes:
	ld a,000h		;85e3   ; el valor lo escribe 0x85DC
L_85E5:
	ret			;85e5

; ----------------------------------------------------------------------
; DATOS direcciones: Las ocho direcciones de GTSTCK (1 arriba y, girando a la
;   derecha, hasta 8) en los bits de los mandos
;   0x85e6..0x85ee  (8 bytes)
DATA_direcciones:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 85e6  ........

; ======================================================================
; CODIGO 0x85ee..0x876b  (381 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Borra la pantalla: patrones a cero y todo del color que venga en A.
; ----------------------------------------------------------------------
borra_pantalla:
	ld a,0f1h		;85ee   ; blanco sobre negro
	push af			;85f0   ; guarda el color
	call 00041h		;85f1   ; BIOS DISSCR - Inhibits the screen display | apaga la imagen
	ld hl,(0f3cbh)		;85f4   ; GRPCGP: los patrones
	ld bc,01800h		;85f7   ; 6144 bytes
	xor a			;85fa   ; todo a cero
	call 00056h		;85fb   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ld hl,(0f3c9h)		;85fe   ; GRPCOL: los colores
	ld bc,01800h		;8601   ; los 6144 de colores
	pop af			;8604   ; el color que venia en A
	jp 00056h		;8605   ; BIOS FILVRM - Fills VRAM with value | FILVRM, y vuelve

; ----------------------------------------------------------------------
; Prepara en 0x81B0 la direccion en la VRAM de cada linea de la pantalla.
; ----------------------------------------------------------------------
tabla_de_lineas:
	ld de,(0f3cbh)		;8608   ; GRPCGP
	ld hl,081b0h		;860c   ; donde va la tabla: 192 palabras
	ld b,018h		;860f   ; 24 filas de casillas
L_8611:
	push bc			;8611
	push de			;8612
	ld b,008h		;8613   ; de 8 lineas cada una
L_8615:
	ld (hl),e			;8615   ; guarda la direccion
	inc hl			;8616
	ld (hl),d			;8617   ; y su byte alto
	inc hl			;8618
	inc de			;8619   ; la linea siguiente de la misma casilla
	djnz L_8615		;861a   ; las ocho lineas
	pop de			;861c
	inc d			;861d   ; la fila siguiente: 256 bytes mas alla
	pop bc			;861e
	djnz L_8611		;861f   ; las 24 filas
	ret			;8621

; ----------------------------------------------------------------------
; El gancho de la interrupcion (H.KEYI): leer el estado del VDP la da por atendida, y toca avanzar los sonidos.
; ----------------------------------------------------------------------
interrupcion:
	call 0013eh		;8622   ; BIOS RDVDP - Reads VDP status register | RDVDP: quita la peticion
	call suena		;8625   ; los sonidos, un paso
	call 0013eh		;8628   ; BIOS RDVDP - Reads VDP status register | y otra vez, por si ha llegado otra mientras
	ret			;862b

; ----------------------------------------------------------------------
; Escribe la letra A en la fila D y la columna E, y avanza una columna.
; ----------------------------------------------------------------------
letra:
	push de			;862c
	sla e		;862d   ; la columna, por 8 pixeles
	sla e		;862f   ; por 4
	sla e		;8631
	call sube_letra		;8633   ; los ocho bytes
	pop de			;8636
	inc e			;8637   ; la siguiente columna
	ret			;8638

; ----------------------------------------------------------------------
; Sube a la VRAM los 8 bytes de la letra A. El juego de letras (0xD06C) lo escribe 0x889F cuando quiere otro.
; ----------------------------------------------------------------------
sube_letra:
	ld l,a			;8639   ; 8 bytes por letra
	ld h,000h		;863a
	add hl,hl			;863c
	add hl,hl			;863d
	add hl,hl			;863e
	ld bc,0d06ch		;863f   ; el operando se cambia para dibujar la cara de Phantomas en el marcador
	add hl,bc			;8642   ; donde empieza la letra
	ld bc,00008h		;8643   ; una casilla
	jp 0005ch		;8646   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM, y vuelve

; ----------------------------------------------------------------------
; Escribe el texto de HL en la fila D y la columna E. Acaba en un 0 o en una letra con el bit 7.
; ----------------------------------------------------------------------
texto:
	ld a,(hl)			;8649
	and 07fh		;864a   ; sin la marca de final
	ret z			;864c   ; un cero: se acabo
	push hl			;864d
	push de			;864e
	sla e		;864f
	sla e		;8651
	sla e		;8653
	call sube_letra		;8655   ; la escribe
	pop de			;8658
	inc e			;8659   ; una columna a la derecha
	pop hl			;865a
	bit 7,(hl)		;865b   ; con el bit 7 era la ultima
	ret nz			;865d
	inc hl			;865e
	jr texto		;865f   ; la letra siguiente

; ----------------------------------------------------------------------
; Quita la interrupcion del VDP (bit 5 del registro 1). No la llama nadie.
; ----------------------------------------------------------------------
apaga_interrupcion:
	ld a,(0f3e0h)		;8661   ; RG1SAV
	and 0dfh		;8664   ; sin el bit 5
	ld (0f3e0h),a		;8666   ; apunta el valor nuevo
escribe_r1:
	ld c,001h		;8669   ; registro 1
	ld b,a			;866b
	call 00047h		;866c   ; BIOS WRTVDP - Writes data in the VDP-register | WRTVDP
	ret			;866f

; ----------------------------------------------------------------------
; Y la contraria, que tampoco llama nadie.
; ----------------------------------------------------------------------
enciende_interrupcion:
	ld a,(0f3e0h)		;8670
	or 020h		;8673   ; con el bit 5
	ld (0f3e0h),a		;8675   ; apunta el valor nuevo
	jr escribe_r1		;8678

; ----------------------------------------------------------------------
; Empieza el programa.
; ----------------------------------------------------------------------
empieza:
	di			;867a
	ld sp,08597h		;867b   ; la pila, justo debajo del programa
	ld a,(0fd9ch)		;867e   ; la ranura de la RAM que dejo apuntada el fichero "mapa"
	ld hl,04000h		;8681   ; la pagina 1
	call 00024h		;8684   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: RAM en la pagina 1, donde estan las pantallas
	ld de,0d174h		;8687   ; el sitio de '!' en el juego de letras
	ld hl,0876bh		;868a   ; el simbolo del copyright
	ld bc,00008h		;868d   ; ocho bytes
	ldir		;8690   ; a partir de aqui, '!' es (C)
	call tabla_de_lineas		;8692   ; la tabla de 0x81B0

; ----------------------------------------------------------------------
; Se vuelve aqui al acabar cada partida y con ESC.
; ----------------------------------------------------------------------
presentacion:
	di			;8695
	ld sp,08597h		;8696   ; la pila, limpia
	call calla		;8699   ; calla los tres canales
	ld hl,0010fh		;869c   ; FORCLR = 15 y BAKCLR = 1: blanco sobre negro
	ld (0f3e9h),hl		;869f   ; las dos de una vez: 0x0F en FORCLR y 0x01 en BAKCLR
	ld a,001h		;86a2   ; BDRCLR = 1: borde negro
	ld (0f3ebh),a		;86a4
	call 00041h		;86a7   ; BIOS DISSCR - Inhibits the screen display | DISSCR
	call 00072h		;86aa   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | INIGRP: SCREEN 2
	ld a,(0f3e0h)		;86ad   ; sprites de 16 x 16
	or 002h		;86b0
	ld (0f3e0h),a		;86b2   ; RG1SAV; se notara con la siguiente orden que escriba el registro 1
	call 00069h		;86b5   ; BIOS CLRSPR - Initialises all sprites | CLRSPR
	call borra_pantalla		;86b8   ; todo negro
	xor a			;86bb   ; los dibujos se pondran tal cual, no invirtiendo (0x895C)
	ld (0895bh),a		;86bc
	ld hl,0d762h		;86bf   ; el dibujo "PHANTOMAS II"
	ld a,006h		;86c2   ; amarillo
	ld de,0b010h		;86c4   ; altura 0xB0, columna 0x10
	call dibuja		;86c7   ; lo pinta
	ld de,00807h		;86ca   ; fila 8, columna 7: las lineas de la presentacion
	ld hl,08773h		;86cd   ; "(C) DINAMIC 1987"
	call texto		;86d0
	ld de,00905h		;86d3
	ld hl,08782h		;86d6   ; "POR EMILIO SALGUEIRO"
	call texto		;86d9
	ld de,00b07h		;86dc
	ld hl,08797h		;86df   ; "CONTROL   TECLAS  CURSOR"
	call texto		;86e2
	ld de,00c11h		;86e5
	ld hl,087b0h		;86e8   ; "O CON JOYSTICK"
	call texto		;86eb
	ld de,00e05h		;86ee
	ld hl,087bfh		;86f1   ; "IZQUIERDA"
	call texto		;86f4
	ld de,00f07h		;86f7
	ld hl,087d5h		;86fa   ; "DERECHA"
	call texto		;86fd
	ld de,01003h		;8700
	ld hl,087e7h		;8703   ; "SALTO LARGO   ARRIBA"
	call texto		;8706
	ld de,01103h		;8709
	ld hl,087fch		;870c   ; "SALTO CORTO   ABAJO"
	call texto		;870f
	ld de,01209h		;8712
	ld hl,08810h		;8715   ; "FUEGO   ESPACIO/FUEGO"
	call texto		;8718
	ld de,01406h		;871b
	ld hl,08826h		;871e   ; "ABANDONO   ESCAPE"
	call texto		;8721
	ld de,01509h		;8724
	ld hl,08838h		;8727   ; "PAUSA   STOP"
	call texto		;872a
	ld de,01706h		;872d
	ld hl,08845h		;8730   ; "DISPARE PARA JUGAR"
	call texto		;8733
	ld de,01706h		;8736   ; estas dos cargas no sirven: detras hay tres nop donde Vampire, la edicion inglesa, tiene otro call a 0x8649
	ld hl,0876bh		;8739
	nop			;873c
	nop			;873d
	nop			;873e
	call 00044h		;873f   ; BIOS ENASCR - Displays the screen | ENASCR
	ld hl,interrupcion		;8742   ; pone el gancho de la interrupcion
	ld (0fd9bh),hl		;8745   ; a donde salta el gancho
	di			;8748
	call 0013eh		;8749   ; BIOS RDVDP - Reads VDP status register | quita la que hubiera pendiente
	ld a,0c3h		;874c   ; un jp delante de la direccion
	ld (0fd9ah),a		;874e   ; y desde aqui la interrupcion pasa por 0x8622
	ei			;8751
	call espera_disparo		;8752   ; espera el disparo
	jp partida_nueva		;8755   ; y a jugar

; ----------------------------------------------------------------------
; Espera a que pulsen y suelten el disparo.
; ----------------------------------------------------------------------
espera_disparo:
	call lee_mandos		;8758
	bit 4,a		;875b
	jr z,espera_disparo		;875d   ; no pulsan
	xor a			;875f   ; sonido 0
	call sonido		;8760   ; suena
L_8763:
	call lee_mandos		;8763   ; y a que lo suelten
	bit 4,a		;8766
	jr nz,L_8763		;8768   ; aun pulsan
	ret			;876a

; ----------------------------------------------------------------------
; DATOS copyright: El simbolo (C): 0x8687 lo copia en el sitio de '!' del
;   juego de letras
;   0x876b..0x8773  (8 bytes)
DATA_copyright:
	defb 03ch,042h,09dh,0a1h,0a1h,09dh,042h,03ch	; 876b  <B....B<

; ----------------------------------------------------------------------
; DATOS textos_presentacion: Los textos de la presentacion, cada uno acabado
;   en 0
;   0x8773..0x8858  (229 bytes)
DATA_textos_presentacion:
	defb 021h,020h,044h,049h,04eh,041h,04dh,049h,043h,020h,031h,039h,038h,037h,000h,050h	; 8773  ! DINAMIC 1987.P
	defb 04fh,052h,020h,045h,04dh,049h,04ch,049h,04fh,020h,053h,041h,04ch,047h,055h,045h	; 8783  OR EMILIO SALGUE
	defb 049h,052h,04fh,000h,043h,04fh,04eh,054h,052h,04fh,04ch,020h,020h,020h,054h,045h	; 8793  IRO.CONTROL   TE
	defb 043h,04ch,041h,053h,020h,020h,043h,055h,052h,053h,04fh,052h,000h,04fh,020h,043h	; 87a3  CLAS  CURSOR.O C
	defb 04fh,04eh,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,000h,049h,05ah,051h,055h	; 87b3  ON JOYSTICK.IZQU
	defb 049h,045h,052h,044h,041h,020h,020h,020h,049h,05ah,051h,055h,049h,045h,052h,044h	; 87c3  IERDA   IZQUIERD
	defb 041h,000h,044h,045h,052h,045h,043h,048h,041h,020h,020h,020h,044h,045h,052h,045h	; 87d3  A.DERECHA   DERE
	defb 043h,048h,041h,000h,053h,041h,04ch,054h,04fh,020h,04ch,041h,052h,047h,04fh,020h	; 87e3  CHA.SALTO LARGO 
	defb 020h,020h,041h,052h,052h,049h,042h,041h,000h,053h,041h,04ch,054h,04fh,020h,043h	; 87f3    ARRIBA.SALTO C
	defb 04fh,052h,054h,04fh,020h,020h,020h,041h,042h,041h,04ah,04fh,000h,046h,055h,045h	; 8803  ORTO   ABAJO.FUE
	defb 047h,04fh,020h,020h,020h,045h,053h,050h,041h,043h,049h,04fh,02fh,046h,055h,045h	; 8813  GO   ESPACIO/FUE
	defb 047h,04fh,000h,041h,042h,041h,04eh,044h,04fh,04eh,04fh,020h,020h,020h,045h,053h	; 8823  GO.ABANDONO   ES
	defb 043h,041h,050h,045h,000h,050h,041h,055h,053h,041h,020h,020h,020h,053h,054h,04fh	; 8833  CAPE.PAUSA   STO
	defb 050h,000h,044h,049h,053h,050h,041h,052h,045h,020h,050h,041h,052h,041h,020h,04ah	; 8843  P.DISPARE PARA J
	defb 055h,047h,041h,052h,000h	; 8853

; ----------------------------------------------------------------------
; DATOS resto_textos: "R", un 0, "     STOP" y otro 0: restos de otra version
;   de los textos. No los usa ninguna instruccion
;   0x8858..0x8864  (12 bytes)
DATA_resto_textos:
	defb 052h,000h,020h,020h,020h,020h,020h,053h,054h,04fh,050h,000h	; 8858  R.     STOP.

; ======================================================================
; CODIGO 0x8864..0x88ed  (137 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El marco de abajo: el marcador, dibujado con 40 piezas.
; ----------------------------------------------------------------------
pinta_marcador:
	call borra_pantalla		;8864   ; colores: A trae la tinta y el papel
	ld ix,0d476h		;8867   ; la lista de piezas: X, altura y numero
	ld b,028h		;886b   ; 40 piezas
L_886D:
	push bc			;886d
	ld e,(ix+000h)		;886e
	srl e		;8871   ; la X viene en pixeles; aqui van de 4 en 4
	srl e		;8873
	inc ix		;8875
	ld a,(ix+000h)		;8877   ; la altura, corrida 0x50
	sub 050h		;887a
	ld d,a			;887c
	inc ix		;887d
	ld c,(ix+000h)		;887f   ; el numero de pieza
	inc ix		;8882
	ld hl,088fdh		;8884   ; una palabra por pieza, contando desde 1
	ld b,000h		;8887   ; BC = dos veces el numero, en dos sumas
	add hl,bc			;8889
	add hl,bc			;888a
	ld a,(hl)			;888b   ; la direccion de su dibujo
	inc hl			;888c
	ld h,(hl)			;888d
	ld l,a			;888e
	push ix		;888f
	ld a,006h		;8891   ; amarillo
	call dibuja		;8893   ; la pinta
	pop ix		;8896
	pop bc			;8898
	djnz L_886D		;8899   ; la pieza siguiente
	ld hl,(08640h)		;889b   ; guarda el juego de letras
	push hl			;889e
	ld hl,06526h		;889f   ; y pone uno que hace caer el ' ' en 0x6626: el primer dibujo de Phantomas
	ld (08640h),hl		;88a2   ; el operando de 0x863F
	ld de,01303h		;88a5   ; fila 19, columna 3
	ld hl,088eeh		;88a8   ; las dos letras de arriba: la cabeza
	call texto		;88ab   ; las escribe
	ld de,01403h		;88ae
	ld hl,088f1h		;88b1   ; las dos de abajo
	call texto		;88b4
	pop hl			;88b7   ; vuelve a las letras de verdad
	ld (08640h),hl		;88b8   ; repone las letras
	ld b,00ch		;88bb   ; doce trozos de la barra de la fuerza
	ld de,01012h		;88bd   ; altura 0x10, X = 0x12
L_88C0:
	push bc			;88c0
	push de			;88c1
	ld hl,0d454h		;88c2   ; el trozo
	ld a,002h		;88c5   ; rojo
	call dibuja		;88c7
	pop de			;88ca
	inc e			;88cb   ; dos pasos: 8 pixeles
	inc e			;88cc
	pop bc			;88cd
	djnz L_88C0		;88ce   ; el trozo siguiente
	ld de,01503h		;88d0   ; debajo de la cara
	ld hl,088f4h		;88d3   ; "00": las vidas
	call texto		;88d6   ; lo escribe
	ld de,0130bh		;88d9
	ld hl,088f7h		;88dc   ; " FUERZA"
	call texto		;88df   ; y esto tambien
	ld a,003h		;88e2   ; fila 3 del teclado: J I H G F E D C
	call 00141h		;88e4   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	and 026h		;88e7   ; se queda con H, E y D
	ld (088edh),a		;88e9   ; 0 si estan pulsadas las tres: el truco de 0x9D88
	ret			;88ec

; ----------------------------------------------------------------------
; DATOS truco: 0 si al empezar la partida estaban pulsadas H, E y D: entonces
;   el disparo en mitad del juego abre el elector de pantalla
;   0x88ed..0x88ee  (1 bytes)
DATA_truco:
	defb 0ffh	; 88ed

; ----------------------------------------------------------------------
; DATOS textos_marcador: Los textos del marcador: la cara (cuatro letras),
;   "00" y " FUERZA"
;   0x88ee..0x88ff  (17 bytes)
DATA_textos_marcador:
	defb 020h,021h,000h,022h,023h,000h,030h,030h,000h,020h,046h,055h,045h,052h,05ah,041h	; 88ee   !."#.00. FUERZA
	defb 000h	; 88fe

; ----------------------------------------------------------------------
; DATOS piezas_marcador: Las ocho piezas del marco del marcador
;   0x88ff..0x890f  (16 bytes)
DATA_piezas_marcador:
	defw 0d344h,0d366h,0d388h,0d3aah,0d3cch,0d3eeh,0d410h,0d432h	; 88ff

; ======================================================================
; CODIGO 0x890f..0x892c  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Pasa A (0 a 255) a tres cifras en 0x892C.
; ----------------------------------------------------------------------
a_decimal:
	ld hl,0892ch		;890f   ; donde van las cifras
	ld c,02fh		;8912   ; una menos que '0'
	ld d,02fh		;8914   ; y lo mismo para las decenas
L_8916:
	ld b,a			;8916   ; guarda lo que queda
	inc c			;8917   ; una centena mas
	sub 064h		;8918   ; hasta pasarse
	jr nc,L_8916		;891a   ; cabia: otra vez
	ld a,b			;891c
L_891D:
	ld b,a			;891d   ; guarda lo que queda
	inc d			;891e   ; una decena mas
	sub 00ah		;891f   ; 10
	jr nc,L_891D		;8921   ; cabia: otra vez
	ld (hl),c			;8923   ; las centenas
	inc hl			;8924
	ld (hl),d			;8925   ; las decenas
	inc hl			;8926
	ld a,b			;8927
	add a,030h		;8928   ; y las unidades
	ld (hl),a			;892a   ; la ultima cifra
	ret			;892b

; ----------------------------------------------------------------------
; DATOS cifras: Las tres cifras que deja 0x890F
;   0x892c..0x892f  (3 bytes)
DATA_cifras:
	defb 000h,000h,000h	; 892c

; ======================================================================
; CODIGO 0x892f..0x8953  (36 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Escribe las tres cifras de 0x892C; 0x893B, solo la ultima.
; ----------------------------------------------------------------------
escribe_numero:
	ld a,(0892ch)		;892f   ; centenas
	call letra		;8932   ; la escribe
	ld a,(0892dh)		;8935   ; decenas
	call letra		;8938
escribe_unidad:
	ld a,(0892eh)		;893b
	jp letra		;893e   ; y vuelve

; ----------------------------------------------------------------------
; El color del dibujo: de la tinta del Spectrum (bits 0 a 2 de A) al color del MSX, en el operando de 0x89A7.
; ----------------------------------------------------------------------
color_de_la_tinta:
	and 007h		;8941   ; la tinta del Spectrum
	ld c,a			;8943
	ld b,000h		;8944   ; cuenta desde 0x8953
	ld ix,08953h		;8946
	add ix,bc		;894a   ; la tinta es el indice
	ld a,(ix+000h)		;894c   ; el color, con el fondo negro
	ld (089a8h),a		;894f   ; cambia el color con el que pinta 0x898B
	ret			;8952

; ----------------------------------------------------------------------
; DATOS tintas: Las ocho tintas: 0 negro, 1 verde, 2 rojo, 3 magenta, 4 verde
;   oscuro, 5 cian, 6 amarillo, 7 blanco, siempre sobre negro
;   0x8953..0x895b  (8 bytes)
DATA_tintas:
	defb 011h,021h,061h,0d1h,0c1h,071h,0a1h,0f1h	; 8953  .!a..q..

; ----------------------------------------------------------------------
; DATOS por_xor: 0: los dibujos tapan lo que haya. Otra cosa: se pintan
;   invirtiendo, y pintarlos otra vez los borra
;   0x895b..0x895c  (1 bytes)
DATA_por_xor:
	defb 000h	; 895b

; ======================================================================
; CODIGO 0x895c..0x8a02  (166 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Dibuja en la pantalla. HL = dibujo (ancho y alto en casillas y 8 bytes por casilla), D = altura, E = X, A = color y paso.
; ----------------------------------------------------------------------
dibuja:
	call apunta_choques		;895c   ; apunta en el mapa de choques si se puede pasar
	call color_de_la_tinta		;895f   ; deja puesto su color
	ld a,(0895bh)		;8962   ; tapando o invirtiendo
	ld bc,fila_tapando		;8965   ; la rutina que tapa
	or a			;8968
	jr z,L_896E		;8969   ; a 0, tapar
	ld bc,fila_invirtiendo		;896b   ; la que invierte
L_896E:
	ld (08980h),bc		;896e   ; la escribe en el call de 0x897F
	ld a,(hl)			;8972   ; ancho, por 8 bytes de casilla
	add a,a			;8973
	add a,a			;8974
	add a,a			;8975
	ld c,a			;8976
	inc hl			;8977
	ld b,(hl)			;8978   ; alto
	inc hl			;8979
L_897A:
	push bc			;897a
	push de			;897b
	call linea_de_altura		;897c   ; IX = la direccion en la VRAM de esa altura
	call fila_tapando		;897f   ; aqui se llama a 0x898B o a 0x89B0
	pop de			;8982
	ld a,d			;8983   ; la altura baja
	sub 008h		;8984   ; una fila de casillas mas abajo
	ld d,a			;8986   ; y HL ya apunta a la fila siguiente del dibujo
	pop bc			;8987
	djnz L_897A		;8988   ; la fila siguiente
	ret			;898a

; ----------------------------------------------------------------------
; Una fila de casillas, tapando lo que hubiera.
; ----------------------------------------------------------------------
fila_tapando:
	ld b,000h		;898b   ; C = bytes de una fila de casillas
	push hl			;898d
	push bc			;898e
	ld a,e			;898f   ; X por 4 pixeles
	add a,a			;8990
	add a,a			;8991
	ld c,a			;8992
	ex de,hl			;8993
	ld l,(ix+000h)		;8994   ; donde empieza la linea en la VRAM
	ld h,(ix+001h)		;8997
	add hl,bc			;899a   ; mas la X
	ex de,hl			;899b
	pop bc			;899c
	push bc			;899d
	push de			;899e
	call 0005ch		;899f   ; BIOS LDIRVM - Block transfers to VRAM from memory | los patrones
	pop hl			;89a2
	set 5,h		;89a3   ; los colores estan 0x2000 mas alla
	pop bc			;89a5
	push bc			;89a6
	ld a,0f1h		;89a7   ; el color lo escribe 0x894F
	call 00056h		;89a9   ; BIOS FILVRM - Fills VRAM with value | FILVRM: la fila entera del mismo color
	pop bc			;89ac
	pop hl			;89ad
	add hl,bc			;89ae   ; el dibujo sigue por la fila siguiente
	ret			;89af

; ----------------------------------------------------------------------
; Una fila de casillas, invirtiendo lo que hubiera.
; ----------------------------------------------------------------------
fila_invirtiendo:
	ld a,c			;89b0
	srl a		;89b1   ; bytes entre 8: casillas
	srl a		;89b3
	srl a		;89b5
	ld b,a			;89b7
	ld a,e			;89b8   ; X por 4 pixeles
	add a,a			;89b9
	add a,a			;89ba
	ld c,a			;89bb
	ex de,hl			;89bc   ; DE = el dibujo
L_89BD:
	push bc			;89bd
	ld b,008h		;89be   ; las 8 lineas de la casilla
	push ix		;89c0
L_89C2:
	push bc			;89c2
	ld l,(ix+000h)		;89c3   ; la linea, de la tabla
	ld h,(ix+001h)		;89c6
	ld b,000h		;89c9
	add hl,bc			;89cb   ; la direccion de la linea en la VRAM
	call 0004ah		;89cc   ; BIOS RDVRM - Reads the content of VRAM | lo que hay en la pantalla
	ld c,a			;89cf
	ld a,(de)			;89d0   ; el byte del dibujo
	xor c			;89d1   ; invierte los puntos del dibujo
	call 0004dh		;89d2   ; BIOS WRTVRM - Writes data in VRAM | WRTVRM
	set 5,h		;89d5   ; el color de esa linea
	ld a,(089a8h)		;89d7   ; el color lo dejo 0x894F
	call 0004dh		;89da   ; BIOS WRTVRM - Writes data in VRAM | WRTVRM
	inc de			;89dd   ; el siguiente byte del dibujo
	inc ix		;89de   ; y la linea siguiente
	inc ix		;89e0
	pop bc			;89e2
	djnz L_89C2		;89e3   ; las ocho lineas
	pop ix		;89e5
	pop bc			;89e7
	ld a,c			;89e8   ; la casilla de al lado
	add a,008h		;89e9
	ld c,a			;89eb
	djnz L_89BD		;89ec   ; la fila entera
	ex de,hl			;89ee   ; HL = lo que queda del dibujo
	ret			;89ef

; ----------------------------------------------------------------------
; IX = el sitio de la tabla de lineas (0x81B0) que toca a la altura D. Devuelve D = 0.
; ----------------------------------------------------------------------
linea_de_altura:
	push bc			;89f0
	ld a,0b0h		;89f1   ; la altura se cuenta desde abajo
	sub d			;89f3   ; linea = 0xB0 - altura
	ld c,a			;89f4
	ld b,000h		;89f5
	ld d,b			;89f7
	ld ix,081b0h		;89f8   ; la tabla de lineas
	add ix,bc		;89fc   ; dos bytes por linea
	add ix,bc		;89fe
	pop bc			;8a00
	ret			;8a01

; ----------------------------------------------------------------------
; DATOS dibujos_fijos: Los 73 dibujos sueltos de las pantallas (la segunda
;   lista de cada una)
;   0x8a02..0x8a94  (146 bytes)
DATA_dibujos_fijos:
	defw 0b56ah,0b464h,0b4deh,0ca84h,0cb2ah,0b75ah,0c872h,0b5aah	; 8a02
	defw 0c868h,0c85eh,0b648h,0b6d6h,0b6cch,0b400h,0c4e8h,0cbaeh	; 8a12
	defw 0b63eh,0c87ch,0c5b2h,0c50ah,0d064h,0cb6ch,0cd44h,0c590h	; 8a22
	defw 0cfc2h,0b8e0h,0b8aah,0b5a0h,0c854h,0b8ceh,0bb86h,0bdfeh	; 8a32
	defw 0b904h,0c84ah,0bba8h,0bbbah,0c4a6h,0c6f4h,0b422h,0c52ch	; 8a42
	defw 0c0b6h,0c24ch,0b976h,0c464h,0c422h,0caa6h,0c54eh,0c2c8h	; 8a52
	defw 0c2aeh,0c1b8h,0c22ah,0c344h,0c32ah,0b964h,0b5f4h,0bbech	; 8a62
	defw 0bfb0h,0bfd4h,0bfc2h,0c8a8h,0c90eh,0c8cah,0c930h,0c886h	; 8a72
	defw 0c952h,0c9fch,0c8ech,0ca62h,0ca40h,0c9b8h,0ca1eh,0c9dah	; 8a82
	defw 0bc5ah	; 8a92  -> DATA_esqueleto

; ----------------------------------------------------------------------
; DATOS dibujos_objetos: Los 26 dibujos de los objetos
;   0x8a94..0x8ac8  (52 bytes)
DATA_dibujos_objetos:
	defw 0b560h,0b574h,0ba44h,0b6c2h,0b840h,0ba76h,0babah,0ba08h	; 8a94
	defw 0b916h,0b57eh,0bafeh,0badch,0bcbch,0bb64h,0ba2ah,0bb20h	; 8aa4
	defw 0ba98h,0d106h,0b938h,0d740h,0ca84h,0d128h,0cf7eh,0cfa0h	; 8ab4
	defw 0d14ah,0bb42h	; 8ac4  -> DATA_hueco_del_ladrillo DATA_llave_de_cruz

; ----------------------------------------------------------------------
; DATOS dibujos_que_caen: Los 10 dibujos de lo que cae del techo
;   0x8ac8..0x8adc  (20 bytes)
DATA_dibujos_que_caen:
	defw 0b738h,0b75ah,0b400h,0ca84h,0c8a8h	; 8ac8
	defw 0c8cah,0c8ech,0c836h,0c840h,0c84ah	; 8ad2

; ----------------------------------------------------------------------
; DATOS enemigos_dibujo: Los 24 tipos de enemigo: su primer dibujo (en
;   0x6766-0x7BC5), la forma (0x96B3) y el color
;   0x8adc..0x8b3c  (96 bytes)
DATA_enemigos_dibujo:
	defw 06766h	; 8adc
	defb 005h,00ch	; 8ade
	defb 066h,069h	; 8ae0
	defb 002h,002h	; 8ae2
	defb 066h,06ah	; 8ae4
	defb 002h,005h	; 8ae6
	defb 066h,06bh	; 8ae8
	defb 002h,003h	; 8aea
	defb 066h,06ch	; 8aec
	defb 002h,006h	; 8aee
	defb 0e6h,06ch	; 8af0
	defb 004h,00dh	; 8af2
	defb 0a6h,06dh	; 8af4
	defb 002h,00bh	; 8af6
	defb 026h,06eh	; 8af8
	defb 000h,00fh	; 8afa
	defb 066h,06eh	; 8afc
	defb 000h,008h	; 8afe
	defb 086h,06eh	; 8b00
	defb 002h,00ah	; 8b02
	defb 006h,06fh	; 8b04
	defb 006h,007h	; 8b06
	defb 006h,071h	; 8b08
	defb 002h,004h	; 8b0a
	defb 086h,071h	; 8b0c
	defb 002h,00ah	; 8b0e
	defb 006h,072h	; 8b10
	defb 002h,00eh	; 8b12
	defb 086h,072h	; 8b14
	defb 001h,006h	; 8b16
	defb 006h,073h	; 8b18
	defb 003h,00eh	; 8b1a
	defb 086h,074h	; 8b1c
	defb 004h,00dh	; 8b1e
	defb 006h,076h	; 8b20
	defb 004h,003h	; 8b22
	defb 0c6h,076h	; 8b24
	defb 002h,008h	; 8b26
	defb 046h,077h	; 8b28
	defb 002h,009h	; 8b2a
	defb 046h,078h	; 8b2c
	defb 002h,004h	; 8b2e
	defb 046h,079h	; 8b30
	defb 002h,00ch	; 8b32
	defb 046h,07ah	; 8b34
	defb 002h,006h	; 8b36
	defb 046h,07bh	; 8b38
	defb 002h,004h	; 8b3a

; ----------------------------------------------------------------------
; DATOS enemigos_vuelta: Al dar la vuelta, lo que cambia el numero de dibujo:
;   4 si hay otros cuatro mirando al otro lado
;   0x8b3c..0x8b54  (24 bytes)
DATA_enemigos_vuelta:
	defb 004h,004h,004h,004h,000h,000h,000h,004h	; 8b3c  ........
	defb 000h,000h,000h,000h,000h,000h,004h,004h	; 8b44  ........
	defb 004h,000h,000h,004h,004h,004h,004h,000h	; 8b4c  ........

; ----------------------------------------------------------------------
; DATOS pantallas_que_hay: El plano de 16 x 16: 0x5C donde no hay pantalla. Lo
;   mira 0x9DE4 al salir por arriba y en el truco
;   0x8b54..0x8c54  (256 bytes)
DATA_pantallas_que_hay:
	defb 05ch,05ch,05ch,05ch,04ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8b54  \\\\L\\\\\\\\\\\
	defb 05ch,05ch,05ch,05ch,056h,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8b64  \\\\V\\\\\\\\\\\
	defb 05ch,05ch,05ch,05ch,045h,056h,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8b74  \\\\EV\\\\\\\\\\
	defb 05ch,05ch,04ch,05ch,05eh,040h,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8b84  \\L\^@\\\\\\\\\\
	defb 05ch,046h,046h,04ch,04ch,04eh,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8b94  \FFLLN\\\\\\\\\\
	defb 05ch,04eh,052h,046h,047h,04eh,045h,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8ba4  \NRFGNE\\\\\\\\\
	defb 05ch,045h,05eh,05fh,046h,04dh,04eh,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8bb4  \E^_FMN\\\\\\\\\
	defb 05ch,04eh,05eh,056h,04dh,046h,04ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8bc4  \N^VMFL\\\\\\\\\
	defb 052h,057h,04eh,05eh,057h,04eh,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8bd4  RWN^WN\\\\\\\\\\
	defb 04ch,04ch,04dh,04eh,04ch,05eh,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8be4  LLMNL^\\\\\\\\\\
	defb 05ch,05ch,046h,042h,04dh,045h,04ch,05fh,05ch,057h,057h,046h,04eh,05ch,05ch,05ch	; 8bf4  \\FBMEL_\WWFN\\\
	defb 05ch,05ch,040h,05eh,04ch,04ch,045h,04eh,05ch,054h,057h,056h,04ch,05ch,05ch,05ch	; 8c04  \\@^LLEN\TWVL\\\
	defb 05ch,05ch,04eh,057h,056h,04ch,05fh,047h,05ch,057h,045h,056h,04ch,05ch,05ch,05ch	; 8c14  \\NWVL_G\WEVL\\\
	defb 05ch,05ch,043h,046h,046h,045h,056h,04eh,046h,052h,04ch,056h,04ch,05ch,05ch,05ch	; 8c24  \\CFFEVNFRLVL\\\
	defb 05ch,05ch,045h,046h,046h,05eh,04eh,04ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8c34  \\EFF^NL\\\\\\\\
	defb 05ch,05ch,04ch,056h,05eh,046h,056h,046h,05ch,05ch,05ch,05ch,05ch,05ch,05ch,05ch	; 8c44  \\LV^FVF\\\\\\\\

; ======================================================================
; CODIGO 0x8c54..0x8d83  (303 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los cerrojos de las ventanas y, detras, los objetos.
; ----------------------------------------------------------------------
cerrojos_y_objetos:
	call cerrojos		;8c54
	call objetos		;8c57
	ret			;8c5a

; ----------------------------------------------------------------------
; Los cerrojos de la pantalla: tocar uno lo apaga, y al apagar el ultimo se abre la ventana.
; ----------------------------------------------------------------------
cerrojos:
	ld hl,(09476h)		;8c5b   ; la lista de la pantalla
	ld a,(hl)			;8c5e   ; cuantos hay
	or a			;8c5f
	ret z			;8c60   ; no hay
	ld (08d98h),a		;8c61   ; cuantos son
	ld a,(0a59eh)		;8c64   ; primera pasada?
	cp 001h		;8c67   ; la primera vez solo se pintan
	jr z,cerrojos_al_entrar		;8c69
	inc hl			;8c6b   ; los que quedan por apagar
	ld a,(hl)			;8c6c
	or a			;8c6d
	ret z			;8c6e   ; ninguno: la ventana ya esta abierta
	inc hl			;8c6f   ; se salta la X y la altura de la ventana
	inc hl			;8c70
	inc hl			;8c71
cerrojo:
	ld de,08d93h		;8c72   ; copia: encendido, X, altura y tipo
	ld bc,00004h		;8c75   ; cuatro bytes
	ldir		;8c78
	push hl			;8c7a
	ld a,(08d93h)		;8c7b
	cp 001h		;8c7e   ; solo los encendidos se tocan
	jr z,L_8C8D		;8c80   ; encendido
cerrojo_siguiente:
	pop hl			;8c82
	ld a,(08d98h)		;8c83
	dec a			;8c86   ; uno menos por mirar
	ld (08d98h),a		;8c87   ; y lo apunta
	jr nz,cerrojo		;8c8a   ; el cerrojo siguiente
	ret			;8c8c
L_8C8D:
	ld a,(08d97h)		;8c8d   ; cambia de color en cada vuelta
	inc a			;8c90
	and 047h		;8c91   ; los colores 0x40 a 0x47: se puede pasar por delante
	ld (08d97h),a		;8c93   ; su color, para la vuelta que viene
	ld a,001h		;8c96   ; pinta el encendido
	call pinta_cerrojo		;8c98   ; lo pinta; tapa lo que hubiera
	ld e,(ix+000h)		;8c9b   ; D y E = el tamano del dibujo
	ld d,(ix+001h)		;8c9e
	call toca_a_phantomas		;8ca1   ; lo toca Phantomas?
	ld a,(0a5a7h)		;8ca4
	or a			;8ca7
	jr z,cerrojo_siguiente		;8ca8   ; no lo toca
	ld a,047h		;8caa   ; tocado: blanco
	ld (08d97h),a		;8cac   ; para el dibujo apagado
	ld a,002h		;8caf   ; sonido 2
	call sonido		;8cb1   ; suena
	xor a			;8cb4   ; apagado
	ld (08d93h),a		;8cb5   ; estado 0
	call pinta_cerrojo		;8cb8   ; y su otro dibujo
	pop de			;8cbb   ; vuelve al principio de la ficha para guardarla
	push de			;8cbc
	dec de			;8cbd
	dec de			;8cbe
	dec de			;8cbf
	dec de			;8cc0
	ld hl,08d93h		;8cc1   ; la ficha, con el estado cambiado
	ld bc,00004h		;8cc4
	ldir		;8cc7   ; la guarda en la lista de la pantalla
	ld hl,(09476h)		;8cc9   ; la lista
	inc hl			;8ccc   ; uno menos
	dec (hl)			;8ccd   ; la cuenta de los que quedan
	call z,abre_ventana		;8cce   ; era el ultimo: se abre la ventana
	jr cerrojo_siguiente		;8cd1

; ----------------------------------------------------------------------
; La primera vez: la ventana, abierta o cerrada, y los cerrojos como esten.
; ----------------------------------------------------------------------
cerrojos_al_entrar:
	ld a,007h		;8cd3   ; blanco
	ld (08d97h),a		;8cd5
	inc hl			;8cd8
	push hl			;8cd9
	ld a,(hl)			;8cda
	ld c,001h		;8cdb   ; 0 cerrada, 1 abierta
	or a			;8cdd   ; quedan cerrojos por apagar?
	jr z,L_8CE1		;8cde
	dec c			;8ce0   ; 0: cerrada
L_8CE1:
	ld a,c			;8ce1
	call pinta_ventana		;8ce2   ; la ventana
	pop hl			;8ce5
	inc hl			;8ce6   ; se salta los que quedan, X y altura
	inc hl			;8ce7
	inc hl			;8ce8
L_8CE9:
	ld de,08d93h		;8ce9
	ld bc,00004h		;8cec   ; cuatro bytes
	ldir		;8cef   ; copia la ficha del cerrojo
	push hl			;8cf1
	ld a,046h		;8cf2   ; amarillo
	ld (08d97h),a		;8cf4
	ld a,(08d93h)		;8cf7   ; encendido o no
	call pinta_cerrojo		;8cfa   ; encendido o apagado
	pop hl			;8cfd
	ld a,(08d98h)		;8cfe   ; uno menos por mirar
	dec a			;8d01
	ld (08d98h),a		;8d02
	jr nz,L_8CE9		;8d05   ; el siguiente
	ret			;8d07

; ----------------------------------------------------------------------
; Pinta el cerrojo de 0x8D93: cada tipo tiene dos dibujos, el apagado y el encendido.
; ----------------------------------------------------------------------
pinta_cerrojo:
	ld de,(08d94h)		;8d08   ; X y altura
	ld c,a			;8d0c   ; C = 0 apagado, 1 encendido
	ld a,(08d96h)		;8d0d   ; el tipo: 0 en la pared izquierda, 1 en el techo, 2 en la pared derecha
	inc a			;8d10   ; el primer par es el de la ventana
	add a,a			;8d11   ; dos dibujos por tipo
	add a,c			;8d12
	jr pinta_de_la_tabla		;8d13   ; y los pinta la rutina comun

; ----------------------------------------------------------------------
; Pinta la ventana (A = 0 cerrada, 1 abierta) invirtiendo.
; ----------------------------------------------------------------------
pinta_ventana:
	ld hl,(09476h)		;8d15   ; la lista de la pantalla
	inc hl			;8d18
	inc hl			;8d19
	ld e,(hl)			;8d1a   ; X y altura de la ventana
	inc hl			;8d1b
	ld d,(hl)			;8d1c
	push af			;8d1d
	ld a,0aeh		;8d1e   ; 0xAE, un numero cualquiera: distinto de 0, invierte
	ld (0895bh),a		;8d20
	pop af			;8d23
	call pinta_de_la_tabla		;8d24   ; la pinta
	xor a			;8d27
	ld (0895bh),a		;8d28   ; a partir de aqui, otra vez tapando
	ret			;8d2b

; ----------------------------------------------------------------------
; Se abre la ventana: parpadea siete veces y se queda abierta.
; ----------------------------------------------------------------------
abre_ventana:
	ld hl,08f2dh		;8d2c   ; una ventana mas: hacen falta las seis
	inc (hl)			;8d2f   ; 0x8F2D: el ataud las cuenta
	ld a,007h		;8d30   ; blanco
	ld (08d97h),a		;8d32   ; el color de la ventana
	ld b,007h		;8d35   ; siete parpadeos
L_8D37:
	push bc			;8d37   ; borra la cerrada
	xor a			;8d38
	call pinta_ventana		;8d39
	ld a,001h		;8d3c   ; y pinta la abierta
	call pinta_ventana		;8d3e
	ld a,00ah		;8d41   ; sonido 10
	call sonido		;8d43
	call espera_ventana		;8d46   ; espera
	ld a,001h		;8d49   ; al reves
	call pinta_ventana		;8d4b
	xor a			;8d4e
	call pinta_ventana		;8d4f
	call espera_ventana		;8d52
	pop bc			;8d55
	djnz L_8D37		;8d56   ; siete veces
	xor a			;8d58   ; al acabar, cerrada fuera
	call pinta_ventana		;8d59
	ld a,001h		;8d5c   ; y abierta dentro
	call pinta_ventana		;8d5e
	ret			;8d61
espera_ventana:
	ld bc,01388h		;8d62   ; en total, unas 19 x 256 vueltas
L_8D65:
	dec c			;8d65
	jr nz,L_8D65		;8d66
	djnz L_8D65		;8d68
	ret			;8d6a

; ----------------------------------------------------------------------
; Pinta el dibujo A de la tabla 0x8D83 en D, E, y devuelve IX = el dibujo, DE = el sitio.
; ----------------------------------------------------------------------
pinta_de_la_tabla:
	add a,a			;8d6b
	ld c,a			;8d6c
	ld b,000h		;8d6d
	ld hl,08d83h		;8d6f
	add hl,bc			;8d72
	ld a,(hl)			;8d73   ; la direccion del dibujo
	inc hl			;8d74
	ld h,(hl)			;8d75
	ld l,a			;8d76
	ld a,(08d97h)		;8d77   ; el color
	push de			;8d7a
	push hl			;8d7b
	call dibuja		;8d7c   ; lo pinta
	pop ix		;8d7f
	pop hl			;8d81
	ret			;8d82

; ----------------------------------------------------------------------
; DATOS dibujos_cerrojos: La ventana cerrada y abierta, y los tres cerrojos,
;   apagado y encendido
;   0x8d83..0x8d93  (16 bytes)
DATA_dibujos_cerrojos:
	defw 0b77ch,0b7deh	; 8d83  -> DATA_ventana_cerrada DATA_ventana_abierta
	defw 0b898h,0b886h	; 8d87  -> DATA_cerrojo_1_apagado DATA_cerrojo_1_encendido
	defw 0b874h,0b862h	; 8d8b  -> DATA_cerrojo_techo_apagado DATA_cerrojo_techo_encendido
	defw 0bc48h,0bc36h	; 8d8f  -> DATA_cerrojo_2_apagado DATA_cerrojo_2_encendido

; ----------------------------------------------------------------------
; DATOS cerrojo_ficha: El cerrojo que se mira: encendido, X, altura y tipo
;   0x8d93..0x8d97  (4 bytes)
DATA_cerrojo_ficha:
	defb 000h,000h,000h,000h	; 8d93

; ----------------------------------------------------------------------
; DATOS cerrojo_color: El color con el que se pinta
;   0x8d97..0x8d98  (1 bytes)
DATA_cerrojo_color:
	defb 000h	; 8d97

; ----------------------------------------------------------------------
; DATOS cerrojos_quedan: Los que quedan por mirar en esta vuelta
;   0x8d98..0x8d99  (1 bytes)
DATA_cerrojos_quedan:
	defb 000h	; 8d98

; ----------------------------------------------------------------------
; DATOS libre_8D99: Cinco bytes a cero que no usa ninguna instruccion
;   0x8d99..0x8d9e  (5 bytes)
DATA_libre_8D99:
	defb 000h,000h,000h,000h,000h	; 8d99

; ----------------------------------------------------------------------
; DATOS lleva_rueda: 1 si lleva la rueda (la clase 0x14)
;   0x8d9e..0x8d9f  (1 bytes)
DATA_lleva_rueda:
	defb 000h	; 8d9e

; ----------------------------------------------------------------------
; DATOS bolsillos: Los tres huecos del marcador: la clase del objeto (0 =
;   libre) y su dibujo
;   0x8d9f..0x8da8  (9 bytes)
DATA_bolsillos:
	defb 000h,000h,000h	; 8d9f
	defb 000h,000h,000h	; 8da2
	defb 000h,000h,000h	; 8da5

; ----------------------------------------------------------------------
; DATOS libre_8DA8: Dos bytes a cero que no usa ninguna instruccion
;   0x8da8..0x8daa  (2 bytes)
DATA_libre_8DA8:
	defb 000h,000h	; 8da8

; ======================================================================
; CODIGO 0x8daa..0x8e50  (166 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los objetos. Primero, el caso aparte de la pantalla (12,10): con la rueda en el bolsillo, la moto arranca.
; ----------------------------------------------------------------------
objetos:
	ld hl,(09506h)		;8daa   ; X e Y de la pantalla, juntas
	ld de,00a0ch		;8dad   ; columna 12, fila 10
	and a			;8db0
	sbc hl,de		;8db1   ; es la (12,10)?
	jr nz,objetos_todos		;8db3   ; no
	ld hl,08d9eh		;8db5
	ld a,(hl)			;8db8
	or a			;8db9   ; sin la rueda no hay moto
	jr z,objetos_todos		;8dba   ; no la lleva
	ld (hl),000h		;8dbc   ; se gasta
	ld b,001h		;8dbe   ; busca en que hueco esta
	ld de,00003h		;8dc0   ; tres bytes por hueco
	ld a,014h		;8dc3   ; la clase de la rueda
	inc hl			;8dc5
	cp (hl)			;8dc6
	jr z,L_8DD0		;8dc7   ; en el primero
	inc b			;8dc9
	add hl,de			;8dca
	cp (hl)			;8dcb
	jr z,L_8DD0		;8dcc   ; en el segundo; si no, en el tercero
	inc b			;8dce
	add hl,de			;8dcf
L_8DD0:
	ld (hl),000h		;8dd0   ; libre
	inc hl			;8dd2
	ld e,(hl)			;8dd3   ; su dibujo, para borrarlo del marcador
	inc hl			;8dd4
	ld d,(hl)			;8dd5
	ld (090b9h),de		;8dd6   ; el que se borra
	call pinta_bolsillo		;8dda   ; lo borra
	call moto		;8ddd   ; a pedalear

; ----------------------------------------------------------------------
; Todos los objetos de la pantalla.
; ----------------------------------------------------------------------
objetos_todos:
	ld hl,(09478h)		;8de0
	ld a,(hl)			;8de3   ; cuantos hay
	or a			;8de4
	ret z			;8de5   ; no hay
	ld b,a			;8de6
	ld a,(0a59eh)		;8de7   ; primera pasada?
	cp 001h		;8dea   ; la primera vez se pintan (0x9076)
	jp z,objetos_al_entrar		;8dec
	inc hl			;8def
objeto:
	push bc			;8df0
	push hl			;8df1
	ld de,090b3h		;8df2   ; copia la ficha: X, altura, dibujo, clase, estado y color
	ld bc,00006h		;8df5   ; seis bytes
	ldir		;8df8   ; seis bytes
	ld a,(090b7h)		;8dfa   ; sigue ahi?
	cp 001h		;8dfd   ; 1: sigue ahi
	jr z,objeto_esta		;8dff
	ld bc,00400h		;8e01   ; ya no esta: una espera para que la partida no corra mas
L_8E04:
	dec bc			;8e04
	ld a,b			;8e05
	or c			;8e06
	jr nz,L_8E04		;8e07   ; mil vueltas
objeto_guarda:
	pop de			;8e09
	ld hl,090b3h		;8e0a   ; guarda la ficha
	ld bc,00006h		;8e0d   ; seis bytes
	ldir		;8e10   ; con el color cambiado
	ex de,hl			;8e12
	pop bc			;8e13
	djnz objeto		;8e14   ; el objeto siguiente
	ret			;8e16
objeto_esta:
	call pinta_objeto		;8e17   ; lo borra (o lo pinta, invirtiendo)
	ld a,(090b8h)		;8e1a   ; su color
	inc a			;8e1d   ; el color siguiente
	and 047h		;8e1e   ; sin perder el bit 6: no estorba
	ld (090b8h),a		;8e20   ; para la vuelta que viene
	ld a,(090b6h)		;8e23
	cp 00bh		;8e26   ; el ataud no se pinta invirtiendo: con una vez vale
	call nz,pinta_objeto		;8e28   ; lo pinta con el color nuevo
	ld e,(ix+000h)		;8e2b   ; el tamano del dibujo
	ld d,(ix+001h)		;8e2e
	call toca_a_phantomas		;8e31   ; lo toca Phantomas?
	ld a,(0a5a7h)		;8e34   ; lo toca?
	or a			;8e37
	jp z,objeto_guarda		;8e38   ; no
	ld a,(090b6h)		;8e3b   ; la clase
	cp 015h		;8e3e   ; clases de 0 a 0x14
	jp nc,objeto_guarda		;8e40   ; mas alla de la tabla, nada
	add a,a			;8e43   ; cada clase, su rutina
	ld e,a			;8e44
	ld d,000h		;8e45
	ld hl,08e50h		;8e47   ; la tabla
	add hl,de			;8e4a
	ld a,(hl)			;8e4b   ; la direccion
	inc hl			;8e4c
	ld h,(hl)			;8e4d
	ld l,a			;8e4e
	jp (hl)			;8e4f   ; a la rutina

; ----------------------------------------------------------------------
; DATOS que_pasa_al_tocarlo: Las 21 rutinas de los objetos, por su clase
;   0x8e50..0x8e7a  (42 bytes)
DATA_que_pasa_al_tocarlo:
	defw 08e7ah,08ea8h,08ea8h,08ea8h,08ea8h,08ed9h,08ef0h	; 8e50
	defw 08ef5h,08efah,08ea8h,08effh,08f0eh,08ea8h,08ea8h	; 8e5e
	defw 08f2eh,08ea8h,08f04h,08ea8h,08f09h,08ea8h,08ea8h	; 8e6c

; ======================================================================
; CODIGO 0x8e7a..0x8f2a  (176 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Comida (clase 0): 0x50 puntos de fuerza. Con nueve vidas no se puede comer.
; ----------------------------------------------------------------------
come:
	ld a,(09492h)		;8e7a   ; las vidas
	cp 009h		;8e7d   ; nueve vidas: se queda donde esta
	jr z,$-118		;8e7f
	ld a,006h		;8e81   ; sonido 6
	call sonido		;8e83   ; suena
	call pinta_objeto		;8e86   ; lo borra
	ld a,(09491h)		;8e89
	ld (08f53h),a		;8e8c   ; la fuerza que habia
	add a,050h		;8e8f   ; 80 mas
	cp 058h		;8e91   ; la barra llega a 88
	jr c,L_8E9B		;8e93   ; aun cabe
	sub 058h		;8e95   ; lo que sobra empieza otra barra
	ld hl,09492h		;8e97   ; las vidas
	inc (hl)			;8e9a   ; y una vida mas
L_8E9B:
	ld (09491h),a		;8e9b   ; la fuerza nueva
	call pinta_fuerza		;8e9e   ; y lo pinta en el marcador
objeto_fuera:
	xor a			;8ea1   ; estado 0: ya no esta
	ld (090b7h),a		;8ea2
	jp objeto_guarda		;8ea5   ; guarda la ficha con el estado nuevo

; ----------------------------------------------------------------------
; Las cosas que se guardan: llaves, rueda, cruz, martillo y estaca.
; ----------------------------------------------------------------------
guarda:
	call mete_en_bolsillo		;8ea8   ; busca un hueco
	ld a,006h		;8eab
	call sonido		;8ead   ; suena, quepa o no
	ld a,(090bbh)		;8eb0   ; sin hueco libre no se coge
	or a			;8eb3
	jp z,objeto_guarda		;8eb4
	call pinta_objeto		;8eb7   ; lo borra de la pantalla
	ld a,(090b6h)		;8eba   ; que era
	ld hl,08d9eh		;8ebd   ; la rueda se apunta en 0x8D9E
	cp 014h		;8ec0   ; la clase 0x14
	jr z,guarda_apunta		;8ec2   ; a 0x8D9E
	ld hl,08f2ah		;8ec4   ; la cruz
	cp 013h		;8ec7   ; clase 0x13
	jr z,guarda_apunta		;8ec9   ; a 0x8F2A
	inc hl			;8ecb   ; el martillo
	cp 00ch		;8ecc   ; clase 0x0C
	jr z,guarda_apunta		;8ece   ; a 0x8F2B
	inc hl			;8ed0   ; la estaca
	cp 00dh		;8ed1   ; clase 0x0D
	jr nz,objeto_fuera		;8ed3   ; las llaves no tienen apunte aparte
guarda_apunta:
	ld (hl),001h		;8ed5   ; apuntado
	jr objeto_fuera		;8ed7   ; ya no esta en la pantalla

; ----------------------------------------------------------------------
; Las siete cerraduras: cada una pide su llave y abre su muro. H = la clase que pide, L = el muro.
; ----------------------------------------------------------------------
cerradura_1:
	ld hl,00101h		;8ed9   ; pide la clase 1 y abre el muro 1
cerradura:
	call gasta_llave		;8edc   ; si la lleva, abre el muro
	ld a,006h		;8edf   ; sonido 6
	call sonido		;8ee1   ; suena, se abra o no
	ld a,(090bbh)		;8ee4   ; llevaba la llave?
	or a			;8ee7
	jp z,objeto_guarda		;8ee8   ; no la lleva
	call pinta_objeto		;8eeb   ; borra la cerradura
	jr objeto_fuera		;8eee   ; la cerradura no vuelve
cerradura_2:
	ld hl,00202h		;8ef0   ; la clase 2, el muro 2
	jr cerradura		;8ef3
cerradura_3:
	ld hl,00303h		;8ef5   ; la clase 3, el muro 3
	jr cerradura		;8ef8
cerradura_4:
	ld hl,00404h		;8efa   ; la clase 4, el muro 4
	jr cerradura		;8efd
cerradura_5:
	ld hl,00905h		;8eff   ; la clase 9, el muro 5
	jr cerradura		;8f02
cerradura_6:
	ld hl,00f06h		;8f04   ; la clase 0x0F, el muro 6
	jr cerradura		;8f07
cerradura_7:
	ld hl,01107h		;8f09   ; la clase 0x11, el muro 7
	jr cerradura		;8f0c

; ----------------------------------------------------------------------
; El ataud de Dracula: solo se abre con la cruz, el martillo, la estaca y las seis ventanas (1 + 1 + 1 + 6 = 9).
; ----------------------------------------------------------------------
ataud:
	ld hl,08f2ah		;8f0e   ; los cuatro contadores, seguidos
	xor a			;8f11
	ld b,004h		;8f12   ; suma los cuatro contadores
L_8F14:
	add a,(hl)			;8f14
	inc hl			;8f15
	djnz L_8F14		;8f16   ; los cuatro
	cp 009h		;8f18   ; falta algo: no pasa nada
	jp nz,objeto_guarda		;8f1a   ; no suman nueve
	xor a			;8f1d   ; la cruz, a cero. Es el unico sitio donde se borran estos tres
	ld (08f2ah),a		;8f1e   ; a cero
	ld (08f2bh),a		;8f21   ; el martillo
	ld (08f2ch),a		;8f24   ; y la estaca
	jp combate		;8f27   ; el combate

; ----------------------------------------------------------------------
; DATOS lleva_cruz: 1 si ha cogido la cruz (clase 0x13). Al empezar otra
;   partida no se borra
;   0x8f2a..0x8f2b  (1 bytes)
DATA_lleva_cruz:
	defb 000h	; 8f2a

; ----------------------------------------------------------------------
; DATOS lleva_martillo: 1 si ha cogido el martillo (clase 0x0C). Al empezar
;   otra partida no se borra
;   0x8f2b..0x8f2c  (1 bytes)
DATA_lleva_martillo:
	defb 000h	; 8f2b

; ----------------------------------------------------------------------
; DATOS lleva_estaca: 1 si ha cogido la estaca (clase 0x0D). Al empezar otra
;   partida no se borra
;   0x8f2c..0x8f2d  (1 bytes)
DATA_lleva_estaca:
	defb 000h	; 8f2c

; ----------------------------------------------------------------------
; DATOS ventanas: Las ventanas abiertas (0 a 6)
;   0x8f2d..0x8f2e  (1 bytes)
DATA_ventanas:
	defb 000h	; 8f2d

; ======================================================================
; CODIGO 0x8f2e..0x8f53  (37 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Veneno (clase 0x0E): quita un punto de fuerza en cada vuelta mientras se toque, y no se gasta.
; ----------------------------------------------------------------------
veneno:
	ld a,(09491h)		;8f2e   ; la fuerza
	ld (08f53h),a		;8f31
	dec a			;8f34   ; un punto menos
	jp m,veneno_vida		;8f35   ; se ha quedado sin fuerza
	ld (09491h),a		;8f38   ; la guarda
	call pinta_fuerza		;8f3b   ; el marcador
	jp objeto_guarda		;8f3e   ; el veneno sigue ahi
veneno_vida:
	ld a,058h		;8f41   ; otra barra entera
	ld (09491h),a		;8f43   ; la barra, a tope
	ld hl,09492h		;8f46   ; las vidas
	dec (hl)			;8f49   ; a cambio de una vida
	jp m,fin_de_partida		;8f4a   ; no quedaban: se acabo la partida
	call pinta_fuerza		;8f4d
	jp objeto_guarda		;8f50

; ----------------------------------------------------------------------
; DATOS fuerza_de_antes: La fuerza que habia; 0x8E8C y 0x8F31 la escriben y
;   nadie la lee
;   0x8f53..0x8f54  (1 bytes)
DATA_fuerza_de_antes:
	defb 000h	; 8f53

; ----------------------------------------------------------------------
; DATOS pedal_cuenta: Cambia entre 0 y 1: la marca de la moto baja cada dos
;   vueltas
;   0x8f54..0x8f55  (1 bytes)
DATA_pedal_cuenta:
	defb 000h	; 8f54

; ======================================================================
; CODIGO 0x8f55..0x8fe3  (142 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Pone al dia las vidas y la marca de la fuerza.
; ----------------------------------------------------------------------
pinta_fuerza:
	call pinta_vidas		;8f55   ; las vidas
	ld a,(09491h)		;8f58   ; la fuerza
	ld de,01048h		;8f5b   ; el cero de la barra esta en X = 0x48 y la altura es 0x10
	add a,e			;8f5e
	ld e,a			;8f5f
	call pinta_marca_en		;8f60   ; mueve la marca
	ret			;8f63

; ----------------------------------------------------------------------
; HL = el dibujo A de la tabla de objetos.
; ----------------------------------------------------------------------
dibujo_objeto:
	ld e,a			;8f64
	ld d,000h		;8f65
	ld hl,08a94h		;8f67   ; la tabla de 26 dibujos
	add hl,de			;8f6a
	ld a,(hl)			;8f6b   ; la direccion del dibujo
	inc hl			;8f6c
	ld h,(hl)			;8f6d
	ld l,a			;8f6e
	ret			;8f6f

; ----------------------------------------------------------------------
; Pinta el objeto de 0x90B3 invirtiendo (salvo el ataud, clase 0x0B). IX = el dibujo, HL = el sitio.
; ----------------------------------------------------------------------
pinta_objeto:
	push af			;8f70
	ld a,(090b5h)		;8f71   ; el dibujo
	call dibujo_objeto		;8f74   ; HL = el dibujo
	ld de,(090b3h)		;8f77   ; el sitio
	pop af			;8f7b
	cp 00bh		;8f7c   ; el ataud tapa
	jr z,L_8F85		;8f7e   ; el ataud
	ld a,0aeh		;8f80   ; los demas invierten
	ld (0895bh),a		;8f82   ; a invertir
L_8F85:
	ld a,(090b8h)		;8f85   ; el color
	push de			;8f88
	push hl			;8f89
	call dibuja		;8f8a   ; lo pinta
	pop ix		;8f8d
	pop hl			;8f8f
	xor a			;8f90
	ld (0895bh),a		;8f91   ; otra vez tapando
	ret			;8f94

; ----------------------------------------------------------------------
; Busca un hueco libre en el marcador y mete el objeto. 0x90BB = 1 si cabe.
; ----------------------------------------------------------------------
mete_en_bolsillo:
	xor a			;8f95
	ld (090bbh),a		;8f96   ; de momento, no cabe
	ld b,001h		;8f99   ; B = numero de hueco
	ld hl,08d9fh		;8f9b   ; el primer hueco
	cp (hl)			;8f9e   ; el primero
	jr z,mete_aqui		;8f9f   ; libre
	inc b			;8fa1
	ld de,00003h		;8fa2   ; tres bytes por hueco
	add hl,de			;8fa5
	cp (hl)			;8fa6   ; el segundo
	jr z,mete_aqui		;8fa7   ; libre
	inc b			;8fa9
	add hl,de			;8faa
	cp (hl)			;8fab   ; el tercero
	ret nz			;8fac   ; los tres llenos
mete_aqui:
	ld a,001h		;8fad
	ld (090bbh),a		;8faf   ; cabe
	ld a,(090b6h)		;8fb2   ; la clase
	ld (hl),a			;8fb5   ; el hueco se queda con el
	inc hl			;8fb6
	ld a,(090b5h)		;8fb7   ; y la direccion del dibujo
	push hl			;8fba
	call dibujo_objeto		;8fbb   ; HL = el dibujo
	ex de,hl			;8fbe
	pop hl			;8fbf
	ld (hl),e			;8fc0   ; y lo apunta para poder borrarlo luego
	inc hl			;8fc1
	ld (hl),d			;8fc2
	ld (090b9h),de		;8fc3   ; y para pintarlo ahora

; ----------------------------------------------------------------------
; Pinta (o borra) en el hueco B del marcador el dibujo 0x90B9.
; ----------------------------------------------------------------------
pinta_bolsillo:
	ld hl,08fe3h		;8fc7   ; una entrada antes de la primera
L_8FCA:
	inc hl			;8fca
	inc hl			;8fcb
	djnz L_8FCA		;8fcc   ; baja por la tabla hasta el hueco
	ld e,(hl)			;8fce   ; X y altura
	inc hl			;8fcf
	ld d,(hl)			;8fd0
	ld hl,(090b9h)		;8fd1   ; el dibujo
	ld a,0aeh		;8fd4   ; invirtiendo: vale para pintar y para borrar
	ld (0895bh),a		;8fd6
	ld a,007h		;8fd9   ; blanco
	call dibuja		;8fdb   ; lo pinta en el marcador
	xor a			;8fde
	ld (0895bh),a		;8fdf
	ret			;8fe2

; ----------------------------------------------------------------------
; DATOS bolsillos_sitio0: El hueco 0 no existe
;   0x8fe3..0x8fe5  (2 bytes)
DATA_bolsillos_sitio0:
	defb 000h,000h	; 8fe3

; ----------------------------------------------------------------------
; DATOS bolsillos_sitio: X y altura de los tres huecos del marcador
;   0x8fe5..0x8feb  (6 bytes)
DATA_bolsillos_sitio:
	defb 032h,020h	; 8fe5
	defb 036h,020h	; 8fe7
	defb 032h,010h	; 8fe9

; ======================================================================
; CODIGO 0x8feb..0x908f  (164 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Gasta la llave de clase H y, si la llevaba, abre el muro L.
; ----------------------------------------------------------------------
gasta_llave:
	ld (090bdh),hl		;8feb   ; guarda la clase y el muro
	xor a			;8fee
	ld (090bbh),a		;8fef   ; de momento, no la lleva
	ld a,h			;8ff2   ; la busca en los tres huecos
	ld hl,08d9fh		;8ff3   ; los huecos
	ld de,00003h		;8ff6   ; tres bytes por hueco
	ld b,001h		;8ff9
	cp (hl)			;8ffb
	jr z,gasta_esta		;8ffc   ; en el primero
	add hl,de			;8ffe
	inc b			;8fff
	cp (hl)			;9000
	jr z,gasta_esta		;9001   ; en el segundo
	add hl,de			;9003
	inc b			;9004
	cp (hl)			;9005   ; en el tercero
	ret nz			;9006   ; no la lleva
gasta_esta:
	ld a,001h		;9007   ; la llevaba
	ld (090bbh),a		;9009   ; la llevaba
	ld (hl),000h		;900c   ; hueco libre
	inc hl			;900e
	ld e,(hl)			;900f   ; la direccion de su dibujo
	inc hl			;9010
	ld d,(hl)			;9011
	ld (090b9h),de		;9012   ; su dibujo
	call pinta_bolsillo		;9016   ; lo borra del marcador
	ld a,(090bdh)		;9019   ; el muro, desde 0
	dec a			;901c

; ----------------------------------------------------------------------
; Abre el muro A: cuatro pasadas sobre sus casillas, y cada una pinta otro dibujo y las deja libres.
; ----------------------------------------------------------------------
abre_muro:
	ld hl,090bfh		;901d   ; cuatro bytes por muro
	add a,a			;9020
	add a,a			;9021
	ld e,a			;9022
	ld d,000h		;9023
	add hl,de			;9025   ; columna
	ld e,(hl)			;9026
	inc hl			;9027
	ld d,(hl)			;9028   ; fila
	inc hl			;9029
	ld c,(hl)			;902a   ; ancho
	inc hl			;902b
	ld b,(hl)			;902c   ; y alto, en casillas
	ld hl,0ceceh		;902d   ; el primero de cuatro dibujos de 16 x 16
	ld a,004h		;9030   ; cuatro pasadas
muro_pasada:
	push af			;9032
	push bc			;9033
	push hl			;9034
	push de			;9035
muro_fila:
	push bc			;9036
	push de			;9037
muro_casilla:
	push bc			;9038
	push de			;9039
	push hl			;903a
	sla e		;903b   ; columna por 2: X en pasos de 4 pixeles
	ld a,d			;903d   ; fila por 8
	add a,a			;903e
	add a,a			;903f
	add a,a			;9040
	ld b,a			;9041   ; fila por 8
	ld a,0b0h		;9042   ; la altura
	sub b			;9044
	ld d,a			;9045
	ld a,047h		;9046   ; blanco, y se puede pasar
	ld (hl),001h		;9048   ; le cambia el tamano al dibujo: 1 x 1. Solo se ve su primera casilla
	inc hl			;904a
	ld (hl),001h		;904b   ; 1 x 1 casillas
	dec hl			;904d
	call dibuja		;904e   ; pinta la casilla
	pop hl			;9051
	pop de			;9052   ; la casilla de al lado
	inc e			;9053
	pop bc			;9054
	dec c			;9055   ; menos casillas
	jr nz,muro_casilla		;9056   ; todo el ancho
	pop de			;9058
	inc d			;9059   ; la fila de abajo
	pop bc			;905a
	djnz muro_fila		;905b   ; todo el alto
	ld bc,02710h		;905d   ; una espera
L_9060:
	dec c			;9060
	jr nz,L_9060		;9061
	djnz L_9060		;9063
	ld a,005h		;9065   ; sonido 5
	call sonido		;9067   ; suena
	pop de			;906a
	pop hl			;906b
	ld bc,00022h		;906c   ; el dibujo siguiente
	add hl,bc			;906f
	pop bc			;9070
	pop af			;9071
	dec a			;9072   ; una pasada menos
	jr nz,muro_pasada		;9073   ; la pasada siguiente
	ret			;9075

; ----------------------------------------------------------------------
; Al entrar en la pantalla: pinta los objetos que queden, y los muros que ya se abrieron.
; ----------------------------------------------------------------------
objetos_al_entrar:
	inc hl			;9076
L_9077:
	push bc			;9077
	ld de,090b3h		;9078   ; copia la ficha
	ld bc,00006h		;907b
	ldir		;907e   ; seis bytes
	push hl			;9080
	ld a,(090b7h)		;9081   ; el estado
	or a			;9084   ; 0: ya se cogio
	jr z,$+17		;9085
	call pinta_objeto		;9087   ; sigue ahi
L_908A:
	pop hl			;908a
	pop bc			;908b
	djnz L_9077		;908c   ; el objeto siguiente
	ret			;908e

; ----------------------------------------------------------------------
; DATOS clases_cerradura: Las clases que son cerraduras, en el orden de sus
;   muros
;   0x908f..0x9096  (7 bytes)
DATA_clases_cerradura:
	defb 005h,006h,007h,008h,00ah,010h,012h	; 908f

; ======================================================================
; CODIGO 0x9096..0x90b3  (29 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El objeto ya no esta: si era una cerradura, el muro hay que volver a abrirlo.
; ----------------------------------------------------------------------
muro_ya_abierto:
	ld a,(090b6h)		;9096   ; su clase
	ld bc,007ffh		;9099   ; B = 7 clases, C cuenta desde -1
	ld hl,0908fh		;909c   ; las siete
L_909F:
	inc c			;909f
	cp (hl)			;90a0   ; es esta?
	jr z,muro_ya		;90a1   ; si: C es el numero del muro
	inc hl			;90a3   ; la clase siguiente
	djnz L_909F		;90a4   ; la clase siguiente
	jr $-28		;90a6   ; no era una cerradura
muro_ya:
	push bc			;90a8
	call 00044h		;90a9   ; BIOS ENASCR - Displays the screen | enciende la imagen: se ve otra vez como se abre
	pop bc			;90ac
	ld a,c			;90ad
	call abre_muro		;90ae   ; abre el muro C
	jr $-39		;90b1

; ----------------------------------------------------------------------
; DATOS objeto_ficha: El objeto que se mira: X, altura, dibujo, clase, estado
;   y color
;   0x90b3..0x90b9  (6 bytes)
DATA_objeto_ficha:
	defb 000h,000h,000h,000h,000h,000h	; 90b3

; ----------------------------------------------------------------------
; DATOS objeto_dibujo: Direccion del dibujo que se pinta o se borra en el
;   marcador
;   0x90b9..0x90bb  (2 bytes)
DATA_objeto_dibujo:
	defw 00000h	; 90b9

; ----------------------------------------------------------------------
; DATOS ha_podido: 1 si cabia en el marcador, o si llevaba la llave
;   0x90bb..0x90bc  (1 bytes)
DATA_ha_podido:
	defb 000h	; 90bb

; ----------------------------------------------------------------------
; DATOS libre_90BC: Un byte que no usa ninguna instruccion
;   0x90bc..0x90bd  (1 bytes)
DATA_libre_90BC:
	defb 000h	; 90bc

; ----------------------------------------------------------------------
; DATOS muro_y_clase: El muro que se abre y la clase de su llave
;   0x90bd..0x90bf  (2 bytes)
DATA_muro_y_clase:
	defb 000h,000h	; 90bd

; ----------------------------------------------------------------------
; DATOS muros: Los siete muros: columna, fila, ancho y alto en casillas
;   0x90bf..0x90db  (28 bytes)
DATA_muros:
	defb 000h,004h,002h,002h	; 90bf
	defb 011h,000h,004h,002h	; 90c3
	defb 01eh,004h,002h,002h	; 90c7
	defb 01eh,002h,002h,00ch	; 90cb
	defb 01ah,000h,004h,001h	; 90cf
	defb 012h,00fh,004h,001h	; 90d3
	defb 019h,004h,002h,009h	; 90d7

; ----------------------------------------------------------------------
; DATOS libre_90DB: Ocho bytes sin sentido que quedan detras de los siete
;   muros; ninguna instruccion los usa
;   0x90db..0x90e3  (8 bytes)
DATA_libre_90DB:
	defb 000h,0fdh,002h,0fdh,070h,001h,000h,00ah	; 90db  ....p...

; ======================================================================
; CODIGO 0x90e3..0x91ad  (202 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La moto, en la pantalla (12,10): hay que pulsar derecha e izquierda alternando para subir la marca de 0x40 a 0x58. Si baja a 0, se
; acaba la partida; si llega, Phantomas sale volando.
; ----------------------------------------------------------------------
moto:
	call monta_sprites		;90e3   ; monta los sprites
	ld a,0e6h		;90e6   ; Phantomas, fuera de la vista (altura 0xE6)
	ld (0960ch),a		;90e8   ; la altura de su ficha
	ld iy,0960bh		;90eb
	call pinta_sprite		;90ef   ; y lo quita de la vista
	call 00044h		;90f2   ; BIOS ENASCR - Displays the screen | ENASCR
	ld a,040h		;90f5   ; la marca empieza en 0x40
	ld (091afh),a		;90f7   ; la de ahora
	ld (091aeh),a		;90fa   ; y la de antes
	call moto_marca		;90fd   ; la marca, en su sitio
	call pinta_moto		;9100   ; el primer dibujo
	xor a			;9103   ; empieza la derecha
	ld (091b0h),a		;9104
moto_vuelta:
	ld a,(091b0h)		;9107   ; a que lado toca
	or a			;910a
	jr z,moto_toca_derecha		;910b   ; toca la derecha
	call lee_mandos		;910d   ; toca izquierda (bit 2)
	and 004h		;9110
	jr nz,moto_toca_izquierda		;9112   ; pulsada: sube
moto_baja:
	ld a,(091afh)		;9114   ; la marca de antes, para borrarla
	ld (091aeh),a		;9117
	ld a,(08f54h)		;911a   ; una vuelta si y otra no
	dec a			;911d
	and 001h		;911e
	ld (08f54h),a		;9120   ; 0 o 1
	jr nz,moto_espera		;9123
	ld a,(091afh)		;9125   ; toca bajar
	dec a			;9128   ; la marca baja
	ld (091afh),a		;9129
	jr nz,moto_espera		;912c   ; aun no ha llegado a cero
	call moto_marca		;912e   ; a cero
	jp fin_de_partida		;9131   ; se acabo la partida
moto_toca_izquierda:
	call lee_mandos		;9134
	and 008h		;9137   ; la derecha (bit 3), a la vez, no vale
	jr nz,moto_baja		;9139
	xor a			;913b
moto_sube:
	ld (091b0h),a		;913c   ; la proxima, el otro lado
	ld a,(091afh)		;913f   ; la de antes
	ld (091aeh),a		;9142
	inc a			;9145   ; la marca sube
	ld (091afh),a		;9146   ; la nueva
	cp 058h		;9149   ; 88 es el tope: a volar
	jp nc,vuelo		;914b   ; ha llegado arriba: el vuelo
	jr moto_espera		;914e
moto_toca_derecha:
	call lee_mandos		;9150   ; toca la derecha (bit 3)
	and 008h		;9153
	jr z,moto_baja		;9155
	call lee_mandos		;9157   ; y la izquierda (bit 2), a la vez, no vale
	and 004h		;915a
	jr nz,moto_baja		;915c
	ld a,001h		;915e   ; la proxima, la izquierda
	jr moto_sube		;9160
moto_espera:
	ld bc,01770h		;9162   ; 6000 vueltas de espera
L_9165:
	dec bc			;9165
	ld a,b			;9166
	or c			;9167
	jr nz,L_9165		;9168   ; la espera
	ld a,003h		;916a   ; el ruido del motor
	ld hl,00030h		;916c   ; un ruido grave
	call golpes		;916f   ; el motor
	call moto_marca		;9172   ; la marca
	ld a,(091adh)		;9175   ; el dibujo siguiente, de cuatro
	inc a			;9178
	and 003h		;9179
	ld (091adh),a		;917b
	call pinta_moto		;917e   ; la pinta
	jp moto_vuelta		;9181

; ----------------------------------------------------------------------
; Mueve la marca de la moto por la barra de la fuerza.
; ----------------------------------------------------------------------
moto_marca:
	ld de,01048h		;9184   ; la de antes
	ld a,(091aeh)		;9187   ; la posicion que toca
	add a,e			;918a
	ld e,a			;918b
	call pinta_marca_en		;918c   ; mueve el sprite de la marca
	ld a,(091afh)		;918f
	ld (091aeh),a		;9192   ; para la proxima vez
	ret			;9195

; ----------------------------------------------------------------------
; Pinta la moto: cuatro dibujos de 0x52 bytes.
; ----------------------------------------------------------------------
pinta_moto:
	ld hl,0d5a6h		;9196   ; un dibujo antes del primero
	ld de,00052h		;9199   ; 82 bytes por dibujo
	ld a,(091adh)		;919c
	inc a			;919f
	ld b,a			;91a0
L_91A1:
	add hl,de			;91a1   ; hasta el que toca
	djnz L_91A1		;91a2
	ld de,05002h		;91a4   ; altura 0x50, X = 2
	ld a,006h		;91a7   ; amarillo, y no se puede pasar
	call dibuja		;91a9   ; la pinta entera
	ret			;91ac

; ----------------------------------------------------------------------
; DATOS moto_dibujo: Cual de los cuatro dibujos de la moto toca
;   0x91ad..0x91ae  (1 bytes)
DATA_moto_dibujo:
	defb 001h	; 91ad

; ----------------------------------------------------------------------
; DATOS moto_marca_antes: La marca que esta pintada
;   0x91ae..0x91af  (1 bytes)
DATA_moto_marca_antes:
	defb 000h	; 91ae

; ----------------------------------------------------------------------
; DATOS moto_marca_ahora: La marca
;   0x91af..0x91b0  (1 bytes)
DATA_moto_marca_ahora:
	defb 000h	; 91af

; ----------------------------------------------------------------------
; DATOS moto_lado: 0: toca la derecha; 1: toca la izquierda
;   0x91b0..0x91b1  (1 bytes)
DATA_moto_lado:
	defb 000h	; 91b0

; ======================================================================
; CODIGO 0x91b1..0x9207  (86 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Phantomas sale volando: ocho tramos de 0x9207.
; ----------------------------------------------------------------------
vuelo:
	ld (09491h),a		;91b1   ; la fuerza, a tope
	ld hl,0500ch		;91b4   ; empieza en X = 12, altura 0x50
	ld (0960bh),hl		;91b7   ; la ficha de Phantomas
	ld hl,00f02h		;91ba   ; forma 2, blanco
	ld (09610h),hl		;91bd   ; forma y color
	ld hl,0961bh		;91c0
	ld (09619h),hl		;91c3   ; el primer sprite
	call moto_marca		;91c6   ; la marca, en su sitio
	call moto_marca		;91c9
	ld a,008h		;91cc   ; el dibujo 8: saltando a la derecha
	call dibujo_phantomas		;91ce   ; el dibujo de saltar
	ld iy,0960bh		;91d1
	call pinta_sprite		;91d5   ; aparece Phantomas
	ld b,008h		;91d8   ; ocho tramos
	ld hl,09207h		;91da   ; la tabla de tramos
vuelo_tramo:
	push bc			;91dd
	ld c,(hl)			;91de   ; lo que sube en cada paso
	inc hl			;91df
	ld b,(hl)			;91e0   ; y cuantos pasos
	inc hl			;91e1
	push hl			;91e2
vuelo_paso:
	push bc			;91e3
	inc (iy+000h)		;91e4   ; un paso a la derecha
	ld a,c			;91e7
	add a,(iy+001h)		;91e8   ; y lo que toque hacia arriba o hacia abajo
	ld (iy+001h),a		;91eb   ; la altura nueva
	call pinta_sprite		;91ee   ; lo mueve
	ld bc,01000h		;91f1   ; espera
L_91F4:
	dec bc			;91f4
	ld a,b			;91f5
	or c			;91f6
	jr nz,L_91F4		;91f7
	pop bc			;91f9
	djnz vuelo_paso		;91fa   ; todos los pasos del tramo
	pop hl			;91fc
	pop bc			;91fd
	djnz vuelo_tramo		;91fe   ; los ocho tramos
	ld hl,(0960bh)		;9200   ; aqui volvera si pierde una vida
	ld (0a5aah),hl		;9203
	ret			;9206

; ----------------------------------------------------------------------
; DATOS vuelo_tramos: Los ocho tramos del vuelo: cuanto sube por paso y
;   cuantos pasos (42 en total)
;   0x9207..0x9217  (16 bytes)
DATA_vuelo_tramos:
	defb 008h,002h	; 9207
	defb 006h,003h	; 9209
	defb 004h,005h	; 920b
	defb 002h,00bh	; 920d
	defb 0feh,00bh	; 920f
	defb 0fch,005h	; 9211
	defb 0fah,003h	; 9213
	defb 0f8h,002h	; 9215

; ======================================================================
; CODIGO 0x9217..0x9476  (607 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Borra el mapa de choques: todo libre.
; ----------------------------------------------------------------------
borra_choques:
	ld hl,07e00h		;9217
	ld de,07e01h		;921a   ; copia hacia delante
	ld bc,002ffh		;921d   ; 24 filas de 32
	ld (hl),l			;9220   ; HL acaba en 0x00: el valor que se copia
	ldir		;9221
	ret			;9223

; ----------------------------------------------------------------------
; Empieza una partida: todo como al principio.
; ----------------------------------------------------------------------
partida_nueva:
	call pinta_marcador		;9224   ; el marcador, entero
	call borra_choques		;9227   ; todo libre
	xor a			;922a
	ld hl,08d9eh		;922b   ; vacia la rueda y los tres huecos: diez bytes. La cruz, el martillo y la estaca (0x8F2A) se quedan como estaban
	ld b,00ah		;922e
L_9230:
	ld (hl),a			;9230   ; los diez
	inc hl			;9231
	djnz L_9230		;9232
	ld (0a5a2h),a		;9234   ; no salta
	ld (0948ah),a		;9237   ; mira a la derecha
	ld (08f2dh),a		;923a   ; ninguna ventana abierta
	ld (09506h),a		;923d   ; columna 0
	ld (09492h),a		;9240   ; cero vidas de reserva
	ld a,008h		;9243   ; fila 8
	ld (09507h),a		;9245   ; y con la columna 0, la pantalla (0,8)
	ld hl,05804h		;9248   ; X = 4, altura 0x58
	ld (0960bh),hl		;924b   ; ahi aparece
	ld a,h			;924e
	ld (09491h),a		;924f   ; la fuerza, a tope: 0x58

; ----------------------------------------------------------------------
; Repasa las 95 pantallas y devuelve cada cosa a su sitio.
; ----------------------------------------------------------------------
	ld hl,04000h		;9252   ; la primera pantalla
	ld b,05fh		;9255   ; 95 pantallas
repasa_pantalla:
	push bc			;9257
	push hl			;9258
	inc hl			;9259
	inc hl			;925a   ; el tercer byte
	ld e,(hl)			;925b   ; el tamano
	ld d,000h		;925c
	push de			;925e
	inc hl			;925f   ; la primera lista: 6 bytes por tira
	ld a,(hl)			;9260
	add a,a			;9261
	ld e,a			;9262
	add a,a			;9263
	add a,e			;9264
	ld e,a			;9265   ; 6 por el numero de tiras
	add hl,de			;9266   ; se salta las tiras
	inc hl			;9267   ; la segunda: 4 por dibujo
	ld a,(hl)			;9268
	add a,a			;9269
	add a,a			;926a
	ld e,a			;926b   ; 4 por el numero de dibujos
	add hl,de			;926c   ; se salta los dibujos
	inc hl			;926d   ; la tercera: 8 por enemigo
	ld a,(hl)			;926e
	add a,a			;926f
	add a,a			;9270
	add a,a			;9271
	ld e,a			;9272   ; 8 por el numero de enemigos
	add hl,de			;9273   ; se salta los enemigos
	inc hl			;9274   ; la cuarta: lo que cae
	ld b,(hl)			;9275
	xor a			;9276
	cp b			;9277
	jr z,repasa_dardos		;9278   ; no cae nada
	inc hl			;927a
repasa_cae:
	ld (hl),000h		;927b   ; en el techo
	inc hl			;927d
	inc hl			;927e
	push hl			;927f
	inc hl			;9280
	inc hl			;9281
	ld a,(hl)			;9282   ; la altura del principio
	pop hl			;9283
	ld (hl),a			;9284   ; otra vez arriba
	ld de,00005h		;9285
	add hl,de			;9288
	djnz repasa_cae		;9289   ; el siguiente
	dec hl			;928b
repasa_dardos:
	inc hl			;928c   ; dardos, 4 bytes
	ld a,(hl)			;928d
	add a,a			;928e
	add a,a			;928f
	ld e,a			;9290
	add hl,de			;9291   ; se salta los dardos
	inc hl			;9292   ; ascensores, 6 bytes: estos no se devuelven a su sitio
	ld a,(hl)			;9293
	add a,a			;9294
	ld e,a			;9295
	add a,a			;9296
	add a,e			;9297
	ld e,a			;9298   ; 6 por ascensor
	add hl,de			;9299   ; se salta los ascensores
	inc hl			;929a
	ld b,002h		;929b   ; rayos y fuegos: dos listas de 5 bytes
repasa_reloj:
	ld a,(hl)			;929d
	add a,a			;929e
	add a,a			;929f
	add a,(hl)			;92a0
	ld e,a			;92a1
	add hl,de			;92a2   ; se salta la lista
	inc hl			;92a3
	djnz repasa_reloj		;92a4   ; la otra lista
	ld b,(hl)			;92a6   ; los cerrojos
	xor a			;92a7
	cp b			;92a8
	jr z,repasa_objetos		;92a9   ; no hay cerrojos
	inc hl			;92ab
	ld (hl),b			;92ac   ; los que quedan son todos otra vez
	inc hl			;92ad
	inc hl			;92ae
repasa_cerrojo:
	inc hl			;92af
	ld (hl),001h		;92b0   ; encendido
	ld de,00003h		;92b2
	add hl,de			;92b5
	djnz repasa_cerrojo		;92b6   ; el siguiente
repasa_objetos:
	inc hl			;92b8
	ld b,(hl)			;92b9
	xor a			;92ba
	cp b			;92bb
	jr z,repasa_siguiente		;92bc   ; no hay objetos
repasa_objeto:
	ld de,00005h		;92be
	add hl,de			;92c1
	ld (hl),001h		;92c2   ; otra vez ahi
	inc hl			;92c4
	djnz repasa_objeto		;92c5   ; el siguiente
repasa_siguiente:
	pop de			;92c7
	pop hl			;92c8
	pop bc			;92c9
	add hl,de			;92ca   ; la pantalla siguiente
	dec b			;92cb
	jp nz,repasa_pantalla		;92cc   ; las 95

; ----------------------------------------------------------------------
; Entra en la pantalla de 0x9506 y 0x9507: la busca desde la primera.
; ----------------------------------------------------------------------
entra_en_pantalla:
	ld ix,04000h		;92cf   ; la primera
busca_pantalla:
	ld a,(09506h)		;92d3
	cp (ix+000h)		;92d6   ; la columna
	jr nz,busca_siguiente		;92d9   ; no es
	ld a,(09507h)		;92db
	cp (ix+001h)		;92de   ; la fila
	jr z,pantalla_encontrada		;92e1   ; esta es
busca_siguiente:
	ld c,(ix+002h)		;92e3   ; el tamano lleva a la siguiente. Si la pantalla no existe, esto no acaba nunca
	ld b,000h		;92e6
	add ix,bc		;92e8
	jr busca_pantalla		;92ea   ; prueba con la siguiente
pantalla_encontrada:
	inc ix		;92ec   ; se salta columna, fila y tamano
	inc ix		;92ee
	inc ix		;92f0
	push ix		;92f2
	pop hl			;92f4
	jp monta_pantalla		;92f5

; ----------------------------------------------------------------------
; Pasa a otra pantalla.
; ----------------------------------------------------------------------
cambia_de_pantalla:
	call borra_juego		;92f8
	jp entra_en_pantalla		;92fb   ; busca y monta la nueva

; ----------------------------------------------------------------------
; Borra las 16 filas de arriba y el mapa de choques.
; ----------------------------------------------------------------------
borra_juego:
	call borra_choques		;92fe
	ld hl,(0f3cbh)		;9301   ; GRPCGP
	ld bc,01000h		;9304   ; 4096 bytes: 16 filas
	xor a			;9307
	call 00056h		;9308   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ld hl,(0f3c9h)		;930b   ; GRPCOL
	ld a,0f1h		;930e   ; blanco sobre negro
	ld bc,01000h		;9310   ; 4096 bytes: 16 filas
	jp 00056h		;9313   ; BIOS FILVRM - Fills VRAM with value | FILVRM, y vuelve

; ----------------------------------------------------------------------
; Monta la pantalla: pinta el fondo y apunta donde empieza cada una de sus listas.
; ----------------------------------------------------------------------
monta_pantalla:
	push hl			;9316
	call tiras		;9317   ; las tiras
	pop hl			;931a   ; 6 bytes por tira
	ld a,(hl)			;931b
	add a,a			;931c
	ld e,a			;931d
	add a,a			;931e
	add a,e			;931f
	ld d,000h		;9320
	ld e,a			;9322
	inc hl			;9323
	add hl,de			;9324   ; detras de las tiras
	push hl			;9325
	call sueltos		;9326   ; los dibujos sueltos
	pop hl			;9329
	ld a,(hl)			;932a
	add a,a			;932b
	add a,a			;932c
	ld e,a			;932d
	ld d,000h		;932e
	add hl,de			;9330   ; detras de los dibujos
	inc hl			;9331
	ld (09486h),hl		;9332   ; los enemigos
	ld a,(hl)			;9335
	add a,a			;9336
	add a,a			;9337
	add a,a			;9338
	ld e,a			;9339
	add hl,de			;933a   ; 8 bytes por enemigo
	inc hl			;933b
	ld (09484h),hl		;933c   ; lo que cae
	ld a,(hl)			;933f
	add a,a			;9340
	add a,a			;9341
	add a,a			;9342
	sub (hl)			;9343   ; 8 menos 1: 7 bytes por cada cosa que cae
	ld e,a			;9344
	add hl,de			;9345
	inc hl			;9346
	ld (09480h),hl		;9347   ; los dardos
	ld a,(hl)			;934a
	add a,a			;934b
	add a,a			;934c
	ld e,a			;934d
	add hl,de			;934e   ; 4 bytes por dardo
	inc hl			;934f
	ld (0947ah),hl		;9350   ; los ascensores
	ld a,(hl)			;9353
	add a,a			;9354
	ld e,a			;9355
	add a,a			;9356
	add a,e			;9357
	ld e,a			;9358
	add hl,de			;9359   ; 6 por ascensor
	inc hl			;935a
	ld (0947eh),hl		;935b   ; los rayos
	ld a,(hl)			;935e
	add a,a			;935f
	add a,a			;9360
	add a,(hl)			;9361
	ld e,a			;9362
	add hl,de			;9363   ; 5 por rayo
	inc hl			;9364
	ld (0947ch),hl		;9365   ; los fuegos
	ld a,(hl)			;9368
	add a,a			;9369
	add a,a			;936a
	add a,(hl)			;936b
	ld e,a			;936c
	add hl,de			;936d   ; 5 por fuego
	inc hl			;936e
	ld (09476h),hl		;936f   ; los cerrojos
	ld a,(hl)			;9372
	add a,a			;9373
	jr z,L_937C		;9374   ; si no hay, un solo byte; si hay, 4 mas 4 por cerrojo
	add a,a			;9376
	ld e,a			;9377
	inc hl			;9378
	add hl,de			;9379
	inc hl			;937a
	inc hl			;937b
L_937C:
	inc hl			;937c
	ld (09478h),hl		;937d   ; los objetos
	jp empieza_pantalla		;9380   ; todo apuntado

; ----------------------------------------------------------------------
; Las tiras: un dibujo repetido en fila, cambiando de uno a otro de su grupo.
; ----------------------------------------------------------------------
tiras:
	ld a,(hl)			;9383
	or a			;9384   ; no hay tiras
	ret z			;9385
	inc hl			;9386
tira:
	push af			;9387
	xor a			;9388   ; empieza por el primero del grupo
	ld (0949ch),a		;9389
	ld de,09494h		;938c   ; copia: X, altura, grupo, direccion, veces y color
	ld bc,00006h		;938f   ; seis bytes
	ldir		;9392
	push hl			;9394
	call tira_trozo		;9395   ; la pinta
	pop hl			;9398
	pop af			;9399
	dec a			;939a
	jr nz,tira		;939b   ; la tira siguiente
	ret			;939d

; ----------------------------------------------------------------------
; Pinta un trozo de la tira y pasa al siguiente.
; ----------------------------------------------------------------------
tira_trozo:
	ld a,(09496h)		;939e
	inc a			;93a1
	ld b,a			;93a2   ; suma los tamanos de los grupos anteriores
	xor a			;93a3
	ld hl,094f5h		;93a4   ; los tamanos de los grupos
tira_suma:
	ld c,(hl)			;93a7
	add a,c			;93a8   ; y se queda en A la suma
	inc hl			;93a9
	djnz tira_suma		;93aa
	ld c,(hl)			;93ac   ; cuantos dibujos tiene este
	inc a			;93ad   ; desde 1
	ld b,a			;93ae
	ld hl,094a3h		;93af   ; la tabla de los dibujos
tira_grupo:
	inc hl			;93b2
	inc hl			;93b3
	djnz tira_grupo		;93b4
	dec hl			;93b6
	dec hl			;93b7
	inc c			;93b8
	ld a,(0949ch)		;93b9   ; el siguiente del grupo
	inc a			;93bc
	ld (0949ch),a		;93bd   ; queda apuntado
	cp c			;93c0   ; pasado el ultimo, el primero
	jr nz,tira_dibujo		;93c1   ; vale
	ld a,001h		;93c3
	ld (0949ch),a		;93c5   ; vuelve al primero
tira_dibujo:
	ld b,a			;93c8
tira_avanza:
	inc hl			;93c9
	inc hl			;93ca
	djnz tira_avanza		;93cb
	dec hl			;93cd
	dec hl			;93ce
	ld e,(hl)			;93cf   ; la direccion del dibujo
	inc hl			;93d0
	ld d,(hl)			;93d1
	ex de,hl			;93d2
	ld c,(hl)			;93d3   ; el ancho y el alto
	inc hl			;93d4
	ld b,(hl)			;93d5   ; el alto
	push bc			;93d6
	dec hl			;93d7
	ld de,(09494h)		;93d8   ; donde
	ld a,(09499h)		;93dc   ; el color
	call dibuja		;93df   ; lo pinta
	pop bc			;93e2
	ld hl,(09494h)		;93e3
	ld a,(09497h)		;93e6   ; hacia donde sigue
	or a			;93e9   ; 0: a la derecha
	jr z,tira_derecha		;93ea   ; hacia la derecha
	cp 001h		;93ec   ; 1: hacia abajo
	jr z,tira_abajo		;93ee   ; hacia abajo
	cp 002h		;93f0   ; 2: en diagonal, hacia arriba y a la izquierda
	jr z,tira_sube_izquierda		;93f2   ; en diagonal
	inc l			;93f4   ; 3: en diagonal, hacia arriba y a la derecha
	inc l			;93f5
	jr tira_sube		;93f6
tira_derecha:
	ld a,c			;93f8
	add a,a			;93f9   ; el ancho, en pasos de 4 pixeles
	add a,l			;93fa
	ld l,a			;93fb   ; mas a la derecha
	jr tira_guarda		;93fc
tira_abajo:
	ld a,b			;93fe
	add a,a			;93ff   ; el alto, por 8
	add a,a			;9400
	add a,a			;9401
	neg		;9402   ; hacia abajo
	jr tira_altura		;9404
tira_sube_izquierda:
	dec l			;9406   ; 8 pixeles a la izquierda
	dec l			;9407
tira_sube:
	ld a,b			;9408
	add a,a			;9409
	add a,a			;940a
	add a,a			;940b
tira_altura:
	add a,h			;940c
	ld h,a			;940d   ; la altura nueva
tira_guarda:
	ld (09494h),hl		;940e
	ld a,(09498h)		;9411
	dec a			;9414   ; una menos
	ld (09498h),a		;9415   ; las que quedan
	jp nz,tira_trozo		;9418   ; el trozo siguiente
	ret			;941b

; ----------------------------------------------------------------------
; Los dibujos sueltos: X, altura, numero y color.
; ----------------------------------------------------------------------
sueltos:
	ld a,(hl)			;941c
	or a			;941d   ; no hay
	ret z			;941e
suelto:
	push af			;941f
	inc hl			;9420
	ld e,(hl)			;9421   ; X y altura
	inc hl			;9422
	ld d,(hl)			;9423
	inc hl			;9424
	ld a,(hl)			;9425   ; el numero
	add a,a			;9426
	ld c,a			;9427
	ld b,000h		;9428
	push hl			;942a
	ld hl,08a02h		;942b   ; la tabla de los dibujos fijos
	add hl,bc			;942e
	ld a,(hl)			;942f   ; la direccion del dibujo
	inc hl			;9430
	ld h,(hl)			;9431
	ld l,a			;9432
	pop bc			;9433
	inc bc			;9434
	ld a,(bc)			;9435   ; el color
	push bc			;9436
	call dibuja		;9437   ; lo pinta
	pop hl			;943a
	pop af			;943b
	dec a			;943c
	jr nz,suelto		;943d   ; el siguiente
	ret			;943f

; ----------------------------------------------------------------------
; Apunta en el mapa de choques un rectangulo del tamano del dibujo HL. El bit 6 de A dice si se puede pasar.
; ----------------------------------------------------------------------
apunta_choques:
	push af			;9440
	push de			;9441
	push hl			;9442
	push af			;9443
	push hl			;9444
	call casilla		;9445   ; HL = su casilla
	ex de,hl			;9448
	pop hl			;9449
	ld c,(hl)			;944a   ; ancho y alto
	inc hl			;944b
	ld b,(hl)			;944c
	ex de,hl			;944d
	pop af			;944e
	and 0c0h		;944f   ; el bit 6 (el brillo del Spectrum), al reves: 0x40 = obstaculo
	xor 040h		;9451
	ld de,00020h		;9453   ; 32 casillas por fila
apunta_fila:
	push bc			;9456
	push hl			;9457
apunta_casilla:
	ld (hl),a			;9458   ; 0x40 u 0
	inc hl			;9459
	dec c			;945a
	jr nz,apunta_casilla		;945b   ; todo el ancho
	pop hl			;945d
	add hl,de			;945e   ; la fila de abajo
	pop bc			;945f
	djnz apunta_fila		;9460   ; todo el alto
	pop hl			;9462
	pop de			;9463
	pop af			;9464
	ret			;9465

; ----------------------------------------------------------------------
; HL = la casilla del mapa de choques que toca a la altura D y la X E.
; ----------------------------------------------------------------------
casilla:
	ld a,0b0h		;9466   ; de altura a linea
	sub d			;9468   ; linea / 8 por 8
	and 0f8h		;9469
	ld l,a			;946b
	ld h,000h		;946c
	add hl,hl			;946e   ; por 4: 32 por fila
	add hl,hl			;946f
	ld d,07eh		;9470   ; 0x7E00
	srl e		;9472   ; X entre 2: la columna
	add hl,de			;9474   ; HL = 0x7E00 + 32 x fila + columna
	ret			;9475

; ----------------------------------------------------------------------
; DATOS lista_cerrojos: Donde empieza, en la pantalla de ahora, la lista de
;   cerrojos
;   0x9476..0x9478  (2 bytes)
DATA_lista_cerrojos:
	defw 00000h	; 9476

; ----------------------------------------------------------------------
; DATOS lista_objetos: La de objetos
;   0x9478..0x947a  (2 bytes)
DATA_lista_objetos:
	defw 00000h	; 9478

; ----------------------------------------------------------------------
; DATOS lista_ascensores: La de ascensores
;   0x947a..0x947c  (2 bytes)
DATA_lista_ascensores:
	defw 00000h	; 947a

; ----------------------------------------------------------------------
; DATOS lista_fuegos: La de fuegos
;   0x947c..0x947e  (2 bytes)
DATA_lista_fuegos:
	defw 00000h	; 947c

; ----------------------------------------------------------------------
; DATOS lista_rayos: La de rayos
;   0x947e..0x9480  (2 bytes)
DATA_lista_rayos:
	defw 00000h	; 947e

; ----------------------------------------------------------------------
; DATOS lista_dardos: La de dardos
;   0x9480..0x9482  (2 bytes)
DATA_lista_dardos:
	defw 00000h	; 9480

; ----------------------------------------------------------------------
; DATOS libre_9482: Una palabra que no usa ninguna instruccion
;   0x9482..0x9484  (2 bytes)
DATA_libre_9482:
	defb 000h,000h	; 9482

; ----------------------------------------------------------------------
; DATOS lista_caen: La de lo que cae del techo
;   0x9484..0x9486  (2 bytes)
DATA_lista_caen:
	defw 00000h	; 9484

; ----------------------------------------------------------------------
; DATOS lista_enemigos: La de enemigos
;   0x9486..0x9488  (2 bytes)
DATA_lista_enemigos:
	defw 00000h	; 9486

; ----------------------------------------------------------------------
; DATOS libre_9488: Dos bytes sin uso
;   0x9488..0x948a  (2 bytes)
DATA_libre_9488:
	defb 000h,000h	; 9488

; ----------------------------------------------------------------------
; DATOS mira: Hacia donde mira Phantomas: 0 derecha, 1 izquierda
;   0x948a..0x948b  (1 bytes)
DATA_mira:
	defb 000h	; 948a

; ----------------------------------------------------------------------
; DATOS libre_948B: Dos bytes sin uso
;   0x948b..0x948d  (2 bytes)
DATA_libre_948B:
	defb 000h,000h	; 948b

; ----------------------------------------------------------------------
; DATOS paso: El paso de andar, 0 a 3
;   0x948d..0x948e  (1 bytes)
DATA_paso:
	defb 000h	; 948d

; ----------------------------------------------------------------------
; DATOS libre_948E: Tres bytes sin uso
;   0x948e..0x9491  (3 bytes)
DATA_libre_948E:
	defb 000h,000h,000h	; 948e

; ----------------------------------------------------------------------
; DATOS fuerza: La fuerza, 0 a 0x58
;   0x9491..0x9492  (1 bytes)
DATA_fuerza:
	defb 000h	; 9491

; ----------------------------------------------------------------------
; DATOS vidas: Las vidas de reserva; el marcador escribe solo la ultima cifra
;   0x9492..0x9493  (1 bytes)
DATA_vidas:
	defb 000h	; 9492

; ----------------------------------------------------------------------
; DATOS libre_9493: Un byte sin uso
;   0x9493..0x9494  (1 bytes)
DATA_libre_9493:
	defb 000h	; 9493

; ----------------------------------------------------------------------
; DATOS tira_ficha: La tira que se pinta: X, altura, grupo, direccion, veces y
;   color
;   0x9494..0x949a  (6 bytes)
DATA_tira_ficha:
	defb 000h,000h,000h,000h,000h,000h	; 9494

; ----------------------------------------------------------------------
; DATOS libre_949A: Dos bytes sin uso
;   0x949a..0x949c  (2 bytes)
DATA_libre_949A:
	defb 000h,000h	; 949a

; ----------------------------------------------------------------------
; DATOS tira_cual: Que dibujo del grupo toca, desde 1
;   0x949c..0x949d  (1 bytes)
DATA_tira_cual:
	defb 000h	; 949c

; ----------------------------------------------------------------------
; DATOS libre_949D: Seis bytes sin uso
;   0x949d..0x94a3  (6 bytes)
DATA_libre_949D:
	defb 000h,000h,000h,000h,000h,000h	; 949d

; ----------------------------------------------------------------------
; DATOS dibujos_tiras: Los dibujos de las tiras, grupo tras grupo
;   0x94a3..0x94f5  (82 bytes)
DATA_dibujos_tiras:
	defw 0b400h,0c4e8h,0c50ah,0c52ch,0c590h	; 94a3
	defw 0b422h,0c422h,0c464h,0c4a6h,0c54eh	; 94ad
	defw 0b6cch,0c836h,0c840h,0c84ah,0b63eh	; 94b7
	defw 0cb2ah,0cb6ch,0cbaeh,0cbf0h,0c886h	; 94c1
	defw 0c8a8h,0c8cah,0c8ech,0c90eh,0c930h	; 94cb
	defw 0c952h,0c974h,0c996h,0c9b8h,0c9dah	; 94d5
	defw 0c9fch,0ca1eh,0ca40h,0ca62h,0b8aah	; 94df
	defw 0b8bch,0b8f2h,0b8e0h,0ca84h,0caa6h	; 94e9
	defw 0cae8h	; 94f3  -> DATA_dibujo_CAE8

; ----------------------------------------------------------------------
; DATOS tamanos_grupos: Cuantos dibujos tiene cada grupo; el primer 0 es para
;   empezar a sumar
;   0x94f5..0x9505  (16 bytes)
DATA_tamanos_grupos:
	defb 000h,005h,005h,005h,004h,005h,005h,005h,001h,001h,001h,001h,001h,001h,001h,001h	; 94f5  ................

; ----------------------------------------------------------------------
; DATOS libre_9505: Un byte sin uso
;   0x9505..0x9506  (1 bytes)
DATA_libre_9505:
	defb 000h	; 9505

; ----------------------------------------------------------------------
; DATOS pantalla_actual: La pantalla: columna y fila del plano
;   0x9506..0x9508  (2 bytes)
DATA_pantalla_actual:
	defb 000h,000h	; 9506

; ----------------------------------------------------------------------
; DATOS cuantos_enemigos: Los enemigos de la pantalla
;   0x9508..0x9509  (1 bytes)
DATA_cuantos_enemigos:
	defb 000h	; 9508

; ----------------------------------------------------------------------
; DATOS fichas_dardos: Donde empiezan las fichas de los dardos
;   0x9509..0x950b  (2 bytes)
DATA_fichas_dardos:
	defw 00000h	; 9509

; ----------------------------------------------------------------------
; DATOS fichas: Las fichas de lo que se mueve, 16 bytes cada una: X, altura,
;   dibujo (2), estado, forma, color, tipo (o altura de disparo), velocidad,
;   cuadro, eje, limites (2), bytes por cuadro y sitio en 0x961B. En la cinta
;   hay restos que 0x99DF borra
;   0x950b..0x960b  (256 bytes)
DATA_fichas:
	defb 0fdh,002h,0ddh,000h,09dh,020h,0fdh,000h,0ffh,000h,0ffh,002h,075h,006h,0ffh,000h	; 950b  ..... ......u...
	defb 0fdh,002h,091h,002h,0abh,000h,0fdh,000h,0fdh,002h,005h,080h,009h,000h,0fdh,003h	; 951b  ................
	defb 07dh,002h,00dh,000h,0c9h,000h,0fdh,003h,07fh,000h,0c9h,000h,004h,003h,0fdh,030h	; 952b  }..............0
	defb 07dh,000h,009h,000h,005h,020h,0a1h,000h,001h,005h,07fh,000h,0fdh,000h,005h,000h	; 953b  }.... ..........
	defb 00dh,000h,0fdh,000h,0fdh,002h,00bh,000h,0a1h,000h,0fdh,002h,0fdh,000h,069h,002h	; 954b  ..............i.
	defb 081h,004h,0fdh,004h,0ffh,000h,03fh,002h,09dh,020h,0ffh,007h,0fdh,000h,0afh,000h	; 955b  ......?.. ......
	defb 0bdh,020h,0fdh,004h,0ffh,002h,0ffh,000h,00dh,070h,0fdh,010h,0fdh,002h,001h,000h	; 956b  . .......p......
	defb 08fh,050h,0ffh,010h,0ffh,08ah,000h,0a9h,000h,0ffh,020h,0fdh,002h,089h,000h,0adh	; 957b  .P........ .....
	defb 002h,0fdh,050h,0ffh,000h,089h,000h,081h,000h,0fdh,00ah,0fdh,000h,008h,000h,083h	; 958b  ..P.............
	defb 000h,0fdh,006h,0ffh,000h,0ceh,002h,0c9h,002h,0ffh,001h,0fdh,030h,060h,002h,001h	; 959b  ............0`..
	defb 000h,0fdh,002h,0ffh,077h,00ah,000h,059h,002h,0fdh,010h,0ffh,000h,0b1h,000h,080h	; 95ab  ....w..Y........
	defb 002h,0ffh,000h,0ffh,000h,0f5h,003h,0ffh,004h,0a9h,000h,08ch,000h,0ffh,000h,0fdh	; 95bb  ................
	defb 000h,001h,002h,08eh,000h,0fdh,000h,0fdh,002h,007h,000h,0bch,002h,0bdh,004h,0ffh	; 95cb  ................
	defb 034h,098h,002h,089h,002h,07fh,028h,0fdh,000h,080h,002h,085h,000h,0fdh,000h,0fdh	; 95db  4.....(.........
	defb 002h,085h,000h,0afh,000h,0bdh,006h,0fdh,020h,091h,002h,03bh,000h,0ffh,007h,0ffh	; 95eb  ........ ..;....
	defb 050h,08fh,002h,09fh,082h,000h,0adh,000h,00dh,074h,0fdh,012h,0fdh,000h,014h,000h	; 95fb  P........t......

; ----------------------------------------------------------------------
; DATOS ficha_phantomas: La ficha de Phantomas, igual que las otras
;   0x960b..0x961b  (16 bytes)
DATA_ficha_phantomas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 960b  ................

; ----------------------------------------------------------------------
; DATOS copia_sprites: La copia de la tabla de sprites: linea, X, patron y
;   color de los 32. En la cinta hay restos que 0x99CC borra
;   0x961b..0x969b  (128 bytes)
DATA_copia_sprites:
	defb 0d0h,000h,000h,00fh,0fdh,002h,00eh,000h,0c7h,001h,0fdh,08bh,0ffh,000h,0b5h,002h	; 961b  ................
	defb 08dh,004h,0fdh,014h,0fdh,000h,004h,002h,005h,020h,0fdh,002h,0fdh,002h,08fh,000h	; 962b  ......... ......
	defb 0b5h,000h,0fdh,001h,0fdh,034h,0fdh,003h,07dh,000h,005h,000h,055h,000h,07dh,002h	; 963b  .....4..}...U.}.
	defb 07dh,000h,045h,000h,000h,002h,07dh,01eh,0fdh,002h,001h,002h,007h,024h,0fdh,000h	; 964b  }.E...}......$..
	defb 0fdh,002h,08dh,002h,071h,002h,0fdh,004h,0fdh,002h,0a6h,000h,00dh,006h,0fdh,010h	; 965b  ....q...........
	defb 0fdh,002h,015h,000h,09bh,002h,0fdh,070h,0fdh,002h,0bdh,000h,0afh,006h,0ffh,010h	; 966b  .......p........
	defb 0ffh,000h,02fh,000h,07dh,03fh,002h,0ffh,000h,00ah,002h,058h,002h,0fdh,020h,0fdh	; 967b  ../.}?.....X.. .
	defb 000h,089h,000h,085h,000h,0fdh,000h,0fdh,000h,038h,000h,004h,000h,0fdh,001h,07dh	; 968b  .........8.....}

; ======================================================================
; CODIGO 0x969b..0x96b3  (24 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Pinta el sprite de la ficha IY: sube sus dibujos y sus atributos a la VRAM. Hay ocho formas, y en todas los sprites del VDP son de
; 16 x 16: los dibujos van por filas de casillas y hay que repartirlos en cuartos.
; ----------------------------------------------------------------------
pinta_sprite:
	ld l,(iy+00eh)		;969b   ; su sitio en la copia de la tabla de sprites
	ld h,(iy+00fh)		;969e
	push hl			;96a1
	pop ix		;96a2   ; IX = la copia
	ld e,(iy+005h)		;96a4   ; la forma
	ld d,000h		;96a7
	ld hl,096b3h		;96a9   ; la rutina de cada forma
	add hl,de			;96ac
	add hl,de			;96ad
	ld a,(hl)			;96ae   ; la direccion
	inc hl			;96af
	ld h,(hl)			;96b0
	ld l,a			;96b1
	jp (hl)			;96b2   ; a la suya

; ----------------------------------------------------------------------
; DATOS formas: Las ocho rutinas de 0x969B: 1x1, 2x1, 2x2, 2x3, 3x2, 4x2, 4x4
;   y 1x2 casillas
;   0x96b3..0x96c3  (16 bytes)
DATA_formas:
	defw 096e9h,09706h,0976dh,0992fh,097b3h,09855h,098b2h,0973ah	; 96b3

; ======================================================================
; CODIGO 0x96c3..0x9b71  (1198 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Pasa X y altura a la copia de la tabla de sprites.
; ----------------------------------------------------------------------
sprite_sitio:
	ld a,0b0h		;96c3   ; linea = 0xB0 - altura
	sub (iy+001h)		;96c5
	ld (ix+000h),a		;96c8   ; la linea
	ld a,(iy+000h)		;96cb
	add a,a			;96ce   ; X por 4
	add a,a			;96cf
	ld (ix+001h),a		;96d0   ; la X
	ret			;96d3

; ----------------------------------------------------------------------
; DE = los patrones del sprite en la VRAM, HL = el dibujo.
; ----------------------------------------------------------------------
sprite_patron:
	ld de,(0f3cfh)		;96d4   ; PATBAS: la tabla de patrones de sprites
	ld l,(ix+002h)		;96d8   ; numero de patron, por 8
	ld h,000h		;96db
	add hl,hl			;96dd
	add hl,hl			;96de
	add hl,hl			;96df
	add hl,de			;96e0   ; ocho bytes por patron
	ex de,hl			;96e1
	ld l,(iy+002h)		;96e2   ; el dibujo, de la ficha
	ld h,(iy+003h)		;96e5
	ret			;96e8

; ----------------------------------------------------------------------
; Forma 0: una casilla.
; ----------------------------------------------------------------------
forma_0:
	call sprite_sitio		;96e9   ; X y linea
	call sprite_patron		;96ec   ; DE = la VRAM, HL = el dibujo
	ld bc,00008h		;96ef   ; la esquina de arriba a la izquierda
	push hl			;96f2
	push de			;96f3
	call 0005ch		;96f4   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;96f7
	ld bc,00008h		;96f8
	add hl,bc			;96fb
	pop de			;96fc
	ld c,018h		;96fd   ; y los otros tres cuartos, vacios
	xor a			;96ff
	call 00056h		;9700   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	jp sprite_atributos		;9703   ; el color y los atributos

; ----------------------------------------------------------------------
; Forma 1: dos casillas a lo ancho.
; ----------------------------------------------------------------------
forma_1:
	call sprite_sitio		;9706   ; X y linea
	call sprite_patron		;9709   ; DE = la VRAM, HL = el dibujo
	ld bc,00008h		;970c   ; arriba a la izquierda
	push hl			;970f
	push de			;9710
	call 0005ch		;9711   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;9714
	ld bc,00008h		;9715
	add hl,bc			;9718
	ex de,hl			;9719
	pop hl			;971a
	add hl,bc			;971b
	push hl			;971c
	push de			;971d
	ex de,hl			;971e
	xor a			;971f   ; abajo a la izquierda, vacio
	call 00056h		;9720   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	pop hl			;9723
	ld bc,00008h		;9724
	add hl,bc			;9727
	ex de,hl			;9728
	pop hl			;9729
	push de			;972a
	call 0005ch		;972b   ; BIOS LDIRVM - Block transfers to VRAM from memory | arriba a la derecha
	pop hl			;972e
	ld bc,00008h		;972f
	add hl,bc			;9732
	xor a			;9733   ; abajo a la derecha, vacio
	call 00056h		;9734   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	jp sprite_atributos		;9737   ; el color y los atributos

; ----------------------------------------------------------------------
; Forma 7: dos casillas a lo alto.
; ----------------------------------------------------------------------
forma_7:
	call sprite_sitio		;973a   ; X y linea
	call sprite_patron		;973d   ; DE = la VRAM, HL = el dibujo
	ld bc,00010h		;9740   ; la columna de la izquierda, entera
	push hl			;9743
	push de			;9744
	call 0005ch		;9745   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM: 16 bytes de una vez
	pop hl			;9748
	pop de			;9749
	ld bc,00010h		;974a
	add hl,bc			;974d   ; la de la derecha, vacia
	xor a			;974e
	call 00056h		;974f   ; BIOS FILVRM - Fills VRAM with value | FILVRM

; ----------------------------------------------------------------------
; El final comun: el color y la entrada de la tabla de sprites.
; ----------------------------------------------------------------------
sprite_atributos:
	ld a,(iy+006h)		;9752   ; el color
	ld (ix+003h),a		;9755
	ld de,(0f3cdh)		;9758   ; ATRBAS: la tabla de sprites
	ld l,(ix+002h)		;975c   ; cuatro bytes por sprite: el patron vale de sitio
	ld h,000h		;975f
	add hl,de			;9761
	ex de,hl			;9762
	push ix		;9763   ; linea, X, patron y color
	pop hl			;9765
	ld bc,00004h		;9766
	call 0005ch		;9769   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	ret			;976c

; ----------------------------------------------------------------------
; Forma 2: 16 x 16. Es la de Phantomas y casi todos los enemigos.
; ----------------------------------------------------------------------
forma_2:
	call sprite_sitio		;976d   ; X y linea
	call sprite_patron		;9770   ; DE = la VRAM, HL = el dibujo
	ld bc,00008h		;9773   ; arriba a la izquierda
	push hl			;9776
	push de			;9777
	call 0005ch		;9778   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;977b
	ld bc,00008h		;977c
	add hl,bc			;977f
	ex de,hl			;9780
	pop hl			;9781
	ld bc,00010h		;9782   ; dos casillas mas alla en el dibujo: abajo a la izquierda
	add hl,bc			;9785
	push hl			;9786
	push de			;9787
	ld c,008h		;9788
	call 0005ch		;978a   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;978d
	ld bc,00008h		;978e
	add hl,bc			;9791
	ex de,hl			;9792
	pop hl			;9793
	ld bc,0fff8h		;9794   ; una atras: arriba a la derecha
	add hl,bc			;9797
	push hl			;9798
	push de			;9799
	ld bc,00008h		;979a
	call 0005ch		;979d   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;97a0
	ld bc,00008h		;97a1
	add hl,bc			;97a4
	ex de,hl			;97a5
	pop hl			;97a6
	ld bc,00010h		;97a7   ; abajo a la derecha
	add hl,bc			;97aa
	ld c,008h		;97ab
	call 0005ch		;97ad   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	jp sprite_atributos		;97b0   ; el color y los atributos

; ----------------------------------------------------------------------
; Forma 4: 24 x 16, en dos sprites.
; ----------------------------------------------------------------------
forma_4:
	call sprite_sitio		;97b3   ; X y linea
	call sprite_patron		;97b6   ; DE = la VRAM, HL = el dibujo
	ld bc,00008h		;97b9   ; primer sprite, arriba a la izquierda
	push hl			;97bc
	push de			;97bd
	call 0005ch		;97be   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;97c1
	ld bc,00008h		;97c2
	add hl,bc			;97c5
	ex de,hl			;97c6
	pop hl			;97c7
	ld bc,00018h		;97c8   ; tres casillas por fila: abajo a la izquierda
	add hl,bc			;97cb
	push hl			;97cc
	push de			;97cd
	ld c,008h		;97ce
	call 0005ch		;97d0   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;97d3
	ld bc,00008h		;97d4
	add hl,bc			;97d7
	ex de,hl			;97d8
	pop hl			;97d9
	ld bc,0fff0h		;97da   ; arriba en medio
	add hl,bc			;97dd
	push hl			;97de
	push de			;97df
	ld bc,00008h		;97e0
	call 0005ch		;97e3   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;97e6
	ld bc,00008h		;97e7
	add hl,bc			;97ea
	ex de,hl			;97eb
	pop hl			;97ec
	ld bc,00018h		;97ed   ; abajo en medio
	add hl,bc			;97f0
	ld c,008h		;97f1
	push hl			;97f3
	push de			;97f4
	call 0005ch		;97f5   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;97f8
	ld bc,00008h		;97f9
	add hl,bc			;97fc
	ex de,hl			;97fd
	pop hl			;97fe
	ld bc,0fff0h		;97ff   ; segundo sprite, arriba a la izquierda
	add hl,bc			;9802
	push hl			;9803
	push de			;9804
	ld bc,00008h		;9805
	call 0005ch		;9808   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;980b
	ld bc,00008h		;980c
	add hl,bc			;980f
	ex de,hl			;9810
	pop hl			;9811
	ld bc,00018h		;9812   ; y abajo
	add hl,bc			;9815
	push de			;9816
	ld bc,00008h		;9817
	call 0005ch		;981a   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;981d
	ld bc,00008h		;981e
	add hl,bc			;9821
	xor a			;9822   ; su mitad derecha, vacia
	ld bc,00010h		;9823
	call 00056h		;9826   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ld a,(iy+006h)		;9829   ; el mismo color en los dos
	ld (ix+003h),a		;982c
	ld (ix+007h),a		;982f   ; y el del segundo
	ld a,(ix+000h)		;9832   ; a la misma altura
	ld (ix+004h),a		;9835   ; la misma linea
	ld a,(ix+001h)		;9838   ; y 16 pixeles a la derecha
	add a,010h		;983b
	ld (ix+005h),a		;983d   ; la X, corrida
	ld de,(0f3cdh)		;9840   ; ATRBAS
	ld l,(ix+002h)		;9844
	ld h,000h		;9847
	add hl,de			;9849
	ex de,hl			;984a
	push ix		;984b
	pop hl			;984d
	ld bc,00008h		;984e   ; dos entradas de la tabla
	call 0005ch		;9851   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM: las dos entradas
	ret			;9854

; ----------------------------------------------------------------------
; Forma 5: 32 x 16, en dos sprites.
; ----------------------------------------------------------------------
forma_5:
	call sprite_sitio		;9855   ; X y linea
	call sprite_patron		;9858   ; DE = la VRAM, HL = el dibujo
	ld b,004h		;985b   ; cuatro columnas de dos casillas
forma_5_columna:
	push bc			;985d
	ld bc,00008h		;985e   ; la de arriba
	push hl			;9861
	push de			;9862
	call 0005ch		;9863   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;9866
	ld bc,00008h		;9867
	add hl,bc			;986a
	ex de,hl			;986b
	pop hl			;986c
	ld bc,00020h		;986d   ; cuatro casillas por fila: la de abajo
	add hl,bc			;9870
	push hl			;9871
	push de			;9872
	ld c,008h		;9873
	call 0005ch		;9875   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;9878
	ld bc,00008h		;9879
	add hl,bc			;987c
	ex de,hl			;987d
	pop hl			;987e
	ld bc,0ffe8h		;987f   ; y a la columna de al lado
	add hl,bc			;9882
	pop bc			;9883
	djnz forma_5_columna		;9884   ; las cuatro columnas
	ld a,(iy+006h)		;9886   ; el mismo color
	ld (ix+003h),a		;9889
	ld (ix+007h),a		;988c
	ld a,(ix+000h)		;988f   ; a la misma altura
	ld (ix+004h),a		;9892   ; la misma linea
	ld a,(ix+001h)		;9895   ; y 16 pixeles a la derecha
	add a,010h		;9898
	ld (ix+005h),a		;989a   ; la X, corrida
	ld de,(0f3cdh)		;989d   ; ATRBAS
	ld l,(ix+002h)		;98a1
	ld h,000h		;98a4
	add hl,de			;98a6
	ex de,hl			;98a7
	push ix		;98a8
	pop hl			;98aa
	ld bc,00008h		;98ab   ; dos entradas
	call 0005ch		;98ae   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM: las dos entradas
	ret			;98b1

; ----------------------------------------------------------------------
; Forma 6: 32 x 32, en cuatro sprites: la bandera.
; ----------------------------------------------------------------------
forma_6:
	call sprite_sitio		;98b2   ; X y linea
	call sprite_patron		;98b5   ; DE = la VRAM, HL = el dibujo
	ld b,002h		;98b8   ; dos mitades, arriba y abajo
forma_6_mitad:
	push bc			;98ba
	push hl			;98bb
	ld b,004h		;98bc   ; cuatro columnas
forma_6_columna:
	push bc			;98be
	ld bc,00008h		;98bf   ; la casilla de arriba
	push hl			;98c2
	push de			;98c3
	call 0005ch		;98c4   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;98c7
	ld bc,00008h		;98c8
	add hl,bc			;98cb
	ex de,hl			;98cc
	pop hl			;98cd
	ld bc,00020h		;98ce   ; la de abajo
	add hl,bc			;98d1
	push hl			;98d2
	push de			;98d3
	ld c,008h		;98d4
	call 0005ch		;98d6   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;98d9
	ld bc,00008h		;98da
	add hl,bc			;98dd
	ex de,hl			;98de
	pop hl			;98df
	ld bc,0ffe8h		;98e0   ; la columna de al lado
	add hl,bc			;98e3
	pop bc			;98e4
	djnz forma_6_columna		;98e5   ; las cuatro columnas
	pop hl			;98e7
	ld bc,00040h		;98e8   ; la mitad de abajo empieza ocho casillas despues
	add hl,bc			;98eb
	pop bc			;98ec
	djnz forma_6_mitad		;98ed   ; las dos mitades
	ld a,(iy+006h)		;98ef   ; el mismo color en los cuatro
	ld (ix+003h),a		;98f2
	ld (ix+007h),a		;98f5   ; el segundo
	ld (ix+00bh),a		;98f8   ; el tercero
	ld (ix+00fh),a		;98fb   ; y el cuarto
	ld a,(ix+000h)		;98fe   ; los dos de arriba
	ld (ix+004h),a		;9901   ; el segundo, a la altura del primero
	add a,010h		;9904   ; y los dos de abajo, 16 lineas despues
	ld (ix+008h),a		;9906   ; el tercero
	ld (ix+00ch),a		;9909   ; y el cuarto, debajo
	ld a,(ix+001h)		;990c   ; los de la izquierda
	ld (ix+009h),a		;990f   ; el tercero, bajo el primero
	add a,010h		;9912   ; y los de la derecha
	ld (ix+005h),a		;9914   ; el segundo
	ld (ix+00dh),a		;9917   ; y el cuarto, corridos
	ld de,(0f3cdh)		;991a   ; ATRBAS
	ld l,(ix+002h)		;991e
	ld h,000h		;9921
	add hl,de			;9923
	ex de,hl			;9924
	push ix		;9925
	pop hl			;9927
	ld bc,00010h		;9928   ; cuatro entradas
	call 0005ch		;992b   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM: las cuatro entradas
	ret			;992e

; ----------------------------------------------------------------------
; Forma 3: 16 x 24, en dos sprites, uno debajo del otro.
; ----------------------------------------------------------------------
forma_3:
	call sprite_sitio		;992f   ; X y linea
	call sprite_patron		;9932   ; DE = la VRAM, HL = el dibujo
	ld bc,00008h		;9935   ; primer sprite, arriba a la izquierda
	push hl			;9938
	push de			;9939
	call 0005ch		;993a   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;993d
	ld bc,00008h		;993e
	add hl,bc			;9941
	ex de,hl			;9942
	pop hl			;9943
	ld bc,00010h		;9944   ; debajo
	add hl,bc			;9947
	push hl			;9948
	push de			;9949
	ld c,008h		;994a
	call 0005ch		;994c   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;994f
	ld bc,00008h		;9950
	add hl,bc			;9953
	ex de,hl			;9954
	pop hl			;9955
	ld bc,0fff8h		;9956   ; arriba a la derecha
	add hl,bc			;9959
	push hl			;995a
	push de			;995b
	ld bc,00008h		;995c
	call 0005ch		;995f   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;9962
	ld bc,00008h		;9963
	add hl,bc			;9966
	ex de,hl			;9967
	pop hl			;9968
	ld bc,00010h		;9969   ; debajo
	add hl,bc			;996c
	push hl			;996d
	push de			;996e
	ld c,008h		;996f
	call 0005ch		;9971   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;9974
	ld bc,00008h		;9975
	add hl,bc			;9978
	ex de,hl			;9979
	pop hl			;997a
	add hl,bc			;997b   ; segundo sprite, arriba a la izquierda
	push hl			;997c
	push de			;997d
	call 0005ch		;997e   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;9981
	ld bc,00008h		;9982
	add hl,bc			;9985
	push hl			;9986
	xor a			;9987   ; su mitad de abajo, vacia
	call 00056h		;9988   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	pop hl			;998b
	ld bc,00008h		;998c
	add hl,bc			;998f
	ex de,hl			;9990
	pop hl			;9991
	add hl,bc			;9992   ; arriba a la derecha
	push de			;9993
	call 0005ch		;9994   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;9997
	ld bc,00008h		;9998
	add hl,bc			;999b
	xor a			;999c   ; y su mitad de abajo, vacia
	call 00056h		;999d   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ld a,(iy+006h)		;99a0   ; el mismo color
	ld (ix+003h),a		;99a3
	ld (ix+007h),a		;99a6
	ld a,(ix+000h)		;99a9   ; 16 lineas mas abajo
	add a,010h		;99ac
	ld (ix+004h),a		;99ae   ; la linea del segundo
	ld a,(ix+001h)		;99b1   ; en la misma X
	ld (ix+005h),a		;99b4
	ld de,(0f3cdh)		;99b7   ; ATRBAS
	ld l,(ix+002h)		;99bb   ; el patron es tambien su sitio en la tabla
	ld h,000h		;99be
	add hl,de			;99c0
	ex de,hl			;99c1
	push ix		;99c2
	pop hl			;99c4
	ld bc,00008h		;99c5   ; dos entradas
	call 0005ch		;99c8   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM: las dos entradas
	ret			;99cb

; ----------------------------------------------------------------------
; Deja la tabla de sprites y las fichas como recien estrenadas, y prepara la de Phantomas.
; ----------------------------------------------------------------------
limpia_fichas:
	ld hl,0961bh		;99cc   ; la copia de la tabla
	ld b,020h		;99cf   ; 32 sprites
	xor a			;99d1
L_99D2:
	ld (hl),0c8h		;99d2   ; linea 200: fuera de la pantalla
	inc hl			;99d4
	ld (hl),000h		;99d5   ; X = 0
	inc hl			;99d7
	ld (hl),a			;99d8   ; el numero de patron
	inc hl			;99d9
	inc hl			;99da
	add a,004h		;99db   ; cuatro patrones por sprite de 16 x 16
	djnz L_99D2		;99dd   ; los 32
	ld hl,0950bh		;99df   ; 272 bytes: todas las fichas, la de Phantomas tambien
	ld de,0950ch		;99e2   ; copia hacia delante
	ld bc,00110h		;99e5
	dec bc			;99e8
	ld (hl),000h		;99e9   ; un cero
	ldir		;99eb   ; todo a cero
	ld hl,(0a5aah)		;99ed   ; Phantomas, donde entro en la pantalla
	ld (0960bh),hl		;99f0   ; a su ficha
	ld hl,00f02h		;99f3   ; forma 2, blanco
	ld (09610h),hl		;99f6
	ld a,001h		;99f9   ; estado
	ld (0960fh),a		;99fb   ; estado 1
	ld hl,0961bh		;99fe   ; el primer sprite es el suyo
	ld (09619h),hl		;9a01
	ld a,(0948ah)		;9a04   ; hacia donde mira
	or a			;9a07
	ld a,(0948dh)		;9a08   ; y por que paso va
	jr z,L_9A0F		;9a0b
	add a,004h		;9a0d   ; los de la izquierda son del 4 al 7
L_9A0F:
	call dibujo_phantomas		;9a0f   ; le pone el dibujo
	ret			;9a12

; ----------------------------------------------------------------------
; Monta los sprites de la pantalla: Phantomas, los enemigos, los dardos y los ascensores.
; ----------------------------------------------------------------------
monta_sprites:
	call limpia_fichas		;9a13   ; todo limpio
	ld iy,0960bh		;9a16
	call pinta_sprite		;9a1a   ; Phantomas, el primero: asi queda por delante
	ld hl,0961fh		;9a1d   ; el siguiente sprite libre
	ld (09b74h),hl		;9a20
	ld iy,0950bh		;9a23   ; las fichas
	ld hl,(09486h)		;9a27   ; los enemigos: ocho bytes cada uno
	ld a,(hl)			;9a2a   ; cuantos
	ld (09508h),a		;9a2b
	or a			;9a2e
	jp z,monta_dardos		;9a2f   ; sin enemigos
	inc hl			;9a32
	ld b,a			;9a33
monta_enemigo:
	ld a,(hl)			;9a34   ; el tipo
	ld (iy+007h),a		;9a35   ; en la ficha
	inc hl			;9a38   ; la velocidad
	ld a,(hl)			;9a39
	ld (iy+008h),a		;9a3a   ; en la ficha
	inc hl			;9a3d   ; el eje: 0 de lado, distinto de 0 arriba y abajo
	ld a,(hl)			;9a3e
	ld (iy+00ah),a		;9a3f   ; en la ficha
	inc hl			;9a42   ; X
	ld a,(hl)			;9a43
	ld (iy+000h),a		;9a44   ; en la ficha
	inc hl			;9a47   ; altura
	ld a,(hl)			;9a48
	ld (iy+001h),a		;9a49   ; en la ficha
	inc hl			;9a4c   ; un limite del recorrido
	ld a,(hl)			;9a4d
	ld (iy+00bh),a		;9a4e   ; en la ficha
	inc hl			;9a51   ; y el otro
	ld a,(hl)			;9a52
	ld (iy+00ch),a		;9a53   ; en la ficha
	inc hl			;9a56   ; bytes de cada dibujo
	ld a,(hl)			;9a57
	ld (iy+00dh),a		;9a58   ; en la ficha
	inc hl			;9a5b
	push bc			;9a5c
	push hl			;9a5d
	call monta_tipo		;9a5e   ; dibujo, forma y color
	call pinta_sprite		;9a61   ; y lo pinta
	pop hl			;9a64
	pop bc			;9a65
	ld de,00010h		;9a66   ; la ficha siguiente
	add iy,de		;9a69
	djnz monta_enemigo		;9a6b   ; el enemigo siguiente
monta_dardos:
	ld (09509h),iy		;9a6d   ; aqui empiezan los dardos
	ld hl,(09480h)		;9a71   ; cuatro bytes cada uno
	ld a,(hl)			;9a74
	ld (0a5adh),a		;9a75   ; cuantos hay
	or a			;9a78
	jp z,monta_ascensores		;9a79   ; sin dardos
monta_dardo:
	push af			;9a7c
	inc hl			;9a7d   ; hacia donde va: 0 a la derecha, 1 hacia abajo, 2 a la izquierda
	ld a,(hl)			;9a7e
	ld (iy+00ah),a		;9a7f   ; en la ficha
	inc hl			;9a82   ; X
	ld a,(hl)			;9a83
	ld (iy+000h),a		;9a84   ; en la ficha
	inc hl			;9a87   ; altura
	ld a,(hl)			;9a88
	ld (iy+001h),a		;9a89   ; en la ficha; se vera al entrar en juego
	ld (iy+007h),a		;9a8c   ; la que se compara con la de Phantomas para disparar
	inc hl			;9a8f   ; donde desaparece
	ld a,(hl)			;9a90
	push hl			;9a91
	ld (iy+00bh),a		;9a92   ; en la ficha
	ld a,(iy+00ah)		;9a95   ; otra vez el sentido
	ld hl,0cc60h		;9a98   ; el dibujo del que va a la derecha
	ld de,00f01h		;9a9b   ; forma 1, blanco
	ld b,002h		;9a9e   ; dos pasos por vuelta
	ld c,(iy+000h)		;9aa0   ; y de donde sale
	or a			;9aa3
	jr z,monta_dardo_ficha		;9aa4   ; a la derecha
	ld hl,0cc84h		;9aa6   ; a la izquierda
	ld b,0feh		;9aa9   ; velocidad -2
	cp 002h		;9aab   ; 2: a la izquierda
	jr z,monta_dardo_ficha		;9aad   ; a la izquierda
	ld hl,0cc72h		;9aaf   ; hacia abajo
	ld b,0f8h		;9ab2   ; velocidad -8
	ld e,007h		;9ab4   ; forma 7: dos casillas a lo alto
	ld c,(iy+001h)		;9ab6   ; la salida se cuenta en altura
monta_dardo_ficha:
	ld (iy+002h),l		;9ab9   ; el dibujo
	ld (iy+003h),h		;9abc
	ld (iy+00ch),c		;9abf   ; de donde sale
	ld (iy+008h),b		;9ac2   ; la velocidad
	ld (iy+005h),e		;9ac5   ; la forma
	ld (iy+006h),d		;9ac8   ; el color
	ld hl,(09b74h)		;9acb   ; su sprite
	ld (iy+00eh),l		;9ace
	ld (iy+00fh),h		;9ad1
	ld de,00004h		;9ad4   ; el siguiente
	add hl,de			;9ad7
	ld (09b74h),hl		;9ad8
	pop hl			;9adb
	ld de,00010h		;9adc   ; la ficha siguiente
	add iy,de		;9adf
	pop af			;9ae1
	dec a			;9ae2
	jr nz,monta_dardo		;9ae3   ; el dardo siguiente
monta_ascensores:
	ld (09b71h),iy		;9ae5   ; aqui empiezan los ascensores
	ld hl,(0947ah)		;9ae9   ; seis bytes cada uno
	ld a,(hl)			;9aec
	ld (09b73h),a		;9aed   ; cuantos hay
	or a			;9af0
	jp z,monta_marca		;9af1   ; sin ascensores
monta_ascensor:
	push af			;9af4
	inc hl			;9af5
	ld a,(hl)			;9af6   ; el eje: 0 de lado, 1 arriba y abajo
	ld (iy+00ah),a		;9af7   ; en la ficha
	inc hl			;9afa   ; los de arriba y abajo van al doble de velocidad
	or a			;9afb
	ld a,(hl)			;9afc
	jr z,monta_ascensor_ficha		;9afd   ; de lado, tal cual
	add a,a			;9aff
monta_ascensor_ficha:
	ld (iy+008h),a		;9b00
	inc hl			;9b03
	ld a,(hl)			;9b04
	ld (iy+000h),a		;9b05   ; la X
	inc hl			;9b08
	ld a,(hl)			;9b09
	ld (iy+001h),a		;9b0a   ; la altura
	inc hl			;9b0d   ; los dos extremos del recorrido
	ld a,(hl)			;9b0e
	ld (iy+00bh),a		;9b0f   ; en la ficha
	inc hl			;9b12
	ld a,(hl)			;9b13
	ld (iy+00ch),a		;9b14   ; en la ficha
	push hl			;9b17
	ld a,00bh		;9b18   ; amarillo claro
	ld (iy+006h),a		;9b1a   ; el color
	ld a,002h		;9b1d   ; forma 2
	ld (iy+005h),a		;9b1f   ; la forma
	ld hl,(09b74h)		;9b22   ; su sprite
	ld (iy+00eh),l		;9b25
	ld (iy+00fh),h		;9b28
	ld de,00004h		;9b2b   ; cuatro bytes por sprite
	add hl,de			;9b2e
	ld (09b74h),hl		;9b2f   ; el siguiente sitio libre
	ld hl,0cc3eh		;9b32   ; todos con el mismo dibujo
	ld (iy+002h),l		;9b35   ; el dibujo
	ld (iy+003h),h		;9b38
	call pinta_sprite		;9b3b   ; lo pinta
	pop hl			;9b3e
	pop af			;9b3f
	ld de,00010h		;9b40   ; la ficha siguiente
	add iy,de		;9b43
	dec a			;9b45
	jp nz,monta_ascensor		;9b46   ; el ascensor siguiente

; ----------------------------------------------------------------------
; El sprite que sigue es la marca de la fuerza: una casilla.
; ----------------------------------------------------------------------
monta_marca:
	ld hl,(09b74h)		;9b49   ; su sitio en la copia
	inc hl			;9b4c
	inc hl			;9b4d   ; el numero de patron
	ld l,(hl)			;9b4e
	ld h,000h		;9b4f
	add hl,hl			;9b51
	add hl,hl			;9b52
	add hl,hl			;9b53
	ld de,(0f3cfh)		;9b54   ; PATBAS
	add hl,de			;9b58
	ex de,hl			;9b59
	ld hl,0d5f0h		;9b5a   ; la casilla
	push de			;9b5d
	ld bc,00008h		;9b5e
	call 0005ch		;9b61   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;9b64
	ld bc,00008h		;9b65   ; y el resto, vacio
	add hl,bc			;9b68
	ld bc,00018h		;9b69
	xor a			;9b6c
	call 00056h		;9b6d   ; BIOS FILVRM - Fills VRAM with value | FILVRM
	ret			;9b70

; ----------------------------------------------------------------------
; DATOS fichas_ascensores: Donde empiezan las fichas de los ascensores
;   0x9b71..0x9b73  (2 bytes)
DATA_fichas_ascensores:
	defw 00000h	; 9b71

; ----------------------------------------------------------------------
; DATOS cuantos_ascensores: Los ascensores de la pantalla
;   0x9b73..0x9b74  (1 bytes)
DATA_cuantos_ascensores:
	defb 000h	; 9b73

; ----------------------------------------------------------------------
; DATOS sprite_libre: El siguiente sitio de la copia de los sprites; al
;   acabar, el de la marca de la fuerza
;   0x9b74..0x9b76  (2 bytes)
DATA_sprite_libre:
	defw 00000h	; 9b74

; ======================================================================
; CODIGO 0x9b76..0x9f7a  (1028 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Rellena el dibujo, la forma y el color de un enemigo, y le da sus sprites.
; ----------------------------------------------------------------------
monta_tipo:
	call dibujo_enemigo		;9b76   ; IX = la entrada de su tipo
	ld hl,(09b74h)		;9b79
	ld (iy+00eh),l		;9b7c   ; su sitio en la copia
	ld (iy+00fh),h		;9b7f   ; y su byte alto
	ld a,(ix+003h)		;9b82   ; el color
	ld (iy+006h),a		;9b85
	ld a,(ix+002h)		;9b88   ; la forma
	ld (iy+005h),a		;9b8b
	ld de,00004h		;9b8e   ; un sprite
	cp 003h		;9b91   ; las formas 3, 4 y 5 gastan dos
	jr c,L_9B9D		;9b93   ; con uno basta
	ld e,008h		;9b95   ; dos
	cp 006h		;9b97   ; y la 6
	jr nz,L_9B9D		;9b99
	ld e,010h		;9b9b   ; cuatro
L_9B9D:
	add hl,de			;9b9d
	ld (09b74h),hl		;9b9e   ; para el siguiente
	ld (iy+004h),001h		;9ba1   ; estado
	ret			;9ba5

; ----------------------------------------------------------------------
; El truco: escribe la columna y la fila de la pantalla elegida debajo del juego.
; ----------------------------------------------------------------------
escribe_pantalla:
	ld a,(09506h)		;9ba6   ; la columna
	call a_decimal		;9ba9   ; a cifras
	ld de,01000h		;9bac   ; fila 16, columna 0
	call escribe_numero		;9baf   ; la escribe
	ld a,(09507h)		;9bb2   ; la fila
	call a_decimal		;9bb5   ; a cifras
	ld de,01004h		;9bb8   ; fila 16, columna 4
	call escribe_numero		;9bbb   ; la escribe
	ret			;9bbe

; ----------------------------------------------------------------------
; Entra en la pantalla ya pintada: primera pasada de cada cosa, sprites, y a jugar.
; ----------------------------------------------------------------------
empieza_pantalla:
	ld hl,(0960bh)		;9bbf   ; aqui volvera si le mata lo que cae
	ld (0a5aah),hl		;9bc2   ; la guarda
	ld a,001h		;9bc5   ; a 1; esta variable no la lee nadie
	ld (0a5a8h),a		;9bc7
	ld a,001h		;9bca   ; primera pasada: solo pintar
	ld (0a59eh),a		;9bcc
	call cerrojos_y_objetos		;9bcf   ; cerrojos, ventana y objetos
	call mueve_rayos		;9bd2   ; rayos
	call mueve_fuegos		;9bd5   ; fuegos
	xor a			;9bd8   ; desde ahora, de verdad
	ld (0a59eh),a		;9bd9   ; a 0
	call monta_sprites		;9bdc   ; todos los sprites
	call pinta_marca		;9bdf   ; la marca de la fuerza
	call pinta_lo_que_cae		;9be2   ; lo que cae, en el techo

; ----------------------------------------------------------------------
; Cuanto espera en cada vuelta: 0x32 menos lo que haya que mover, para que todas las pantallas vayan parecido.
; ----------------------------------------------------------------------
	ld a,(09508h)		;9be5   ; cada enemigo cuenta 4
	add a,a			;9be8   ; por 4
	add a,a			;9be9
	ld c,a			;9bea
	ld hl,(0947ah)		;9beb   ; cada ascensor, 4
	ld a,(hl)			;9bee
	add a,a			;9bef
	add a,a			;9bf0
	add a,c			;9bf1
	ld c,a			;9bf2
	ld a,(0a5adh)		;9bf3   ; cada dardo, 1
	add a,c			;9bf6
	ld c,a			;9bf7   ; cada objeto, 4
	ld hl,(09478h)		;9bf8
	ld a,(hl)			;9bfb   ; cuantos objetos
	add a,a			;9bfc
	add a,a			;9bfd
	add a,c			;9bfe
	ld c,a			;9bff
	ld hl,(0947ch)		;9c00   ; cada fuego, 4
	ld a,(hl)			;9c03   ; cuantos fuegos
	add a,a			;9c04
	add a,a			;9c05
	add a,c			;9c06
	ld c,a			;9c07
	ld a,032h		;9c08   ; 0x32 menos la suma
	sub c			;9c0a   ; cuanto mas haya, menos espera
	jr nc,ajusta_espera		;9c0b   ; queda algo de espera
	ld a,002h		;9c0d   ; como poco, 2
ajusta_espera:
	ld (vuelta+2),a		;9c0f   ; lo escribe en la espera de 0x9C15
	call 00044h		;9c12   ; BIOS ENASCR - Displays the screen | ENASCR

; ----------------------------------------------------------------------
; EL BUCLE DEL JUEGO. Una vuelta: esperar, mover todo lo demas y mover a Phantomas.
; ----------------------------------------------------------------------
vuelta:
	ld bc,02710h		;9c15   ; el byte alto lo pone 0x9C0F
vuelta_espera:
	dec bc			;9c18
	ld a,b			;9c19
	or c			;9c1a
	jr nz,vuelta_espera		;9c1b   ; la espera
	call mueve_enemigos		;9c1d   ; enemigos
	call mueve_lo_que_cae		;9c20   ; lo que cae
	call mueve_dardos		;9c23   ; dardos
	call mueve_ascensores		;9c26   ; ascensores
	call mueve_rayos		;9c29   ; rayos
	call mueve_fuegos		;9c2c   ; fuegos
	call cerrojos_y_objetos		;9c2f   ; cerrojos y objetos
	ld a,(0a5a2h)		;9c32   ; en mitad de un salto?
	cp 001h		;9c35
	jp z,saltando		;9c37   ; en el salto manda otra rutina
	xor a			;9c3a   ; mira debajo de los pies
	ld (0a5a3h),a		;9c3b   ; abajo
	call mira_vertical		;9c3e   ; 1 si esta en el aire
	ld a,(0a5a7h)		;9c41   ; 0: hay suelo
	or a			;9c44
	jr z,en_el_suelo		;9c45   ; pisando algo
	ld iy,0960bh		;9c47   ; en el aire: cae
	ld a,(iy+001h)		;9c4b   ; la altura
	cp 040h		;9c4e
	jp z,sale_por_abajo		;9c50   ; 0x40 es el borde: a la pantalla de abajo
	sub 004h		;9c53   ; cuatro pixeles por vuelta
	ld (iy+001h),a		;9c55   ; cae
	neg		;9c58   ; el tono baja con el
	ld (0aae6h),a		;9c5a   ; en la ficha del sonido 8
	ld a,008h		;9c5d   ; sonido 8
	call sonido		;9c5f   ; suena
	call pinta_sprite		;9c62   ; lo pinta mas abajo
	jp vuelta		;9c65

; ----------------------------------------------------------------------
; Pausa (STOP): hasta que pulsen y suelten el disparo.
; ----------------------------------------------------------------------
pausa:
	push af			;9c68
	ld bc,00000h		;9c69   ; 65536 vueltas, para que de tiempo a soltar STOP
L_9C6C:
	dec bc			;9c6c
	ld a,b			;9c6d
	or c			;9c6e
	jr nz,L_9C6C		;9c6f
	call espera_disparo		;9c71   ; aqui se queda parado
	pop af			;9c74
	ret			;9c75

; ----------------------------------------------------------------------
; Empieza un salto de B pasos de subida (y otros tantos de bajada).
; ----------------------------------------------------------------------
salta:
	ld a,b			;9c76
	ld (0a5a5h),a		;9c77   ; los pasos que quedan
	ld (0a5a6h),a		;9c7a   ; y los que son, para la bajada
	ld a,001h		;9c7d   ; saltando
	ld (0a5a2h),a		;9c7f
	xor a			;9c82   ; subiendo
	ld (0a5a4h),a		;9c83   ; a 0: sube
	jp vuelta		;9c86   ; la vuelta que viene empieza a subir

; ----------------------------------------------------------------------
; En el suelo: mira los mandos.
; ----------------------------------------------------------------------
en_el_suelo:
	call lee_mandos		;9c89   ; A = los mandos
	bit 7,a		;9c8c   ; ESC: a la presentacion
	jp nz,presentacion		;9c8e   ; se acabo la partida
	bit 6,a		;9c91   ; STOP: pausa
	call nz,pausa		;9c93   ; se para
	bit 4,a		;9c96   ; el disparo solo sirve con el truco
	jp nz,dispara		;9c98   ; solo hace algo con el truco
anda:
	ld bc,0003ch		;9c9b   ; B = mira a la derecha, C = el borde derecho
	ld de,00001h		;9c9e   ; D = primer dibujo, E = un paso
	bit 3,a		;9ca1   ; derecha
	jr nz,anda_hacia		;9ca3   ; a andar
	ld bc,00100h		;9ca5   ; B = mira a la izquierda, C = el borde izquierdo
	ld de,004ffh		;9ca8   ; dibujos 4 a 7, un paso atras
	bit 2,a		;9cab   ; izquierda
	jp nz,anda_hacia		;9cad   ; a andar
	ld b,005h		;9cb0   ; abajo: el salto corto, 5 pasos
	bit 1,a		;9cb2   ; bit 1: abajo
	jp nz,salta		;9cb4   ; salta; en el aire avanzara hacia donde mire (0x9F04)
	ld b,00ah		;9cb7   ; arriba: el salto largo, 10 pasos
	bit 0,a		;9cb9   ; bit 0: arriba
	jp nz,salta		;9cbb   ; igual, con diez pasos
	jp vuelta		;9cbe   ; nada pulsado
anda_hacia:
	ld a,b			;9cc1
	ld (0948ah),a		;9cc2   ; hacia donde mira
	ld (0a5aeh),a		;9cc5   ; y hacia donde hay que buscar pared
	call lee_mandos		;9cc8   ; si ademas salta, el salto va en esa direccion
	ld b,005h		;9ccb
	bit 1,a		;9ccd
	jr nz,salta		;9ccf   ; salta hacia alli
	ld b,00ah		;9cd1
	bit 0,a		;9cd3   ; bit 0: arriba
	jr nz,salta		;9cd5   ; salta hacia alli
	ld a,(0960bh)		;9cd7
	cp c			;9cda   ; en el borde de la pantalla?
	jr z,sale_por_un_lado		;9cdb   ; cambia de pantalla
	xor a			;9cdd
	ld (0a5a8h),a		;9cde   ; a 0 mientras busca pared; no la lee nadie
	push de			;9ce1
	call mira_pared		;9ce2   ; hay pared?
	pop de			;9ce5
	ld a,001h		;9ce6
	ld (0a5a8h),a		;9ce8
	ld a,(0a5a7h)		;9ceb   ; lo que ha encontrado
	cp 001h		;9cee   ; la hay: no se mueve
	jp z,vuelta		;9cf0   ; se queda donde esta
	ld iy,0960bh		;9cf3
	ld a,(0960bh)		;9cf7
	add a,e			;9cfa   ; un paso
	ld (0960bh),a		;9cfb   ; la X nueva
	ld a,(0948dh)		;9cfe
	inc a			;9d01   ; el dibujo siguiente, de cuatro
	and 003h		;9d02
	ld (0948dh),a		;9d04   ; 0 a 3
	add a,d			;9d07   ; mas 4 si mira a la izquierda
	call dibujo_phantomas		;9d08   ; su dibujo
	call pinta_sprite		;9d0b   ; lo pinta
	ld a,001h		;9d0e   ; sonido 1: el paso
	call sonido		;9d10   ; suena
	jp vuelta		;9d13

; ----------------------------------------------------------------------
; Sale por un lado: pasa a la pantalla de al lado, en el borde contrario.
; ----------------------------------------------------------------------
sale_por_un_lado:
	ld a,c			;9d16
	or a			;9d17
	jr nz,sale_derecha		;9d18   ; C = 0x3C era el borde derecho
	jr sale_izquierda		;9d1a
sale_derecha_pop:
	pop hl			;9d1c
sale_derecha:
	xor a			;9d1d   ; entra por X = 0
	ld l,001h		;9d1e   ; una columna mas
	jr cambia_columna		;9d20   ; la misma altura
sale_izquierda_pop:
	pop hl			;9d22
sale_izquierda:
	ld a,03ch		;9d23   ; entra por X = 60
	ld l,0ffh		;9d25   ; una columna menos
cambia_columna:
	ld (0960bh),a		;9d27
	ld a,(09506h)		;9d2a
	add a,l			;9d2d   ; una columna mas o menos
	ld (09506h),a		;9d2e   ; la columna nueva
	jr deja_pantalla		;9d31

; ----------------------------------------------------------------------
; Sale por arriba, si hay pantalla; si no, se queda pegado al borde.
; ----------------------------------------------------------------------
sale_por_arriba:
	ld a,(09507h)		;9d33
	dec a			;9d36   ; la fila de encima existe?
	call hay_pantalla		;9d37   ; mira el plano
	ld a,0b0h		;9d3a   ; no: se queda en lo alto
	jp z,salto_pone_altura		;9d3c   ; sin pantalla encima
	ld a,044h		;9d3f   ; entra por abajo
	ld l,0ffh		;9d41   ; una fila menos
	jr cambia_fila		;9d43

; ----------------------------------------------------------------------
; Sale por abajo.
; ----------------------------------------------------------------------
sale_por_abajo:
	ld a,0ach		;9d45   ; entra por arriba
	ld l,001h		;9d47   ; una fila mas. Aqui no se mira si existe
cambia_fila:
	ld (0960ch),a		;9d49   ; la altura de entrada
	ld a,(09507h)		;9d4c
	add a,l			;9d4f
	ld (09507h),a		;9d50   ; la fila nueva

; ----------------------------------------------------------------------
; Antes de irse guarda donde quedan los ascensores.
; ----------------------------------------------------------------------
deja_pantalla:
	call pinta_marca		;9d53   ; la marca de la fuerza
	call 00069h		;9d56   ; BIOS CLRSPR - Initialises all sprites | CLRSPR
	ld a,(09b73h)		;9d59   ; sin ascensores
	or a			;9d5c
	jp z,cambia_de_pantalla		;9d5d   ; nada que guardar
	ld b,a			;9d60
	ld iy,(09b71h)		;9d61   ; sus fichas
	ld hl,(0947ah)		;9d65   ; y su lista
	inc hl			;9d68
guarda_ascensor:
	ld c,(hl)			;9d69
	inc hl			;9d6a
	ld a,(iy+008h)		;9d6b   ; la velocidad
	bit 0,c		;9d6e   ; el bit 0 de C es el eje
	jr z,L_9D74		;9d70
	sra a		;9d72   ; los verticales la llevaban al doble
L_9D74:
	ld (hl),a			;9d74   ; la guarda como estaba en la lista
	inc hl			;9d75   ; guarda la X, tambien en los verticales: la altura no se guarda
	ld a,(iy+000h)		;9d76
	ld (hl),a			;9d79
	ld de,00010h		;9d7a   ; 16 bytes por ficha
	add iy,de		;9d7d
	ld de,00004h		;9d7f   ; la lista: seis bytes por ascensor
	add hl,de			;9d82
	djnz guarda_ascensor		;9d83   ; el siguiente
	jp cambia_de_pantalla		;9d85   ; a la otra pantalla

; ----------------------------------------------------------------------
; El truco: con el disparo se elige pantalla, si al empezar la partida se pulsaban H, E y D (0x88ED).
; ----------------------------------------------------------------------
dispara:
	ld c,a			;9d88
	ld a,(088edh)		;9d89   ; 0 con el truco
	or a			;9d8c
	ld a,c			;9d8d   ; sin truco, el disparo no hace nada
	jp nz,anda		;9d8e   ; sigue como si no lo hubiera pulsado
	jr elige_suelta		;9d91
elige_salta:
	ld a,h			;9d93
	call hay_pantalla		;9d94   ; solo si la pantalla existe
	jr nz,deja_pantalla		;9d97   ; a la pantalla elegida
elige_suelta:
	call lee_mandos		;9d99   ; espera a que lo suelten
	bit 4,a		;9d9c
	jr nz,dispara		;9d9e   ; sigue pulsado
elige:
	call lee_mandos		;9da0   ; los mandos
	bit 6,a		;9da3   ; STOP: directo al combate final
	jp nz,combate		;9da5
	ld hl,(09506h)		;9da8   ; la pantalla elegida
	bit 4,a		;9dab   ; el disparo, a ella
	jr nz,elige_salta		;9dad
	ld bc,00001h		;9daf   ; derecha
	bit 3,a		;9db2
	jr nz,elige_mueve		;9db4   ; una columna mas
	ld c,0ffh		;9db6   ; izquierda
	bit 2,a		;9db8
	jr nz,elige_mueve		;9dba   ; una columna menos
	ld c,000h		;9dbc
	ld b,0ffh		;9dbe   ; arriba
	bit 0,a		;9dc0
	jr nz,elige_mueve		;9dc2   ; una fila menos
	ld b,001h		;9dc4   ; abajo
	bit 1,a		;9dc6
	jr z,elige		;9dc8   ; nada
elige_mueve:
	ld a,l			;9dca
	add a,c			;9dcb   ; de 0 a 15, dando la vuelta
	and 00fh		;9dcc
	ld l,a			;9dce
	ld a,h			;9dcf   ; y lo mismo con la fila
	add a,b			;9dd0
	and 00fh		;9dd1
	ld h,a			;9dd3
	ld (09506h),hl		;9dd4   ; la pantalla elegida, todavia sin entrar
	call escribe_pantalla		;9dd7   ; la escribe debajo
	ld bc,04e20h		;9dda   ; espera
L_9DDD:
	dec bc			;9ddd
	ld a,b			;9dde
	or c			;9ddf
	jr nz,L_9DDD		;9de0   ; la espera
	jr elige		;9de2   ; a seguir eligiendo

; ----------------------------------------------------------------------
; Z si en el plano 0x8B54 no hay pantalla en la columna de ahora y la fila A.
; ----------------------------------------------------------------------
hay_pantalla:
	add a,a			;9de4   ; 16 por fila
	add a,a			;9de5
	add a,a			;9de6
	add a,a			;9de7
	ld c,a			;9de8
	ld a,(09506h)		;9de9   ; mas la columna
	add a,c			;9dec
	ld c,a			;9ded
	ld hl,08b54h		;9dee   ; el plano
	ld b,000h		;9df1
	add hl,bc			;9df3
	ld a,(hl)			;9df4   ; lo que hay en el
	cp 05ch		;9df5   ; 0x5C: no la hay
	ret			;9df7

; ----------------------------------------------------------------------
; Pone a Phantomas el dibujo A: 32 bytes cada uno, desde 0x6626.
; ----------------------------------------------------------------------
dibujo_phantomas:
	add a,a			;9df8
	add a,a			;9df9
	add a,a			;9dfa
	add a,a			;9dfb
	ld l,a			;9dfc
	ld h,000h		;9dfd   ; por 32
	add hl,hl			;9dff
	ld de,06626h		;9e00
	add hl,de			;9e03   ; en 0x6626
	ld (0960dh),hl		;9e04   ; en la ficha
	ret			;9e07

; ----------------------------------------------------------------------
; Hay pared delante? Mira cuatro alturas, de 5 en 5 pixeles. 0xA5A7 = 1 si la hay.
; ----------------------------------------------------------------------
mira_pared:
	ld bc,00400h		;9e08   ; B = 4 alturas, C = 0
L_9E0B:
	push bc			;9e0b
	ld a,(0960ch)		;9e0c
	sub c			;9e0f   ; la altura que toca mirar
	ld d,a			;9e10
	ld a,(0a5aeh)		;9e11   ; hacia donde
	ld c,0ffh		;9e14   ; la izquierda: un paso menos
	cp 001h		;9e16
	jr z,L_9E1C		;9e18
	ld c,004h		;9e1a   ; la derecha: X + 4
L_9E1C:
	ld a,(0960bh)		;9e1c   ; la X de Phantomas
	add a,c			;9e1f
	ld e,a			;9e20   ; la X que toca mirar
	call casilla		;9e21   ; la casilla
	bit 6,(hl)		;9e24   ; el bit 6: obstaculo
	jr nz,pared_si		;9e26   ; es un obstaculo
	pop bc			;9e28
	ld a,c			;9e29
	add a,005h		;9e2a   ; 5 pixeles mas abajo
	ld c,a			;9e2c
	djnz L_9E0B		;9e2d   ; las cuatro alturas
	xor a			;9e2f   ; libre
	ld (0a5a7h),a		;9e30   ; a 0
	ret			;9e33
pared_si:
	ld a,001h		;9e34
	ld (0a5a7h),a		;9e36   ; hay pared
	pop bc			;9e39
	ret			;9e3a

; ----------------------------------------------------------------------
; Hay sitio encima o debajo? 0xA5A7 = 1 si esta libre. 0xA5A3 dice donde: 1 arriba, 0 abajo.
; ----------------------------------------------------------------------
mira_vertical:
	xor a			;9e3b
	ld (0a5a7h),a		;9e3c   ; de entrada, no hay sitio
	ld a,(0960bh)		;9e3f
	ld e,a			;9e42
	ld a,(0a5a3h)		;9e43   ; arriba o abajo
	ld b,004h		;9e46   ; 4 por encima de la cabeza
	cp 001h		;9e48
	jr z,mira_vertical_alto		;9e4a
	ld b,0f0h		;9e4c   ; 16 por debajo: los pies
mira_vertical_alto:
	ld a,(0960ch)		;9e4e   ; la altura que toca
	add a,b			;9e51
	ld d,a			;9e52
	call casilla		;9e53
	bit 6,(hl)		;9e56   ; la primera casilla
	ret nz			;9e58   ; ocupada
	inc hl			;9e59   ; la segunda
	bit 6,(hl)		;9e5a
	ret nz			;9e5c   ; ocupada
	ld a,(0960bh)		;9e5d   ; con la X impar pisa tres
	and 001h		;9e60
	jr z,L_9E68		;9e62
	inc hl			;9e64
	bit 6,(hl)		;9e65
	ret nz			;9e67   ; ocupada
L_9E68:
	ld a,001h		;9e68   ; libre
	ld (0a5a7h),a		;9e6a   ; hay sitio
	ret			;9e6d

; ----------------------------------------------------------------------
; Una vuelta de salto.
; ----------------------------------------------------------------------
saltando:
	ld a,(0948ah)		;9e6e
	ld (0a5aeh),a		;9e71   ; para buscar la pared
	cp 001h		;9e74   ; mira a la izquierda?
	ld a,(0960bh)		;9e76
	jr z,L_9E82		;9e79
	cp 03ch		;9e7b   ; el borde derecho
	jp z,sale_derecha		;9e7d   ; sale en pleno salto
	jr salto_sube_o_baja		;9e80
L_9E82:
	or a			;9e82   ; el borde izquierdo
	jp z,sale_izquierda		;9e83   ; sale en pleno salto
salto_sube_o_baja:
	ld a,(0a5a4h)		;9e86
	xor 001h		;9e89   ; subiendo mira arriba; bajando, abajo
	ld (0a5a3h),a		;9e8b   ; donde mirar
	call mira_vertical		;9e8e   ; mira
	ld a,(0a5a7h)		;9e91
	ld (0a5a3h),a		;9e94   ; 1 si puede moverse en vertical
	ld iy,0960bh		;9e97
	call mira_pared		;9e9b   ; y de lado?
	ld a,(0a5a7h)		;9e9e
	cp 001h		;9ea1   ; 1 es que hay pared
	call nz,salto_avanza		;9ea3   ; sin pared, avanza
	ld a,(0a5a3h)		;9ea6
	cp 001h		;9ea9
	jr nz,salto_dibujo		;9eab   ; no puede subir ni bajar
	ld a,(0a5a4h)		;9ead   ; subiendo o bajando
	ld c,0fch		;9eb0   ; 4 pixeles menos: baja
	cp 001h		;9eb2
	jr z,salto_altura		;9eb4
	ld c,004h		;9eb6   ; 4 mas: sube
salto_altura:
	ld a,(0960ch)		;9eb8
	cp 0b0h		;9ebb   ; arriba del todo
	jp z,sale_por_arriba		;9ebd   ; a la pantalla de encima
	cp 040h		;9ec0   ; abajo del todo
	jp z,sale_por_abajo		;9ec2   ; a la de abajo
	add a,c			;9ec5   ; sube o baja
salto_pone_altura:
	ld (0960ch),a		;9ec6   ; la altura nueva
salto_dibujo:
	ld c,008h		;9ec9   ; los dibujos 8 y 9: en el aire
	ld a,(0948ah)		;9ecb
	add a,c			;9ece
	call dibujo_phantomas		;9ecf   ; le pone el dibujo
	ld a,(0960ch)		;9ed2   ; el tono sigue a la altura
	neg		;9ed5   ; mas alto, mas agudo
	ld (0aadah),a		;9ed7   ; en los sonidos 7 y 8
	ld (0aae6h),a		;9eda   ; en la ficha del 7 y en la del 8
	ld a,(0a5a4h)		;9edd   ; el 7 subiendo, el 8 bajando
	add a,007h		;9ee0
	call sonido		;9ee2   ; suena en cada paso
	call pinta_sprite		;9ee5   ; lo pinta
	ld a,(0a5a3h)		;9ee8   ; ha chocado en vertical?
	or a			;9eeb
	jr nz,salto_cuenta		;9eec   ; no ha chocado
	ld a,(0a5a4h)		;9eee   ; bajando: ha llegado al suelo
	cp 001h		;9ef1
	jp z,salto_acaba		;9ef3   ; de pie
salto_cuenta:
	ld hl,0a5a5h		;9ef6   ; un paso menos
	dec (hl)			;9ef9   ; 0xA5A5
	jp nz,vuelta		;9efa   ; quedan pasos
	inc hl			;9efd   ; vuelve a poner la cuenta para la bajada
	ld a,(hl)			;9efe
	dec hl			;9eff
	ld (hl),a			;9f00
	jp salto_cambia		;9f01   ; se acabaron

; ----------------------------------------------------------------------
; En el aire se avanza siempre hacia donde mira, sin pulsar nada; lo unico que lo para es pulsar hacia el otro lado.
; ----------------------------------------------------------------------
salto_avanza:
	ld hl,0960bh		;9f04
	ld a,(0948ah)		;9f07
	ld bc,0ff08h		;9f0a   ; mirando a la izquierda: un paso atras, y lo para la derecha (bit 3)
	cp 001h		;9f0d
	jr z,salto_avanza_lado		;9f0f   ; mira a la izquierda
	ld bc,00104h		;9f11   ; mirando a la derecha: un paso adelante, y lo para la izquierda (bit 2)
salto_avanza_lado:
	push bc			;9f14
	push hl			;9f15
	call lee_mandos		;9f16   ; los mandos, otra vez
	pop hl			;9f19
	pop bc			;9f1a
	and c			;9f1b
	ret nz			;9f1c   ; pulsan hacia el otro lado: cae a plomo
	ld a,(hl)			;9f1d
	add a,b			;9f1e
	ld (hl),a			;9f1f   ; avanza
	ret			;9f20

; ----------------------------------------------------------------------
; Se acabaron los pasos: de subir pasa a bajar, y de bajar, al suelo.
; ----------------------------------------------------------------------
salto_cambia:
	ld a,(0a5a4h)		;9f21
	inc a			;9f24   ; 0 pasa a 1 y 1 a 0
	and 001h		;9f25
	ld (0a5a4h),a		;9f27
	jp nz,vuelta		;9f2a   ; ahora, a bajar
salto_acaba:
	xor a			;9f2d   ; ya no salta
	ld (0a5a2h),a		;9f2e   ; se acabo el salto
	ld iy,0960bh		;9f31
	ld c,000h		;9f35   ; el primer dibujo de su lado
	ld a,(0948ah)		;9f37
	add a,a			;9f3a
	add a,a			;9f3b
	add a,c			;9f3c
	call dibujo_phantomas		;9f3d   ; le pone el dibujo
	call pinta_sprite		;9f40   ; lo pinta
	jp vuelta		;9f43

; ----------------------------------------------------------------------
; Los enemigos: moverlos y mirar si tocan a Phantomas.
; ----------------------------------------------------------------------
mueve_enemigos:
	ld a,(09508h)		;9f46
	or a			;9f49
	ret z			;9f4a   ; sin enemigos
	ld iy,0950bh		;9f4b   ; la primera ficha
enemigo:
	push af			;9f4f
	call mueve_enemigo		;9f50   ; se mueve
	call toca_ficha		;9f53   ; le toca?
	call quita_fuerza		;9f56   ; y le quita fuerza
	ld bc,00010h		;9f59   ; 16 bytes por ficha
	add iy,bc		;9f5c
	pop af			;9f5e
	dec a			;9f5f
	jr nz,enemigo		;9f60   ; el siguiente
	ret			;9f62

; ----------------------------------------------------------------------
; Mira si la ficha IY toca a Phantomas, con el tamano de su forma.
; ----------------------------------------------------------------------
toca_ficha:
	ld e,(iy+005h)		;9f63
	ld d,000h		;9f66
	ld hl,09f7ah		;9f68   ; la tabla de tamanos
	add hl,de			;9f6b
	add hl,de			;9f6c
	ld e,(hl)			;9f6d   ; ancho y alto
	inc hl			;9f6e
	ld d,(hl)			;9f6f
	ld l,(iy+000h)		;9f70
	ld h,(iy+001h)		;9f73
	call toca_a_phantomas		;9f76   ; contesta en 0xA5A7
	ret			;9f79

; ----------------------------------------------------------------------
; DATOS tamano_formas: Ancho y alto en casillas de cada forma
;   0x9f7a..0x9f8a  (16 bytes)
DATA_tamano_formas:
	defb 001h,001h	; 9f7a
	defb 002h,001h	; 9f7c
	defb 002h,002h	; 9f7e
	defb 002h,003h	; 9f80
	defb 003h,002h	; 9f82
	defb 004h,002h	; 9f84
	defb 004h,004h	; 9f86
	defb 001h,002h	; 9f88

; ======================================================================
; CODIGO 0x9f8a..0x9f9d  (19 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Un paso de un enemigo.
; ----------------------------------------------------------------------
mueve_enemigo:
	ld a,(iy+005h)		;9f8a   ; la bandera
	cp 006h		;9f8d   ; solo la tiene la bandera
	jr nz,$+20		;9f8f   ; los demas, siempre
	ld a,(0a5ach)		;9f91   ; la bandera, una vuelta de cada tres
	cp 002h		;9f94
	jr z,$+9		;9f96   ; toca moverla
	inc a			;9f98
	ld (0a5ach),a		;9f99   ; y esta vuelta, no
	ret			;9f9c

; ----------------------------------------------------------------------
; DATOS tamano_2x2: Un "dibujo" de 2 x 2 casillas, solo para 0x9440
;   0x9f9d..0x9f9f  (2 bytes)
DATA_tamano_2x2:
	defb 002h,002h	; 9f9d

; ======================================================================
; CODIGO 0x9f9f..0xa219  (634 bytes)
; ======================================================================


bandera_toca:
	xor a			;9f9f
	ld (0a5ach),a		;9fa0
enemigo_solido:
	ld a,(iy+007h)		;9fa3   ; el erizo (tipo 0x13)
	cp 013h		;9fa6
	jr z,enemigo_libera		;9fa8   ; y la rueda (tipo 0x0C) son obstaculos
	cp 00ch		;9faa
	jr nz,enemigo_paso		;9fac
enemigo_libera:
	ld e,(iy+000h)		;9fae
	ld d,(iy+001h)		;9fb1
	ld a,040h		;9fb4   ; deja libres las casillas donde estaba
	ld hl,09f9dh		;9fb6   ; un rectangulo de 2 x 2
	call apunta_choques		;9fb9   ; las suelta
enemigo_paso:
	ld e,(iy+008h)		;9fbc   ; la velocidad
	ld l,(iy+000h)		;9fbf
	ld h,(iy+001h)		;9fc2
	ld a,(iy+00ah)		;9fc5   ; de lado o arriba y abajo
	or a			;9fc8
	jp z,enemigo_de_lado		;9fc9
	ld a,h			;9fcc   ; arriba y abajo
	add a,e			;9fcd   ; la altura que tendria
	cp (iy+00bh)		;9fce   ; un limite
	jr nc,enemigo_da_la_vuelta		;9fd1   ; se pasa
	cp (iy+00ch)		;9fd3   ; y el otro
	jr c,enemigo_da_la_vuelta		;9fd6   ; se pasa
	ld h,a			;9fd8
	jr enemigo_guarda		;9fd9
enemigo_de_lado:
	ld a,l			;9fdb
	add a,e			;9fdc   ; la X que tendria
	cp (iy+00ch)		;9fdd   ; el limite de la derecha
	jr nc,enemigo_da_la_vuelta		;9fe0   ; se pasa
	cp (iy+00bh)		;9fe2   ; y el de la izquierda
	jr c,enemigo_da_la_vuelta		;9fe5   ; se pasa
	ld l,a			;9fe7
	jr enemigo_guarda		;9fe8
enemigo_da_la_vuelta:
	ld a,e			;9fea   ; la velocidad, al reves
	neg		;9feb   ; cambia de signo
	ld (iy+008h),a		;9fed   ; desde la vuelta que viene
	push hl			;9ff0
	ld c,(iy+007h)		;9ff1
	ld b,000h		;9ff4
	ld hl,08b3ch		;9ff6   ; y los dibujos del otro lado, si los tiene
	add hl,bc			;9ff9
	ld a,(iy+009h)		;9ffa
	xor (hl)			;9ffd   ; 4 o 0
	ld (iy+009h),a		;9ffe
	pop hl			;a001
enemigo_guarda:
	ld (iy+001h),h		;a002
	ld (iy+000h),l		;a005   ; la X y la altura nuevas
	ld a,(iy+009h)		;a008
	and 004h		;a00b   ; el lado se queda
	ld b,a			;a00d
	ld a,(iy+009h)		;a00e   ; el cuadro de ahora
	inc a			;a011
	and 003h		;a012   ; y el cuadro avanza, de 0 a 3
	or b			;a014
	ld (iy+009h),a		;a015   ; el cuadro nuevo
	call dibujo_enemigo		;a018   ; la direccion del dibujo
	call pinta_sprite		;a01b   ; lo pinta
	xor a			;a01e
	ld (0a5a7h),a		;a01f   ; para la prueba que viene
	ld a,(iy+007h)		;a022   ; erizo o rueda
	cp 013h		;a025
	jr z,enemigo_ocupa		;a027
	cp 00ch		;a029
	ret nz			;a02b   ; los demas no estorban
enemigo_ocupa:
	ld e,(iy+000h)		;a02c
	ld d,(iy+001h)		;a02f
	xor a			;a032   ; vuelve a ocupar sus casillas
	ld hl,09f9dh		;a033   ; un rectangulo de 2 x 2
	call apunta_choques		;a036   ; se quedan ocupadas
	ret			;a039

; ----------------------------------------------------------------------
; El dibujo que toca: el primero del tipo mas cuadro por tamano. IX = la entrada de la tabla de tipos.
; ----------------------------------------------------------------------
dibujo_enemigo:
	ld a,(iy+007h)		;a03a
	add a,a			;a03d   ; cuatro bytes por tipo
	add a,a			;a03e
	ld e,a			;a03f
	ld d,000h		;a040
	ld ix,08adch		;a042   ; la tabla de tipos
	add ix,de		;a046
	ld l,(ix+000h)		;a048   ; el primer dibujo
	ld h,(ix+001h)		;a04b
	ld a,(iy+00dh)		;a04e   ; bytes por dibujo
	ld e,a			;a051
	or a			;a052   ; 0 quiere decir 256
	jr nz,L_A056		;a053
	inc d			;a055   ; 256
L_A056:
	ld a,(iy+009h)		;a056
	inc a			;a059
dibujo_enemigo_suma:
	dec a			;a05a
	jr z,L_A060		;a05b
	add hl,de			;a05d
	jr dibujo_enemigo_suma		;a05e
L_A060:
	ld (iy+002h),l		;a060   ; en la ficha
	ld (iy+003h),h		;a063
	ret			;a066

; ----------------------------------------------------------------------
; Los dardos.
; ----------------------------------------------------------------------
mueve_dardos:
	ld a,(0a5adh)		;a067
	or a			;a06a
	ret z			;a06b   ; sin dardos
	ld iy,(09509h)		;a06c   ; la primera ficha de dardo
dardo:
	push af			;a070
	ld a,(iy+00ah)		;a071   ; hacia abajo o de lado?
	cp 001h		;a074
	jp z,dardo_del_techo		;a076   ; los que caen, aparte
	ld a,(iy+004h)		;a079   ; 3: volando
	cp 003h		;a07c   ; ya va volando?
	jp z,dardo_vuela		;a07e   ; ya va volando
	ld a,(0960ch)		;a081   ; la altura de los pies de Phantomas
	sub 00fh		;a084   ; los pies: 15 por debajo de la cabeza
	ld b,a			;a086
	ld a,(iy+007h)		;a087
	sub b			;a08a   ; si esta dentro de los 16 pixeles de encima, dispara
	jr c,dardo_toca		;a08b   ; esta mas arriba
	cp 010h		;a08d   ; 16 pixeles
	jr nc,dardo_toca		;a08f   ; o mas abajo
dardo_dispara:
	ld a,(iy+007h)		;a091   ; lo saca a la vista
	ld (iy+001h),a		;a094   ; aparece
	ld (iy+004h),003h		;a097   ; volando
	call pinta_sprite		;a09b   ; lo pinta
	ld a,003h		;a09e   ; sonido 3
	call sonido		;a0a0   ; suena
dardo_toca:
	call toca_dardo		;a0a3   ; toca a Phantomas?
	call quita_fuerza		;a0a6   ; le quita fuerza
	pop af			;a0a9
	ld de,00010h		;a0aa   ; 16 bytes por ficha
	add iy,de		;a0ad
	dec a			;a0af
	jr nz,dardo		;a0b0   ; el siguiente
	ret			;a0b2

; ----------------------------------------------------------------------
; Mira si toca el dardo IY: su tamano esta en los dos bytes de delante del dibujo.
; ----------------------------------------------------------------------
toca_dardo:
	ld l,(iy+002h)		;a0b3
	ld h,(iy+003h)		;a0b6
	dec hl			;a0b9   ; el byte de delante del dibujo
	ld d,(hl)			;a0ba   ; alto
	dec hl			;a0bb
	ld e,(hl)			;a0bc   ; ancho
	ld l,(iy+000h)		;a0bd
	ld h,(iy+001h)		;a0c0
	call toca_a_phantomas		;a0c3   ; contesta en 0xA5A7
	ret			;a0c6
dardo_del_techo:
	ld a,(iy+004h)		;a0c7
	cp 003h		;a0ca
	jr z,dardo_baja		;a0cc   ; ya va volando
	ld a,(0960bh)		;a0ce   ; dispara si Phantomas esta justo debajo
	add a,003h		;a0d1   ; el cuerpo, 3 pasos
	sub (iy+000h)		;a0d3
	jp c,dardo_toca		;a0d6   ; aun no llega
	cp 005h		;a0d9   ; con cinco columnas de margen
	jp nc,dardo_toca		;a0db   ; ya ha pasado
	jr dardo_dispara		;a0de
dardo_vuela:
	call pinta_sprite		;a0e0   ; lo pinta donde esta
	ld a,(iy+000h)		;a0e3   ; avanza
	add a,(iy+008h)		;a0e6   ; mas la velocidad
	cp (iy+00bh)		;a0e9   ; ha llegado al otro lado?
	jr z,dardo_llega		;a0ec   ; si
	ld (iy+000h),a		;a0ee   ; la X nueva
dardo_sigue:
	jr dardo_toca		;a0f1
dardo_llega:
	ld a,(iy+00ch)		;a0f3   ; vuelve a su sitio
	ld (iy+000h),a		;a0f6
dardo_espera:
	ld (iy+004h),000h		;a0f9   ; a esperar
	ld (iy+001h),0e8h		;a0fd   ; altura 0xE8: fuera de la vista
	call pinta_sprite		;a101   ; lo esconde
	jr dardo_toca		;a104
dardo_baja:
	call pinta_sprite		;a106   ; lo pinta donde esta
	ld a,(iy+001h)		;a109
	add a,(iy+008h)		;a10c   ; la velocidad es -8
	cp (iy+00bh)		;a10f
	jr z,dardo_llega_abajo		;a112   ; ha llegado abajo
	ld (iy+001h),a		;a114   ; la altura nueva
	jr dardo_sigue		;a117
dardo_llega_abajo:
	ld a,(iy+00ch)		;a119
	ld (iy+001h),a		;a11c   ; vuelve arriba
	jr dardo_espera		;a11f

; ----------------------------------------------------------------------
; Lo que cae del techo, al entrar: solo pintarlo.
; ----------------------------------------------------------------------
pinta_lo_que_cae:
	ld hl,(09484h)		;a121
	ld a,(hl)			;a124   ; no hay
	or a			;a125
	ret z			;a126
	ld b,a			;a127
	inc hl			;a128
pinta_uno_que_cae:
	push bc			;a129
	ld de,0a219h		;a12a   ; copia la ficha: estado, X, altura, dibujo, principio, final y color
	ld bc,00007h		;a12d   ; siete bytes
	ldir		;a130
	push hl			;a132
	call dibujo_que_cae		;a133   ; su dibujo
	ld a,(0a21fh)		;a136
	call pinta_que_cae		;a139   ; lo pinta en el techo
	pop hl			;a13c
	pop bc			;a13d
	djnz pinta_uno_que_cae		;a13e   ; el siguiente
	ret			;a140

; ----------------------------------------------------------------------
; HL = el dibujo de lo que cae.
; ----------------------------------------------------------------------
dibujo_que_cae:
	ld a,(0a21ch)		;a141
	ld e,a			;a144
	ld d,000h		;a145
	ld hl,08ac8h		;a147   ; la tabla de lo que cae
	add hl,de			;a14a
	ld a,(hl)			;a14b   ; la direccion
	inc hl			;a14c
	ld h,(hl)			;a14d
	ld l,a			;a14e
	ret			;a14f

; ----------------------------------------------------------------------
; Lo que cae: espera a que pase por debajo, cae hasta su sitio y, si le da, cuesta una vida.
; ----------------------------------------------------------------------
mueve_lo_que_cae:
	ld hl,(09484h)		;a150
	ld a,(hl)			;a153
	or a			;a154
	ret z			;a155   ; nada
	ld b,a			;a156
	inc hl			;a157
uno_que_cae:
	push bc			;a158
	push hl			;a159
	ld iy,0a219h		;a15a   ; IY = la ficha, para los limites
	ld de,0a219h		;a15e
	ld bc,00007h		;a161   ; siete bytes
	ldir		;a164
	call dibujo_que_cae		;a166   ; HL = el dibujo
	ld a,(0a219h)		;a169   ; 0: esperando
	or a			;a16c
	jr z,cae_espera		;a16d
	dec a			;a16f   ; 1: cayendo. 2: ya ha caido
	jr z,cayendo		;a170   ; a caer
guarda_lo_que_cae:
	pop de			;a172
	ld hl,0a219h		;a173
	ld bc,00007h		;a176   ; siete bytes
	ldir		;a179   ; guarda la ficha
	ex de,hl			;a17b
	pop bc			;a17c
	djnz uno_que_cae		;a17d   ; el siguiente
	ret			;a17f
cae_espera:
	ld a,(0960bh)		;a180   ; la X de Phantomas mas 4
	add a,004h		;a183
	cp (iy+001h)		;a185   ; aun no ha llegado
	jr c,guarda_lo_que_cae		;a188
	ld a,(hl)			;a18a   ; el ancho del dibujo
	add a,a			;a18b
	add a,(iy+001h)		;a18c
	ld b,a			;a18f
	ld a,(0960bh)		;a190   ; o ya ha pasado
	dec a			;a193   ; un paso de margen
	cp b			;a194
	jr nc,guarda_lo_que_cae		;a195
	ld (iy+000h),001h		;a197   ; debajo: empieza a caer
	jr guarda_lo_que_cae		;a19b
cayendo:
	ld a,(0a21bh)		;a19d   ; el tono baja con el
	neg		;a1a0
	ld (0aaf2h),a		;a1a2   ; en la ficha del sonido 9
	ld a,009h		;a1a5   ; sonido 9
	push hl			;a1a7
	call sonido		;a1a8   ; suena
	pop hl			;a1ab
	ld a,(0a21fh)		;a1ac   ; lo borra
	or 040h		;a1af   ; deja libre su sitio
	call pinta_que_cae		;a1b1   ; invertido otra vez: desaparece
	ld a,(0a21bh)		;a1b4   ; cuatro pixeles mas abajo
	sub 004h		;a1b7   ; cuatro menos de altura
	ld (0a21bh),a		;a1b9
	cp (iy+005h)		;a1bc   ; ha llegado?
	jr nz,cayendo_pinta		;a1bf   ; aun no
	ld (iy+000h),002h		;a1c1   ; se queda ahi
cayendo_pinta:
	xor a			;a1c5
	ld (0a5a7h),a		;a1c6
	ld a,(0a21fh)		;a1c9
	call pinta_que_cae		;a1cc   ; lo pinta y ocupa su sitio: una vez abajo se puede pisar
	ld e,(hl)			;a1cf   ; el tamano
	inc hl			;a1d0
	ld d,(hl)			;a1d1
	push hl			;a1d2
	ld hl,(0a21ah)		;a1d3   ; y el sitio
	call toca_a_phantomas		;a1d6   ; le da?
	pop hl			;a1d9
	ld a,(0a5a7h)		;a1da
	cp 001h		;a1dd
	call z,aplastado		;a1df   ; le ha dado
	jp guarda_lo_que_cae		;a1e2

; ----------------------------------------------------------------------
; Le ha dado: una vida, y vuelta a donde entro en la pantalla. La fuerza no cambia.
; ----------------------------------------------------------------------
aplastado:
	call tiembla		;a1e5   ; el ruido y el temblor
	ld hl,09492h		;a1e8   ; una vida menos
	dec (hl)			;a1eb   ; 0x9492
	jp m,fin_de_partida		;a1ec   ; no quedaban
	call pinta_vidas		;a1ef   ; el marcador
	ld iy,0960bh		;a1f2
	ld hl,(0a5aah)		;a1f6   ; donde entro
	ld (0960bh),hl		;a1f9   ; alli
	xor a			;a1fc   ; sin saltar
	ld (0a5a2h),a		;a1fd
	call pinta_sprite		;a200   ; lo pinta
	ret			;a203

; ----------------------------------------------------------------------
; Pinta lo que cae, invirtiendo.
; ----------------------------------------------------------------------
pinta_que_cae:
	push hl			;a204
	push af			;a205
	ld a,0aeh		;a206   ; 0xAE: distinto de 0
	ld (0895bh),a		;a208   ; invirtiendo
	pop af			;a20b
	ld de,(0a21ah)		;a20c
	call dibuja		;a210   ; lo pinta
	pop hl			;a213
	xor a			;a214
	ld (0895bh),a		;a215   ; otra vez tapando
	ret			;a218

; ----------------------------------------------------------------------
; DATOS cae_ficha: Lo que cae y se mira ahora: estado (0 espera, 1 cae, 2
;   abajo), X, altura, dibujo, altura del principio, la del final y color
;   0xa219..0xa220  (7 bytes)
DATA_cae_ficha:
	defb 000h,000h,000h,000h,000h,000h,000h	; a219

; ======================================================================
; CODIGO 0xa220..0xa405  (485 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los ascensores: se mueven entre sus dos extremos y llevan a Phantomas encima.
; ----------------------------------------------------------------------
mueve_ascensores:
	ld iy,(09b71h)		;a220
	ld a,(09b73h)		;a224   ; cuantos hay
	or a			;a227
	ret z			;a228   ; sin ascensores
	ld b,a			;a229
ascensor:
	push bc			;a22a
	ld a,046h		;a22b   ; deja libres sus casillas
	call ascensor_choques		;a22d
	ld a,(iy+00ah)		;a230   ; de lado o arriba y abajo
	or a			;a233
	jp z,ascensor_de_lado		;a234   ; de lado
	call va_encima		;a237   ; va encima?
	or a			;a23a
	jr z,ascensor_avanza		;a23b   ; no va encima
	ld a,(iy+008h)		;a23d   ; subiendo?
	cp 004h		;a240   ; 4 es subir
	jp z,ascensor_sube		;a242   ; sube
ascensor_baja:
	xor a			;a245   ; mira debajo de los pies
	ld (0a5a3h),a		;a246
	call mira_vertical		;a249
	ld a,(0a5a7h)		;a24c   ; la respuesta
	or a			;a24f   ; hay suelo: no baja mas
	jr z,ascensor_avanza		;a250   ; con suelo debajo, el ascensor sigue solo
ascensor_lleva:
	ld a,(0960ch)		;a252   ; Phantomas se mueve con el
	add a,(iy+008h)		;a255   ; lo que se mueva el ascensor
	ld (0960ch),a		;a258
	push iy		;a25b
	ld iy,0960bh		;a25d   ; la ficha de Phantomas
	call pinta_sprite		;a261   ; a Phantomas, primero
	pop iy		;a264
ascensor_avanza:
	ld a,(iy+008h)		;a266
	add a,(iy+001h)		;a269
	ld (iy+001h),a		;a26c   ; la altura nueva
	ld a,(iy+001h)		;a26f
ascensor_extremo:
	cp (iy+00bh)		;a272   ; en un extremo
	jr z,ascensor_da_la_vuelta		;a275   ; si
	cp (iy+00ch)		;a277   ; o en el otro
	jr nz,ascensor_pinta		;a27a
ascensor_da_la_vuelta:
	ld a,(iy+008h)		;a27c
	neg		;a27f
	ld (iy+008h),a		;a281   ; al reves
ascensor_pinta:
	call pinta_sprite		;a284   ; lo pinta
	ld a,006h		;a287   ; y ocupa sus casillas: se puede pisar
	call ascensor_choques		;a289
	ld de,00010h		;a28c   ; 16 bytes por ficha
	add iy,de		;a28f
	pop bc			;a291
	djnz ascensor		;a292   ; el siguiente
	ret			;a294

; ----------------------------------------------------------------------
; Subiendo con Phantomas encima: si arriba no hay sitio, se da la vuelta.
; ----------------------------------------------------------------------
ascensor_sube:
	ld a,001h		;a295   ; mira encima de la cabeza
	ld (0a5a3h),a		;a297   ; mira encima
	call mira_vertical		;a29a
	ld a,(0a5a7h)		;a29d
	cp 001h		;a2a0
	jp z,ascensor_lleva		;a2a2   ; hay sitio: suben juntos
	ld (iy+008h),0fch		;a2a5   ; hacia abajo
	jp ascensor_baja		;a2a9
ascensor_de_lado:
	call va_encima		;a2ac   ; va encima?
	or a			;a2af
	jr z,ascensor_avanza_de_lado		;a2b0   ; no va encima
	ld a,(iy+008h)		;a2b2   ; hacia donde va, para buscar pared
	and 002h		;a2b5   ; -1 tiene el bit 1 puesto
	srl a		;a2b7
	ld (0a5aeh),a		;a2b9
	call mira_pared		;a2bc   ; hay pared?
	ld a,(0a5a7h)		;a2bf   ; la respuesta
	cp 001h		;a2c2   ; con pared no lo lleva: el ascensor sigue sin el
	jr z,ascensor_avanza_de_lado		;a2c4
	ld e,(iy+008h)		;a2c6   ; la velocidad
	ld a,e			;a2c9
	cp 001h		;a2ca
	ld a,(0960bh)		;a2cc
	jr z,ascensor_borde_izquierdo		;a2cf   ; 1, a la derecha
	cp 03ch		;a2d1   ; en el borde derecho
	jp z,sale_derecha_pop		;a2d3   ; cambia de pantalla
	jr ascensor_lleva_de_lado		;a2d6
ascensor_borde_izquierdo:
	or a			;a2d8
	jp z,sale_izquierda_pop		;a2d9   ; cambia de pantalla
ascensor_lleva_de_lado:
	add a,e			;a2dc   ; un paso con el ascensor
	ld (0960bh),a		;a2dd
	push iy		;a2e0
	ld iy,0960bh		;a2e2
	call pinta_sprite		;a2e6   ; a Phantomas, primero
	pop iy		;a2e9
ascensor_avanza_de_lado:
	ld a,(iy+000h)		;a2eb
	add a,(iy+008h)		;a2ee
	ld (iy+000h),a		;a2f1   ; la X nueva
	jp ascensor_extremo		;a2f4

; ----------------------------------------------------------------------
; A = 1 si Phantomas esta de pie sobre el ascensor IY.
; ----------------------------------------------------------------------
va_encima:
	ld a,(iy+001h)		;a2f7   ; 16 pixeles por encima, justos
	add a,010h		;a2fa   ; la altura de los pies encima del ascensor
	ld b,a			;a2fc
	ld a,(0960ch)		;a2fd
	cp b			;a300
	jr nz,no_va_encima		;a301   ; no esta a su altura
	ld a,(iy+000h)		;a303   ; y no se sale por los lados
	ld b,a			;a306
	ld a,(0960bh)		;a307   ; X + 3 a la izquierda
	add a,003h		;a30a
	cp b			;a30c
	jr c,no_va_encima		;a30d
	sub 003h		;a30f
	ld e,a			;a311
	ld a,b			;a312
	add a,004h		;a313   ; X + 4 a la derecha
	ld b,a			;a315
	ld a,e			;a316
	cp b			;a317
	jr nc,no_va_encima		;a318
	ld a,001h		;a31a   ; va encima
	ret			;a31c
no_va_encima:
	xor a			;a31d
	ret			;a31e

; ----------------------------------------------------------------------
; Apunta el ascensor en el mapa de choques: A = 0x46 lo deja libre, 6 lo ocupa.
; ----------------------------------------------------------------------
ascensor_choques:
	ld hl,09f9dh		;a31f
	ld e,(iy+000h)		;a322
	ld d,(iy+001h)		;a325
	push iy		;a328
	call apunta_choques		;a32a   ; ocupadas o libres
	pop iy		;a32d
	ret			;a32f

; ----------------------------------------------------------------------
; Los rayos: 0x20 vueltas encendidos y 0x30 apagados.
; ----------------------------------------------------------------------
mueve_rayos:
	ld hl,(0947eh)		;a330
	ld a,(hl)			;a333   ; no hay
	or a			;a334
	ret z			;a335
	inc hl			;a336
rayo:
	push af			;a337
	push hl			;a338
	ld de,0a405h		;a339   ; copia: tipo, reloj, X, altura y hasta donde
	ld bc,00005h		;a33c
	ldir		;a33f   ; cinco bytes
	ld a,(0a59eh)		;a341   ; primera pasada?
	cp 001h		;a344   ; la primera vez no toca
	jp z,rayo_al_entrar		;a346   ; solo pintar
	ld a,(0a406h)		;a349   ; el reloj
	cp 020h		;a34c   ; ahora se enciende
	jp z,rayo_se_enciende		;a34e   ; se enciende
	or a			;a351   ; a cero, se apaga
	jp z,rayo_se_apaga		;a352   ; se apaga
	dec a			;a355
	ld (0a406h),a		;a356
	inc a			;a359
	cp 020h		;a35a   ; por debajo de 0x20 esta encendido
	jp nc,rayo_guarda		;a35c   ; apagado: solo cuenta
	ld a,004h		;a35f   ; sonido 4
	call sonido		;a361   ; suena
	ld a,(0a409h)		;a364   ; hasta donde llega
	ld b,a			;a367
	ld de,00101h		;a368   ; una casilla de ancho o de alto
	ld hl,(0a407h)		;a36b
	ld a,(0a405h)		;a36e   ; 0 tumbado, 1 de pie
	or a			;a371
	jr z,rayo_tumbado		;a372   ; tumbado
	ld a,h			;a374   ; de pie: el alto, en casillas
	sub b			;a375
	srl a		;a376   ; entre 8: casillas
	srl a		;a378
	srl a		;a37a
	ld d,a			;a37c
	jr rayo_toca		;a37d
rayo_tumbado:
	ld a,b			;a37f   ; tumbado: el ancho
	sub l			;a380
	ld e,a			;a381
rayo_toca:
	call toca_a_phantomas		;a382   ; lo toca?
	call quita_fuerza		;a385   ; quita fuerza en cada vuelta
rayo_guarda:
	pop de			;a388
	ld hl,0a405h		;a389
	ld bc,00005h		;a38c
	ldir		;a38f   ; guarda la ficha
	push de			;a391
rayo_siguiente:
	pop hl			;a392
	pop af			;a393
	dec a			;a394
	jp nz,rayo		;a395   ; el siguiente
	ret			;a398

; ----------------------------------------------------------------------
; La primera vez: si estaba encendido, lo pinta.
; ----------------------------------------------------------------------
rayo_al_entrar:
	ld a,(0a406h)		;a399   ; el reloj
	or a			;a39c
	jr nz,rayo_al_entrar_2		;a39d
	ld a,050h		;a39f   ; con el reloj a 0, a empezar
	ld (0a406h),a		;a3a1   ; 80 vueltas
	jr rayo_guarda		;a3a4
rayo_al_entrar_2:
	cp 020h		;a3a6   ; por debajo de 0x20 estaba encendido
	jr nc,rayo_siguiente		;a3a8   ; apagado
rayo_se_enciende:
	dec a			;a3aa
	ld (0a406h),a		;a3ab   ; 0x1F: encendido
rayo_pinta:
	ld a,(0a405h)		;a3ae   ; de pie o tumbado
	or a			;a3b1
	push af			;a3b2
	call nz,rayo_pinta_de_pie		;a3b3   ; de pie
	pop af			;a3b6
	call z,rayo_pinta_tumbado		;a3b7   ; tumbado
	jr rayo_guarda		;a3ba
rayo_se_apaga:
	ld a,050h		;a3bc   ; 0x50 vueltas hasta la siguiente
	ld (0a406h),a		;a3be   ; apagado
	jr rayo_pinta		;a3c1   ; invertido otra vez: desaparece

; ----------------------------------------------------------------------
; Pinta el rayo tumbado, casilla a casilla, invirtiendo.
; ----------------------------------------------------------------------
rayo_pinta_tumbado:
	ld de,(0a407h)		;a3c3
	ld a,0aeh		;a3c7   ; 0xAE: distinto de 0
	ld (0895bh),a		;a3c9   ; invirtiendo
rayo_trozo_tumbado:
	ld a,047h		;a3cc   ; blanco, y se puede pasar
	push de			;a3ce
	ld hl,0b95ah		;a3cf   ; el trozo tumbado
	call dibuja		;a3d2   ; lo pinta
	pop de			;a3d5
	inc e			;a3d6   ; 8 pixeles mas alla
	inc e			;a3d7
	ld a,(0a409h)		;a3d8
	cp e			;a3db
	jr nz,rayo_trozo_tumbado		;a3dc   ; hasta el final
	xor a			;a3de
	ld (0895bh),a		;a3df
	ret			;a3e2

; ----------------------------------------------------------------------
; Pinta el rayo de pie.
; ----------------------------------------------------------------------
rayo_pinta_de_pie:
	ld de,(0a407h)		;a3e3
	ld a,0aeh		;a3e7   ; 0xAE: distinto de 0
	ld (0895bh),a		;a3e9   ; invirtiendo
rayo_trozo_de_pie:
	ld a,047h		;a3ec
	push de			;a3ee
	ld hl,0cc32h		;a3ef   ; el trozo de pie
	call dibuja		;a3f2   ; lo pinta
	pop de			;a3f5
	ld a,d			;a3f6   ; 8 lineas mas abajo
	sub 008h		;a3f7
	ld d,a			;a3f9
	ld a,(0a409h)		;a3fa
	cp d			;a3fd   ; hasta donde
	jr nz,rayo_trozo_de_pie		;a3fe   ; hasta el final
	xor a			;a400
	ld (0895bh),a		;a401
	ret			;a404

; ----------------------------------------------------------------------
; DATOS rayo_ficha: El rayo que se mira: tipo (0 tumbado, 1 de pie), reloj, X,
;   altura y hasta donde
;   0xa405..0xa40a  (5 bytes)
DATA_rayo_ficha:
	defb 000h,000h,000h,000h,000h	; a405

; ======================================================================
; CODIGO 0xa40a..0xa4cf  (197 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los fuegos: cuatro dibujos mientras arden, 0x30 vueltas, y 0x20 apagados.
; ----------------------------------------------------------------------
mueve_fuegos:
	ld hl,(0947ch)		;a40a
	ld a,(hl)			;a40d   ; no hay
	or a			;a40e
	ret z			;a40f
	inc hl			;a410
fuego:
	push af			;a411
	push hl			;a412
	ld de,0a4cfh		;a413   ; copia: reloj, tipo, dibujo, X y altura
	ld bc,00005h		;a416
	ldir		;a419   ; cinco bytes
	ld a,(0a59eh)		;a41b   ; primera pasada?
	cp 001h		;a41e   ; la primera vez
	jr z,fuego_al_entrar		;a420   ; solo pintar
	ld a,(0a4cfh)		;a422   ; el reloj
	cp 030h		;a425   ; ahora se enciende
	jr z,fuego_se_enciende		;a427
	or a			;a429   ; y ahora se apaga
	jr z,fuego_se_apaga		;a42a
	cp 030h		;a42c   ; ardiendo
	jr c,fuego_arde		;a42e   ; arde
	dec a			;a430   ; apagado: cuenta
	ld (0a4cfh),a		;a431
	ld a,(0a4d0h)		;a434   ; y espera lo que tardaria en pintarlo
	ld bc,00300h		;a437   ; el grande tarda mas
	or a			;a43a
	jr nz,fuego_espera		;a43b
	ld bc,00100h		;a43d   ; el pequeno
fuego_espera:
	dec bc			;a440
	ld a,b			;a441
	or c			;a442
	jr nz,fuego_espera		;a443
fuego_guarda:
	pop de			;a445
	ld hl,0a4cfh		;a446
	ld bc,00005h		;a449
	ldir		;a44c   ; guarda la ficha
	push de			;a44e
fuego_siguiente:
	pop hl			;a44f
	pop af			;a450
	dec a			;a451
	jr nz,fuego		;a452   ; el siguiente
	ret			;a454
fuego_al_entrar:
	ld a,(0a4cfh)		;a455   ; el reloj
	or a			;a458
	jr nz,fuego_al_entrar_2		;a459
	ld a,050h		;a45b   ; a empezar
	ld (0a4cfh),a		;a45d
	jr fuego_guarda		;a460
fuego_al_entrar_2:
	cp 030h		;a462   ; por debajo de 0x30 ardia
	jr nc,fuego_siguiente		;a464   ; apagado
fuego_se_enciende:
	dec a			;a466
	jr fuego_pinta		;a467
fuego_se_apaga:
	ld a,050h		;a469   ; 0x50 vueltas
fuego_pinta:
	ld (0a4cfh),a		;a46b
	call pinta_fuego		;a46e   ; lo pinta: aparece o desaparece
	jr fuego_guarda		;a471
fuego_arde:
	dec a			;a473
	ld (0a4cfh),a		;a474   ; el reloj baja
	call pinta_fuego		;a477   ; borra el dibujo de ahora
	ld a,(0a4d1h)		;a47a   ; el siguiente, de cuatro
	dec a			;a47d
	and 003h		;a47e
	ld (0a4d1h),a		;a480   ; el dibujo nuevo
	xor a			;a483
	ld (0a5a7h),a		;a484
	call pinta_fuego		;a487   ; y lo pinta
	ld a,(0a4d0h)		;a48a   ; el tamano: 1 x 1 o 2 x 2
	or a			;a48d
	ld de,00101h		;a48e
	jr z,L_A496		;a491   ; el pequeno
	ld de,00202h		;a493   ; el grande
L_A496:
	ld hl,(0a4d2h)		;a496   ; donde esta
	call toca_a_phantomas		;a499   ; toca a Phantomas?
	call quita_fuerza		;a49c   ; le quita fuerza
	jp fuego_guarda		;a49f

; ----------------------------------------------------------------------
; Pinta el fuego invirtiendo: 0 el pequeno (la llama de las velas), 1 el grande.
; ----------------------------------------------------------------------
pinta_fuego:
	ld hl,0cc8ah		;a4a2   ; un dibujo antes del primero
	ld de,0000ah		;a4a5   ; diez bytes por dibujo: una casilla
	ld a,(0a4d0h)		;a4a8
	or a			;a4ab
	jr z,pinta_fuego_cual		;a4ac   ; el pequeno
	ld hl,0cc9ah		;a4ae   ; un dibujo antes del primero de los grandes
	ld de,00022h		;a4b1   ; 34 bytes por dibujo: 2 x 2
pinta_fuego_cual:
	ld a,(0a4d1h)		;a4b4
	inc a			;a4b7
	ld b,a			;a4b8
pinta_fuego_suma:
	add hl,de			;a4b9
	djnz pinta_fuego_suma		;a4ba   ; cuatro dibujos seguidos
	ld de,(0a4d2h)		;a4bc
	ld a,0aeh		;a4c0   ; 0xAE: distinto de 0
	ld (0895bh),a		;a4c2   ; invirtiendo
	ld a,042h		;a4c5   ; rojo
	call dibuja		;a4c7   ; lo pinta
	xor a			;a4ca
	ld (0895bh),a		;a4cb   ; otra vez tapando
	ret			;a4ce

; ----------------------------------------------------------------------
; DATOS fuego_ficha: El fuego que se mira: reloj, tipo, dibujo, X y altura
;   0xa4cf..0xa4d4  (5 bytes)
DATA_fuego_ficha:
	defb 000h,000h,000h,000h,000h	; a4cf

; ======================================================================
; CODIGO 0xa4d4..0xa59e  (202 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Toca a Phantomas lo que esta en X = L, altura H, de E x D casillas? 0xA5A7 = 1 si lo toca.
; ----------------------------------------------------------------------
toca_a_phantomas:
	xor a			;a4d4
	ld (0a5a7h),a		;a4d5   ; de entrada, no
	ld a,(0960bh)		;a4d8   ; la X de Phantomas mas 3
	add a,003h		;a4db   ; tres pasos: el ancho del cuerpo
	cp l			;a4dd   ; esta a su derecha
	ret c			;a4de
	sub 003h		;a4df
	ld c,a			;a4e1
	ld a,e			;a4e2   ; el ancho, en pasos de 4 pixeles
	add a,a			;a4e3
	add a,l			;a4e4
	cp c			;a4e5   ; esta a su izquierda
	ret c			;a4e6
	ld a,(0960ch)		;a4e7   ; los pies de Phantomas
	sub 00fh		;a4ea
	cp h			;a4ec
	ret nc			;a4ed   ; esta por debajo
	add a,00eh		;a4ee   ; la cabeza
	ld c,a			;a4f0
	ld a,d			;a4f1   ; el alto, por 8
	add a,a			;a4f2
	add a,a			;a4f3
	add a,a			;a4f4
	neg		;a4f5   ; hacia abajo
	add a,h			;a4f7
	cp c			;a4f8   ; esta por encima
	ret nc			;a4f9
	ld a,001h		;a4fa   ; lo toca
	ld (0a5a7h),a		;a4fc
	ret			;a4ff

; ----------------------------------------------------------------------
; Si le ha tocado algo, un punto de fuerza menos. En el foso de la entrada, la partida entera.
; ----------------------------------------------------------------------
quita_fuerza:
	ld a,(0a5a7h)		;a500   ; le ha tocado?
	cp 001h		;a503   ; 1 es que si
	ret nz			;a505   ; no le toca nada
	ld a,(09506h)		;a506   ; las columnas 0 y 1
	cp 002h		;a509
	jr nc,quita_un_punto		;a50b   ; no es el foso
	ld a,(09507h)		;a50d   ; de la fila 9
	cp 009h		;a510
	jr z,fin_de_partida		;a512   ; el foso: se acabo la partida
quita_un_punto:
	ld a,005h		;a514   ; cinco golpes de altavoz
	ld hl,00200h		;a516   ; la espera entre golpes
	call golpes		;a519   ; suena
	call pinta_marca		;a51c
	ld a,(09491h)		;a51f   ; un punto menos
	dec a			;a522
	ld (09491h),a		;a523   ; la fuerza nueva
	jp p,quita_fuerza_pinta		;a526   ; le queda
	ld hl,09492h		;a529   ; una vida menos
	dec (hl)			;a52c   ; la cuenta de vidas
	jp m,fin_de_partida		;a52d   ; no quedaban
	call pinta_vidas		;a530   ; el marcador
	ld a,058h		;a533   ; la barra llena
	ld (09491h),a		;a535   ; 0x58
quita_fuerza_pinta:
	jp pinta_marca		;a538

; ----------------------------------------------------------------------
; Se acabo la partida: a la presentacion, sin mas.
; ----------------------------------------------------------------------
fin_de_partida:
	call pinta_marca		;a53b
	call tiembla		;a53e   ; el temblor
	jp presentacion		;a541   ; pierde todo

; ----------------------------------------------------------------------
; El ruido largo de perder una vida: Phantomas tiembla cuatro pixeles arriba y abajo.
; ----------------------------------------------------------------------
tiembla:
	call altavoz		;a544   ; el altavoz, listo
	ld b,010h		;a547   ; 16 veces
tiembla_barrido:
	push bc			;a549
	ld b,050h		;a54a   ; de 80 a 1: el tono sube
tiembla_paso:
	push bc			;a54c
	ld l,b			;a54d   ; la espera entre golpes
	ld h,000h		;a54e
	ld a,002h		;a550   ; dos golpes de altavoz
	call golpes		;a552   ; suena
	ld iy,0960bh		;a555   ; la ficha de Phantomas
	ld a,(iy+001h)		;a559
	xor 004h		;a55c   ; cambia el bit 2 de la altura
	ld (iy+001h),a		;a55e
	call pinta_sprite		;a561   ; lo pinta temblando
	pop bc			;a564
	djnz tiembla_paso		;a565   ; el barrido
	pop bc			;a567
	djnz tiembla_barrido		;a568   ; los 16
	ret			;a56a

; ----------------------------------------------------------------------
; Las vidas, debajo de la cara de Phantomas.
; ----------------------------------------------------------------------
pinta_vidas:
	ld a,(09492h)		;a56b
	call a_decimal		;a56e   ; a cifras
	ld de,01504h		;a571   ; fila 21, columna 4
	call escribe_unidad		;a574   ; solo la ultima
	ret			;a577

; ----------------------------------------------------------------------
; La marca de la fuerza: un sprite que corre por la barra.
; ----------------------------------------------------------------------
pinta_marca:
	ld a,(09491h)		;a578
	ld de,01048h		;a57b   ; X = 0x48 mas la fuerza, altura 0x10
	add a,e			;a57e
	ld e,a			;a57f
pinta_marca_en:
	ld hl,(09b74h)		;a580   ; el ultimo sprite de la pantalla
	push hl			;a583
	ld a,0b0h		;a584   ; la linea
	sub d			;a586
	ld (hl),a			;a587
	inc hl			;a588
	ld (hl),e			;a589
	inc hl			;a58a
	ld e,(hl)			;a58b   ; su patron
	inc hl			;a58c
	ld (hl),00fh		;a58d   ; blanco
	ld d,000h		;a58f
	ld hl,(0f3cdh)		;a591   ; ATRBAS
	add hl,de			;a594
	ex de,hl			;a595
	pop hl			;a596
	ld bc,00004h		;a597
	call 0005ch		;a59a   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM: una entrada
	ret			;a59d

; ----------------------------------------------------------------------
; DATOS primera_pasada: 1 al entrar en una pantalla: las rutinas pintan y no
;   miran choques. Los otros tres bytes no los usa nadie
;   0xa59e..0xa5a2  (4 bytes)
DATA_primera_pasada:
	defb 000h,000h,000h,000h	; a59e

; ----------------------------------------------------------------------
; DATOS salto: 1 si esta saltando
;   0xa5a2..0xa5a3  (1 bytes)
DATA_salto:
	defb 000h	; a5a2

; ----------------------------------------------------------------------
; DATOS donde_mirar: Para 0x9E3B: 1 encima, 0 debajo
;   0xa5a3..0xa5a4  (1 bytes)
DATA_donde_mirar:
	defb 000h	; a5a3

; ----------------------------------------------------------------------
; DATOS salto_baja: 0 sube, 1 baja
;   0xa5a4..0xa5a5  (1 bytes)
DATA_salto_baja:
	defb 000h	; a5a4

; ----------------------------------------------------------------------
; DATOS salto_pasos: Los pasos que quedan
;   0xa5a5..0xa5a6  (1 bytes)
DATA_salto_pasos:
	defb 000h	; a5a5

; ----------------------------------------------------------------------
; DATOS salto_total: Los que son: 5 o 10
;   0xa5a6..0xa5a7  (1 bytes)
DATA_salto_total:
	defb 000h	; a5a6

; ----------------------------------------------------------------------
; DATOS resultado: Lo que contestan las rutinas de choques
;   0xa5a7..0xa5a8  (1 bytes)
DATA_resultado:
	defb 000h	; a5a7

; ----------------------------------------------------------------------
; DATOS sin_lector_A5A8: Lo escribe el juego (0x9BC7, 0x9CDE, 0x9CE8) y no lo
;   lee ninguna instruccion
;   0xa5a8..0xa5aa  (2 bytes)
DATA_sin_lector_A5A8:
	defb 000h,000h	; a5a8

; ----------------------------------------------------------------------
; DATOS donde_entro: X y altura al entrar en la pantalla
;   0xa5aa..0xa5ac  (2 bytes)
DATA_donde_entro:
	defb 000h,000h	; a5aa

; ----------------------------------------------------------------------
; DATOS bandera_cuenta: La bandera se mueve una vuelta de cada tres
;   0xa5ac..0xa5ad  (1 bytes)
DATA_bandera_cuenta:
	defb 000h	; a5ac

; ----------------------------------------------------------------------
; DATOS cuantos_dardos: Los dardos de la pantalla
;   0xa5ad..0xa5ae  (1 bytes)
DATA_cuantos_dardos:
	defb 000h	; a5ad

; ----------------------------------------------------------------------
; DATOS lado_pared: Para 0x9E08: 1 mira a la izquierda. El segundo byte no lo
;   usa nadie
;   0xa5ae..0xa5b0  (2 bytes)
DATA_lado_pared:
	defb 000h,000h	; a5ae

; ======================================================================
; CODIGO 0xa5b0..0xa93b  (907 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; EL COMBATE. Dracula es una estrella que persigue a Phantomas por la pantalla vacia; hacen falta 16 disparos. Los dos se mueven
; con inercia.
; ----------------------------------------------------------------------
combate:
	call 00069h		;a5b0   ; BIOS CLRSPR - Initialises all sprites | fuera los sprites
	call limpia_fichas		;a5b3   ; fichas nuevas
	ld hl,09623h		;a5b6   ; dos sprites: Phantomas y Dracula
	ld (09b74h),hl		;a5b9
	call monta_marca		;a5bc   ; la marca de la fuerza, el tercero
	ld a,040h		;a5bf   ; 0x40 de fuerza, tenga la que tenga
	ld (09491h),a		;a5c1   ; 0x40
	call combate_marca		;a5c4
	ld a,001h		;a5c7   ; el conde, entero
	ld (0a93ch),a		;a5c9
	ld (0948dh),a		;a5cc   ; empieza mirando a la izquierda
	call borra_juego		;a5cf   ; la pantalla, vacia
	ld hl,09024h		;a5d2   ; Phantomas en X = 0x24, altura 0x90
	ld (0960bh),hl		;a5d5   ; su ficha
	call pinta_phantomas_combate		;a5d8   ; lo pinta
	xor a			;a5db   ; ningun disparo acertado
	ld (0a93bh),a		;a5dc
	ld (0a93eh),a		;a5df   ; los dos, parados
	ld (0a940h),a		;a5e2
	ld (0a942h),a		;a5e5
	ld (0a944h),a		;a5e8
	ld hl,09014h		;a5eb   ; el conde en X = 0x14, altura 0x90
	ld (0950bh),hl		;a5ee   ; su ficha
	ld hl,00a02h		;a5f1   ; forma 2
	ld (09510h),hl		;a5f4   ; la forma, y un color que cambia al pintarlo
	ld hl,0961fh		;a5f7   ; su sprite
	ld (09519h),hl		;a5fa   ; el segundo sprite
	call altavoz		;a5fd   ; el altavoz, listo
combate_vuelta:
	ld bc,(0a93dh)		;a600   ; Phantomas: sentido y velocidad de lado
	ld a,(0960bh)		;a604
	call rebota_de_lado		;a607   ; avanza y rebota
	ld (0960bh),a		;a60a   ; la X nueva
	ld (0a93dh),bc		;a60d   ; guarda sentido y velocidad
	ld bc,(0a93fh)		;a611   ; y de arriba abajo
	ld a,(0960ch)		;a615
	call rebota_de_alto		;a618   ; avanza y rebota
	ld (0960ch),a		;a61b   ; la altura nueva
	ld (0a93fh),bc		;a61e
	call pinta_phantomas_combate		;a622   ; lo pinta
	ld hl,(0950bh)		;a625   ; donde esta el conde
	ld de,00202h		;a628   ; 16 x 16
	call toca_a_phantomas		;a62b   ; se tocan?
	ld a,(0a5a7h)		;a62e   ; la respuesta
	or a			;a631
	jp z,combate_conde		;a632   ; no
	ld a,(0960ch)		;a635   ; el ruido depende de la altura
	ld b,a			;a638
	call ruido_de_altura		;a639   ; suena
	ld a,(09491h)		;a63c
	dec a			;a63f   ; un punto menos
	ld (09491h),a		;a640   ; la fuerza nueva
	jr nz,combate_sigue		;a643   ; le queda
	call combate_marca		;a645   ; a cero
	jp fin_de_partida		;a648   ; se acabo, sin mirar las vidas

; ----------------------------------------------------------------------
; Cinco golpes de altavoz, mas graves cuanto mas alto esta.
; ----------------------------------------------------------------------
ruido_de_altura:
	ld l,b			;a64b
	ld h,000h		;a64c
	ld a,005h		;a64e
	call golpes		;a650   ; suena
	ret			;a653
a_ganar:
	jp final		;a654   ; el final
combate_marca:
	ld de,01048h		;a657
	ld a,(09491h)		;a65a
	add a,e			;a65d
	ld e,a			;a65e
	call pinta_marca_en		;a65f   ; mueve la marca
	ret			;a662
combate_sigue:
	call combate_marca		;a663
combate_conde:
	ld a,(0a93ch)		;a666   ; 1: normal; de 2 a 5: estallando
	cp 001h		;a669
	jr z,conde_se_mueve		;a66b   ; normal
	inc a			;a66d
	cp 006h		;a66e   ; ha acabado de estallar?
	jr z,conde_reaparece		;a670
	ld (0a93ch),a		;a672   ; el dibujo siguiente del estallido
	jr conde_se_mueve		;a675
conde_reaparece:
	ld a,001h		;a677
	ld (0a93ch),a		;a679
	ld a,r		;a67c   ; en cualquier sitio: R cambia en cada instruccion
	and 03ch		;a67e   ; X de 0 a 60, de 4 en 4
	ld (0950bh),a		;a680
	ld a,r		;a683   ; la altura
	cp 050h		;a685   ; como poco, 0x50
	jr nc,conde_altura_al_azar		;a687
	add a,050h		;a689   ; y si no llega, 0x50 mas
conde_altura_al_azar:
	ld (0950ch),a		;a68b
	xor a			;a68e   ; parado
	ld (0a942h),a		;a68f
	ld (0a944h),a		;a692
conde_se_mueve:
	ld bc,(0a941h)		;a695   ; de lado
	ld a,(0950bh)		;a699
	call rebota_de_lado		;a69c   ; avanza y rebota
	ld (0950bh),a		;a69f   ; la X nueva
	ld (0a941h),bc		;a6a2   ; guarda sentido y velocidad
	ld bc,(0a943h)		;a6a6   ; y de arriba abajo
	ld a,(0950ch)		;a6aa
	call rebota_de_alto		;a6ad   ; avanza y rebota
	ld (0950ch),a		;a6b0   ; la altura nueva
	ld (0a943h),bc		;a6b3   ; guarda sentido y velocidad
	ld hl,0a942h		;a6b7   ; el conde persigue a Phantomas; primero, de lado
	ld a,(0960bh)		;a6ba
	ld b,a			;a6bd
	ld a,(0950bh)		;a6be
	cp b			;a6c1   ; quien esta mas a la derecha
	jr c,conde_a_la_derecha		;a6c2   ; el conde esta a la izquierda
	ld a,(0a941h)		;a6c4   ; el sentido
	or a			;a6c7   ; ya va hacia el
	jr z,conde_acelera		;a6c8
	ld a,(hl)			;a6ca
	dec a			;a6cb   ; no: frena
	jp p,conde_guarda_lado		;a6cc
	xor a			;a6cf
	ld (0a941h),a		;a6d0   ; y cambia de sentido
	jr conde_altura		;a6d3
conde_a_la_derecha:
	ld a,(0a941h)		;a6d5   ; el sentido
	cp 001h		;a6d8
	jr z,conde_acelera		;a6da   ; ya va hacia el
	ld a,(hl)			;a6dc
	dec a			;a6dd
	jp p,conde_guarda_lado		;a6de
	ld a,001h		;a6e1
	ld (0a941h),a		;a6e3   ; ahora a la derecha
	jr conde_altura		;a6e6
conde_acelera:
	ld a,(hl)			;a6e8
	cp 002h		;a6e9   ; hasta 2
	jr z,conde_altura		;a6eb   ; ya va a tope
	inc a			;a6ed
conde_guarda_lado:
	ld (hl),a			;a6ee
conde_altura:
	ld hl,0a944h		;a6ef   ; y luego, de arriba abajo
	ld a,(0960ch)		;a6f2
	ld b,a			;a6f5
	ld a,(0950ch)		;a6f6
	cp b			;a6f9   ; quien esta mas alto
	jr c,conde_sube		;a6fa   ; el conde esta mas bajo
	ld a,(0a943h)		;a6fc   ; el sentido
	or a			;a6ff
	jr z,conde_acelera_altura		;a700   ; ya va hacia el
	ld a,(hl)			;a702
	dec a			;a703
	jp p,conde_guarda_altura		;a704
	xor a			;a707
	ld (0a943h),a		;a708   ; ahora hacia abajo
	jr combate_mandos		;a70b
conde_sube:
	ld a,(0a943h)		;a70d   ; el sentido
	or a			;a710
	jr nz,conde_acelera_altura		;a711   ; ya va hacia el
	ld a,(hl)			;a713
	dec a			;a714
	jp p,conde_guarda_altura		;a715
	ld a,001h		;a718
	ld (0a943h),a		;a71a   ; ahora hacia arriba
	jr combate_mandos		;a71d
conde_acelera_altura:
	ld a,(hl)			;a71f
	cp 005h		;a720   ; hasta 5
	jr z,combate_mandos		;a722
	inc a			;a724
conde_guarda_altura:
	ld (hl),a			;a725

; ----------------------------------------------------------------------
; Los mandos del combate: las cuatro direcciones empujan y el disparo tira el rayo.
; ----------------------------------------------------------------------
combate_mandos:
	call pinta_conde		;a726   ; el conde
	call lee_mandos		;a729   ; los mandos, uno a uno
	bit 7,a		;a72c   ; ESC: a la presentacion
	jp nz,presentacion		;a72e   ; a la presentacion
	and 008h		;a731   ; derecha
	call nz,empuja_derecha		;a733   ; empuja
	call lee_mandos		;a736
	and 004h		;a739   ; izquierda
	call nz,empuja_izquierda		;a73b   ; empuja
	call lee_mandos		;a73e
	and 002h		;a741   ; abajo
	call nz,empuja_abajo		;a743   ; empuja
	call lee_mandos		;a746
	and 001h		;a749   ; arriba
	call nz,empuja_arriba		;a74b   ; empuja
	push hl			;a74e
	call lee_mandos		;a74f
	and 010h		;a752   ; disparo
	call nz,dispara_rayo		;a754   ; dispara: mientras se pulse, un rayo por vuelta
	pop hl			;a757
	ld bc,02710h		;a758   ; 10000 vueltas de espera
combate_espera:
	dec bc			;a75b
	ld a,b			;a75c
	or c			;a75d
	jr nz,combate_espera		;a75e
	jp combate_vuelta		;a760   ; otra vuelta

; ----------------------------------------------------------------------
; Empuja hacia la derecha: acelera hasta 2, o frena si iba al reves.
; ----------------------------------------------------------------------
empuja_derecha:
	xor a			;a763   ; mira a la derecha
	ld (0948dh),a		;a764   ; 0x948D: aqui, el lado
	call pinta_phantomas_combate		;a767   ; lo pinta mirando a la derecha
	ld a,(0a93dh)		;a76a
	or a			;a76d   ; ya va hacia alli?
	jr z,frena_izquierda		;a76e
	ld a,(0a93eh)		;a770
	cp 002h		;a773   ; no pasa de 2
	ret z			;a775
	inc a			;a776
empuja_guarda_1:
	ld (0a93eh),a		;a777   ; la velocidad nueva
	ret			;a77a
frena_izquierda:
	ld a,(0a93eh)		;a77b
	dec a			;a77e
	jp p,empuja_guarda_1		;a77f   ; todavia frena
	ld a,001h		;a782   ; parado: cambia de sentido
	ld (0a93dh),a		;a784   ; ahora a la derecha
	ret			;a787

; ----------------------------------------------------------------------
; Lo mismo hacia la izquierda.
; ----------------------------------------------------------------------
empuja_izquierda:
	ld a,001h		;a788
	ld (0948dh),a		;a78a   ; mira a la izquierda
	call pinta_phantomas_combate		;a78d   ; lo pinta mirando a la izquierda
	ld a,(0a93dh)		;a790
	cp 001h		;a793
	jr z,frena_derecha		;a795
	ld a,(0a93eh)		;a797
	cp 002h		;a79a   ; no pasa de 2
	ret z			;a79c
	inc a			;a79d
empuja_guarda_2:
	ld (0a93eh),a		;a79e
	ret			;a7a1
frena_derecha:
	ld a,(0a93eh)		;a7a2
	dec a			;a7a5
	jp p,empuja_guarda_2		;a7a6   ; todavia frena
	xor a			;a7a9   ; cambia de sentido
	ld (0a93dh),a		;a7aa   ; ahora a la izquierda
	ret			;a7ad

; ----------------------------------------------------------------------
; Hacia arriba: hasta 5.
; ----------------------------------------------------------------------
empuja_arriba:
	ld a,(0a93fh)		;a7ae
	cp 000h		;a7b1
	jr z,frena_arriba		;a7b3   ; iba bajando
	ld a,(0a940h)		;a7b5
	cp 005h		;a7b8   ; no pasa de 5
	ret z			;a7ba
	inc a			;a7bb
empuja_guarda_3:
	ld (0a940h),a		;a7bc
	ret			;a7bf
frena_arriba:
	ld a,(0a940h)		;a7c0
	dec a			;a7c3
	jp p,empuja_guarda_3		;a7c4
	ld a,001h		;a7c7
	ld (0a93fh),a		;a7c9   ; ahora hacia arriba
	ret			;a7cc

; ----------------------------------------------------------------------
; Hacia abajo.
; ----------------------------------------------------------------------
empuja_abajo:
	ld a,(0a93fh)		;a7cd
	cp 001h		;a7d0
	jr z,frena_abajo		;a7d2   ; iba subiendo
	ld a,(0a940h)		;a7d4
	cp 005h		;a7d7   ; no pasa de 5
	ret z			;a7d9
	inc a			;a7da
empuja_guarda_4:
	ld (0a940h),a		;a7db
	ret			;a7de
frena_abajo:
	ld a,(0a940h)		;a7df
	dec a			;a7e2
	jp p,empuja_guarda_4		;a7e3
	xor a			;a7e6
	ld (0a93fh),a		;a7e7   ; ahora hacia abajo
	ret			;a7ea

; ----------------------------------------------------------------------
; El disparo: una raya desde Phantomas hasta el borde. Acierta si el conde esta delante y a su altura.
; ----------------------------------------------------------------------
dispara_rayo:
	ld a,(0948dh)		;a7eb
	or a			;a7ee   ; hacia donde mira
	jr z,dispara_derecha		;a7ef   ; mira a la derecha
	call raya_izquierda		;a7f1   ; hacia la izquierda
	call ruido_del_rayo		;a7f4   ; suena mientras se ve
	ld a,(0a93ch)		;a7f7   ; estallando no se le puede dar
	cp 001h		;a7fa
	jr nz,borra_rayo_izquierda		;a7fc   ; no cuenta
	ld a,(0950bh)		;a7fe   ; el conde tiene que estar delante
	ld b,a			;a801
	ld a,(0960bh)		;a802   ; la X de Phantomas
	cp b			;a805
	jr c,borra_rayo_izquierda		;a806   ; el conde esta a la derecha
	ld a,(0950ch)		;a808   ; su altura
	ld b,a			;a80b
	ld a,(0960ch)		;a80c   ; la altura de Phantomas
	sub 008h		;a80f   ; la raya sale 8 pixeles por debajo de la cabeza
	cp b			;a811   ; el conde esta mas abajo
	jr nc,borra_rayo_izquierda		;a812   ; fallo
	ld c,a			;a814
	ld a,b			;a815
	sub 010h		;a816   ; los 16 pixeles del conde
	ld b,a			;a818
	ld a,c			;a819
	cp b			;a81a   ; o mas arriba
	jr c,borra_rayo_izquierda		;a81b   ; fallo
	ld a,(0a93bh)		;a81d   ; un acierto mas
	inc a			;a820
	and 00fh		;a821   ; a los 16
	ld (0a93bh),a		;a823   ; uno mas
	jp z,a_ganar		;a826   ; se acabo el conde
	ld a,002h		;a829   ; a estallar
	ld (0a93ch),a		;a82b
	call pinta_conde		;a82e   ; el primer dibujo del estallido
borra_rayo_izquierda:
	call raya_izquierda		;a831   ; la raya, otra vez: se borra
	ret			;a834

; ----------------------------------------------------------------------
; El ruido del rayo.
; ----------------------------------------------------------------------
ruido_del_rayo:
	ld a,005h		;a835   ; cinco golpes
	ld hl,00100h		;a837
	call golpes		;a83a   ; suena
	ld a,010h		;a83d   ; dieciseis golpes
	ld hl,00050h		;a83f
	call golpes		;a842   ; y otra vez, mas agudo
	ret			;a845

; ----------------------------------------------------------------------
; Lo mismo hacia la derecha.
; ----------------------------------------------------------------------
dispara_derecha:
	call raya_derecha		;a846   ; la raya
	call ruido_del_rayo		;a849   ; suena mientras se ve
	ld a,(0a93ch)		;a84c
	cp 001h		;a84f   ; estallando no
	jr nz,borra_rayo_derecha		;a851   ; no cuenta
	ld a,(0950bh)		;a853
	ld b,a			;a856
	ld a,(0960bh)		;a857
	cp b			;a85a
	jr nc,borra_rayo_derecha		;a85b   ; detras de Phantomas no
	ld a,(0950ch)		;a85d
	ld b,a			;a860
	ld a,(0960ch)		;a861
	sub 008h		;a864
	cp b			;a866
	jr nc,borra_rayo_derecha		;a867   ; mas abajo
	ld c,a			;a869
	ld a,b			;a86a
	sub 010h		;a86b
	ld b,a			;a86d
	ld a,c			;a86e
	cp b			;a86f
	jr c,borra_rayo_derecha		;a870   ; mas arriba
	ld a,(0a93bh)		;a872   ; un acierto mas
	inc a			;a875
	and 00fh		;a876
	ld (0a93bh),a		;a878   ; uno mas
	jp z,a_ganar		;a87b   ; el que hacia 16
	ld a,002h		;a87e
	ld (0a93ch),a		;a880   ; a estallar
	call pinta_conde		;a883   ; el primer dibujo del estallido
borra_rayo_derecha:
	jp raya_derecha		;a886   ; la raya, otra vez: se borra

; ----------------------------------------------------------------------
; Pinta (o borra) la raya: invierte una linea entera de casillas.
; ----------------------------------------------------------------------
raya_izquierda:
	ld hl,(0960bh)		;a889   ; X y altura de Phantomas
	ld a,h			;a88c
	sub 008h		;a88d
	ld d,a			;a88f
	ld e,l			;a890
	ld b,l			;a891
	ld a,0f8h		;a892   ; de 8 en 8 hacia la izquierda
	jp raya		;a894   ; a pintarla
raya_derecha:
	ld hl,(0960bh)		;a897   ; desde el borde derecho de Phantomas
	ld a,004h		;a89a
	add a,l			;a89c
	ld e,a			;a89d
	ld a,h			;a89e
	sub 008h		;a89f
	ld d,a			;a8a1
	ld a,03fh		;a8a2   ; hasta el final de la pantalla
	sub e			;a8a4
	ld b,a			;a8a5
	ld a,008h		;a8a6   ; de 8 en 8 hacia la derecha
raya:
	ld (0a8cah),a		;a8a8   ; cambia el paso en la suma de 0xA8C9
	push bc			;a8ab
	push de			;a8ac
	call linea_de_altura		;a8ad   ; IX = la linea en la VRAM
	pop de			;a8b0
	pop bc			;a8b1
	srl b		;a8b2   ; casillas que hay que invertir
	sla e		;a8b4   ; X por 4
	sla e		;a8b6
	ld l,(ix+000h)		;a8b8   ; donde empieza la linea
	ld h,(ix+001h)		;a8bb
	ld d,000h		;a8be
	add hl,de			;a8c0   ; la primera casilla de la raya
raya_casilla:
	call 0004ah		;a8c1   ; BIOS RDVRM - Reads the content of VRAM | RDVRM
	xor 0ffh		;a8c4   ; le da la vuelta
	call 0004dh		;a8c6   ; BIOS WRTVRM - Writes data in VRAM | WRTVRM
	ld a,008h		;a8c9   ; el paso lo escribe 0xA8A8
	add a,l			;a8cb
	ld l,a			;a8cc
	djnz raya_casilla		;a8cd   ; hasta el borde
	ret			;a8cf

; ----------------------------------------------------------------------
; Mueve A (de lado) B pasos en el sentido C, y rebota en los bordes: 3 y 0x39.
; ----------------------------------------------------------------------
rebota_de_lado:
	bit 0,c		;a8d0
	jr z,rebota_izquierda		;a8d2   ; va a la izquierda
	add a,b			;a8d4
	cp 039h		;a8d5   ; el borde derecho
	ret c			;a8d7   ; no ha llegado
	ld c,000h		;a8d8   ; ahora hacia la izquierda
	ret			;a8da
rebota_izquierda:
	sub b			;a8db
	cp 003h		;a8dc   ; el borde izquierdo
	ret nc			;a8de   ; no ha llegado
	ld c,001h		;a8df   ; ahora hacia la derecha
	ret			;a8e1

; ----------------------------------------------------------------------
; Lo mismo con la altura: entre 0x5A y 0xA0.
; ----------------------------------------------------------------------
rebota_de_alto:
	bit 0,c		;a8e2
	jr z,rebota_abajo		;a8e4   ; va hacia abajo
	add a,b			;a8e6
	cp 0a0h		;a8e7   ; arriba
	ret c			;a8e9   ; no ha llegado
	ld c,000h		;a8ea   ; ahora hacia abajo
	ret			;a8ec
rebota_abajo:
	sub b			;a8ed
	cp 05ah		;a8ee   ; abajo
	ret nc			;a8f0   ; no ha llegado
	ld c,001h		;a8f1   ; ahora hacia arriba
	ret			;a8f3

; ----------------------------------------------------------------------
; Phantomas en el combate: los dibujos del salto.
; ----------------------------------------------------------------------
pinta_phantomas_combate:
	ld iy,0960bh		;a8f4
	ld a,(0948dh)		;a8f8
	add a,008h		;a8fb
	call dibujo_phantomas		;a8fd   ; le pone el dibujo
	jp pinta_sprite		;a900   ; lo pinta

; ----------------------------------------------------------------------
; El conde: la estrella; el corazon a partir del decimo acierto; o el estallido.
; ----------------------------------------------------------------------
pinta_conde:
	ld a,(0a93ch)		;a903
	cp 001h		;a906   ; estallando?
	jr nz,conde_estalla		;a908   ; si
	ld a,(0a93bh)		;a90a
	cp 00ah		;a90d   ; menos de diez aciertos
	jr c,conde_estrella		;a90f   ; la estrella
	ld a,006h		;a911   ; rojo
	ld hl,0d5ceh		;a913   ; el corazon
	jp conde_pinta		;a916
conde_estrella:
	ld a,00ah		;a919   ; amarillo
	ld hl,0b73ah		;a91b   ; la estrella
	jp conde_pinta		;a91e
conde_estalla:
	dec a			;a921
	ld b,a			;a922
	ld hl,0ceaeh		;a923   ; los cuatro dibujos del estallido, de 0x22 en 0x22
	ld de,00022h		;a926   ; 34 bytes: 2 de tamano y 32 de dibujo
conde_estalla_suma:
	add hl,de			;a929
	djnz conde_estalla_suma		;a92a
	ld a,00fh		;a92c   ; blanco
conde_pinta:
	ld (09511h),a		;a92e   ; el color
	ld (0950dh),hl		;a931   ; el dibujo
	ld iy,0950bh		;a934
	jp pinta_sprite		;a938   ; lo pinta

; ----------------------------------------------------------------------
; DATOS aciertos: Los disparos acertados, 0 a 15
;   0xa93b..0xa93c  (1 bytes)
DATA_aciertos:
	defb 000h	; a93b

; ----------------------------------------------------------------------
; DATOS conde_estado: 1 normal; 2 a 5 los cuatro dibujos del estallido
;   0xa93c..0xa93d  (1 bytes)
DATA_conde_estado:
	defb 000h	; a93c

; ----------------------------------------------------------------------
; DATOS phantomas_de_lado: Sentido (1 = derecha) y velocidad
;   0xa93d..0xa93f  (2 bytes)
DATA_phantomas_de_lado:
	defb 000h,000h	; a93d

; ----------------------------------------------------------------------
; DATOS phantomas_de_alto: Sentido (1 = arriba) y velocidad
;   0xa93f..0xa941  (2 bytes)
DATA_phantomas_de_alto:
	defb 000h,000h	; a93f

; ----------------------------------------------------------------------
; DATOS conde_de_lado: Sentido y velocidad del conde
;   0xa941..0xa943  (2 bytes)
DATA_conde_de_lado:
	defb 000h,000h	; a941

; ----------------------------------------------------------------------
; DATOS conde_de_alto: Sentido y velocidad del conde
;   0xa943..0xa945  (2 bytes)
DATA_conde_de_alto:
	defb 000h,000h	; a943

; ======================================================================
; CODIGO 0xa945..0xa997  (82 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final: el castillo, cinco lineas de texto y un silbido que sube.
; ----------------------------------------------------------------------
final:
	call borra_juego		;a945   ; la pantalla, vacia
	call 00069h		;a948   ; BIOS CLRSPR - Initialises all sprites | CLRSPR
	ld hl,0abe7h		;a94b   ; el castillo
	ld de,0801ah		;a94e   ; altura 0x80, X = 0x1A
	ld a,007h		;a951   ; blanco
	call dibuja		;a953   ; lo pinta
	ld de,00002h		;a956   ; "POR FIN, EL CONDE DRACULA HA"
	ld hl,0a997h		;a959
	call texto		;a95c   ; lo escribe
	ld de,00101h		;a95f   ; "SIDO EXPULSADO DE LA FAZ DE LA"
	ld hl,0a9b4h		;a962
	call texto		;a965   ; lo escribe
	ld de,00201h		;a968   ; "TIERRA."
	ld hl,0a9d3h		;a96b
	call texto		;a96e   ; lo escribe
	ld de,00302h		;a971   ; "UN NUEVO LOGRO EN ESTE LARGO"
	ld hl,0a9dbh		;a974
	call texto		;a977   ; lo escribe
	ld de,00401h		;a97a   ; "DIA DE NUESTRO HEROE."
	ld hl,0a9f8h		;a97d
	call texto		;a980   ; lo escribe
	ld bc,001f4h		;a983   ; de 500 a 1
final_silbido:
	ld l,c			;a986   ; la espera, cada vez mas corta
	ld h,b			;a987
	ld a,014h		;a988   ; veinte golpes de altavoz
	push bc			;a98a
	call golpes		;a98b   ; suena
	pop bc			;a98e
	dec bc			;a98f
	ld a,b			;a990
	or c			;a991
	jr nz,final_silbido		;a992   ; las 500 veces
	jp presentacion		;a994   ; y a la presentacion

; ----------------------------------------------------------------------
; DATOS textos_final: Los cinco textos del final
;   0xa997..0xaa0e  (119 bytes)
DATA_textos_final:
	defb 050h,04fh,052h,020h,046h,049h,04eh,02ch,020h,045h,04ch,020h,043h,04fh,04eh,044h	; a997  POR FIN, EL COND
	defb 045h,020h,044h,052h,041h,043h,055h,04ch,041h,020h,048h,041h,000h,053h,049h,044h	; a9a7  E DRACULA HA.SID
	defb 04fh,020h,045h,058h,050h,055h,04ch,053h,041h,044h,04fh,020h,044h,045h,020h,04ch	; a9b7  O EXPULSADO DE L
	defb 041h,020h,046h,041h,05ah,020h,044h,045h,020h,04ch,041h,000h,054h,049h,045h,052h	; a9c7  A FAZ DE LA.TIER
	defb 052h,041h,02eh,000h,055h,04eh,020h,04eh,055h,045h,056h,04fh,020h,04ch,04fh,047h	; a9d7  RA..UN NUEVO LOG
	defb 052h,04fh,020h,045h,04eh,020h,045h,053h,054h,045h,020h,04ch,041h,052h,047h,04fh	; a9e7  RO EN ESTE LARGO
	defb 000h,044h,049h,041h,020h,044h,045h,020h,04eh,055h,045h,053h,054h,052h,04fh,020h	; a9f7  .DIA DE NUESTRO 
	defb 048h,045h,052h,04fh,045h,02eh,000h	; aa07

; ----------------------------------------------------------------------
; DATOS resto_final: "ROE" y un 0: el final de "HEROE" repetido. No lo usa
;   ninguna instruccion
;   0xaa0e..0xaa12  (4 bytes)
DATA_resto_final:
	defb 052h,04fh,045h,000h	; aa0e

; ======================================================================
; CODIGO 0xaa12..0xaa5a  (72 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Prepara el canal A para usarlo de altavoz: todo a cero y el volumen a 15.
; ----------------------------------------------------------------------
altavoz:
	call calla_psg		;aa12   ; los demas registros
	ld a,00fh		;aa15   ; volumen 15
	ld c,008h		;aa17   ; el registro 8: el del canal A
	call escribe_psg		;aa19
	ret			;aa1c

; ----------------------------------------------------------------------
; El altavoz al estilo del Spectrum: A golpes, y HL es la espera entre uno y otro. El tono sale de abrir y cerrar el canal A en el
; mezclador (bit 0 del registro 7), no del generador del PSG.
; ----------------------------------------------------------------------
golpes:
	ld b,a			;aa1d
	ld a,0bfh		;aa1e   ; todo cerrado
golpe:
	push bc			;aa20
	push hl			;aa21
	xor 001h		;aa22   ; abre o cierra el canal A
	ld c,007h		;aa24   ; el registro 7
	call escribe_psg		;aa26   ; abre o cierra
	ld c,a			;aa29
golpe_espera:
	dec hl			;aa2a
	ld a,l			;aa2b
	or h			;aa2c
	jr nz,golpe_espera		;aa2d   ; la espera
	ld a,c			;aa2f
	pop hl			;aa30
	pop bc			;aa31
	djnz golpe		;aa32   ; todos los golpes
	ld a,0bfh		;aa34   ; al acabar, cerrado
	ld c,007h		;aa36   ; el registro 7
	call escribe_psg		;aa38
	ret			;aa3b
escribe_psg:
	push af			;aa3c
	push de			;aa3d
	ld e,a			;aa3e
	ld a,c			;aa3f
	call 00093h		;aa40   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	pop de			;aa43
	pop af			;aa44
	ret			;aa45

; ----------------------------------------------------------------------
; Los catorce registros del PSG a cero, y el mezclador cerrado.
; ----------------------------------------------------------------------
calla_psg:
	ld b,00eh		;aa46
calla_registro:
	push bc			;aa48
	ld c,b			;aa49
	dec c			;aa4a
	xor a			;aa4b
	call escribe_psg		;aa4c   ; a cero
	pop bc			;aa4f
	djnz calla_registro		;aa50   ; los catorce
	ld c,007h		;aa52
	ld a,0bfh		;aa54   ; todos los canales cerrados
	call escribe_psg		;aa56
	ret			;aa59

; ----------------------------------------------------------------------
; DATOS sonido_ficha_1: Lo que suena por la primera ficha: pasos que quedan,
;   registro del tono, registro del volumen, volumen y sus dos topes, lo que
;   cambia por paso, tono, sus dos topes, lo que cambia y los bits del
;   mezclador
;   0xaa5a..0xaa66  (12 bytes)
DATA_sonido_ficha_1:
	defb 000h,000h,008h,00ah,00ch,008h,001h,0c8h,0dch,0b4h,002h,001h	; aa5a  ............

; ----------------------------------------------------------------------
; DATOS sonido_ficha_2: La segunda ficha, vacia
;   0xaa66..0xaa72  (12 bytes)
DATA_sonido_ficha_2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa66  ............

; ----------------------------------------------------------------------
; DATOS sonido_ficha_3: Y la tercera
;   0xaa72..0xaa7e  (12 bytes)
DATA_sonido_ficha_3:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa72  ............

; ----------------------------------------------------------------------
; DATOS mezclador: El registro 7 que se prepara en cada interrupcion
;   0xaa7e..0xaa7f  (1 bytes)
DATA_mezclador:
	defb 03fh	; aa7e

; ----------------------------------------------------------------------
; DATOS sonidos: Los once sonidos: once fichas de doce bytes. El tono de los
;   7, 8 y 9 lo cambia el juego segun la altura
;   0xaa7f..0xab03  (132 bytes)
DATA_sonidos:
	defb 014h,002h,009h,00fh,000h,000h,0ffh,08ch,000h,000h,001h,002h	; aa7f  ............
	defb 001h,001h,008h,00fh,00fh,009h,000h,009h,000h,000h,000h,001h	; aa8b  ............
	defb 005h,002h,009h,00fh,00fh,009h,004h,038h,046h,00fh,002h,002h	; aa97  .......8F...
	defb 00ch,006h,009h,00fh,00fh,009h,001h,01ah,01ch,004h,0feh,010h	; aaa3  ............
	defb 00ah,005h,00ah,00ah,00ch,008h,0feh,009h,00ch,006h,003h,004h	; aaaf  ............
	defb 00fh,000h,008h,00fh,000h,000h,0ffh,05ah,000h,000h,006h,001h	; aabb  .......Z....
	defb 00fh,000h,008h,00fh,000h,000h,0ffh,05ah,000h,000h,002h,001h	; aac7  .......Z....
	defb 008h,000h,008h,008h,000h,000h,000h,078h,000h,000h,0feh,001h	; aad3  .......x....
	defb 008h,000h,008h,008h,000h,000h,000h,078h,000h,000h,002h,001h	; aadf  .......x....
	defb 008h,004h,00ah,008h,000h,000h,000h,078h,000h,000h,002h,004h	; aaeb  .......x....
	defb 008h,006h,009h,00fh,00fh,009h,001h,01ah,01ch,004h,0feh,010h	; aaf7  ............

; ======================================================================
; CODIGO 0xab03..0xaba8  (165 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Un paso de los sonidos. La llama la interrupcion.
; ----------------------------------------------------------------------
suena:
	push ix		;ab03
	ld ix,0aa5ah		;ab05   ; las tres fichas
	ld a,0bfh		;ab09   ; todo cerrado, y cada ficha abre lo suyo
	ld (0aa7eh),a		;ab0b   ; empieza a preparar el registro 7
	ld b,003h		;ab0e
suena_ficha:
	push bc			;ab10
	ld a,(ix+000h)		;ab11   ; callada
	or a			;ab14
	call nz,suena_una		;ab15   ; le toca sonar
	ld bc,0000ch		;ab18   ; doce bytes por ficha
	add ix,bc		;ab1b
	pop bc			;ab1d
	djnz suena_ficha		;ab1e   ; las tres
	ld a,(0aa7eh)		;ab20   ; el mezclador, de una vez
	ld e,a			;ab23
	ld a,007h		;ab24
	call 00093h		;ab26   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	pop ix		;ab29
	ret			;ab2b

; ----------------------------------------------------------------------
; Un paso de una ficha: el volumen y el tono van y vienen entre sus topes.
; ----------------------------------------------------------------------
suena_una:
	dec (ix+000h)		;ab2c   ; un paso menos
	ld a,(ix+003h)		;ab2f
	cp (ix+004h)		;ab32   ; en un tope del volumen se da la vuelta
	call z,vuelta_volumen		;ab35   ; da la vuelta
	cp (ix+005h)		;ab38   ; o en el otro
	call z,vuelta_volumen		;ab3b   ; da la vuelta
	add a,(ix+006h)		;ab3e   ; el volumen nuevo
	ld (ix+003h),a		;ab41
	ld e,a			;ab44   ; a su registro
	ld a,(ix+002h)		;ab45
	call 00093h		;ab48   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,(ix+007h)		;ab4b   ; el tono, igual
	cp (ix+008h)		;ab4e
	call z,vuelta_tono		;ab51   ; da la vuelta
	cp (ix+009h)		;ab54
	call z,vuelta_tono		;ab57   ; da la vuelta
	add a,(ix+00ah)		;ab5a   ; mas lo que cambia por paso
	ld (ix+007h),a		;ab5d   ; el tono nuevo
	ld e,a			;ab60
	ld a,(ix+001h)		;ab61   ; el byte bajo
	call 00093h		;ab64   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,(ix+001h)		;ab67
	xor 001h		;ab6a   ; el registro de al lado
	ld e,000h		;ab6c   ; el byte alto del tono, siempre a cero
	call 00093h		;ab6e   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ld a,(0aa7eh)		;ab71   ; abre su canal
	xor (ix+00bh)		;ab74   ; el bit de su canal
	ld (0aa7eh),a		;ab77   ; para el final
	ret			;ab7a

; ----------------------------------------------------------------------
; Da la vuelta al cambio del volumen.
; ----------------------------------------------------------------------
vuelta_volumen:
	push af			;ab7b
	ld a,(ix+006h)		;ab7c
	neg		;ab7f
	ld (ix+006h),a		;ab81   ; cambia de signo
	pop af			;ab84
	ret			;ab85

; ----------------------------------------------------------------------
; Da la vuelta al cambio del tono.
; ----------------------------------------------------------------------
vuelta_tono:
	push af			;ab86
	ld a,(ix+00ah)		;ab87
	neg		;ab8a
	ld (ix+00ah),a		;ab8c   ; cambia de signo
	pop af			;ab8f
	ret			;ab90

; ----------------------------------------------------------------------
; Empieza el sonido A (0 a 10): copia su ficha encima de la que le toca.
; ----------------------------------------------------------------------
sonido:
	add a,a			;ab91   ; cuatro bytes por sonido
	add a,a			;ab92
	ld e,a			;ab93
	ld d,000h		;ab94
	ld hl,0aba8h		;ab96   ; la tabla
	add hl,de			;ab99   ; a que ficha
	ld e,(hl)			;ab9a
	inc hl			;ab9b
	ld d,(hl)			;ab9c
	inc hl			;ab9d
	ld a,(hl)			;ab9e   ; y de donde
	inc hl			;ab9f
	ld h,(hl)			;aba0
	ld l,a			;aba1
	ld bc,0000ch		;aba2   ; doce bytes
	ldir		;aba5   ; y desde la interrupcion que viene, suena
	ret			;aba7

; ----------------------------------------------------------------------
; DATOS tabla_sonidos: Por cada sonido, la ficha donde se copia y donde esta.
;   0 disparo para jugar, 1 paso, 2 cerrojo, 3 dardo, 4 rayo, 5 muro que se
;   abre, 6 objeto, 7 subir, 8 caer, 9 lo que cae del techo, 10 la ventana
;   0xaba8..0xabd4  (44 bytes)
DATA_tabla_sonidos:
	defw 0aa66h,0aa7fh	; aba8  -> DATA_sonido_ficha_2 DATA_sonidos
	defw 0aa5ah,0aa8bh	; abac  -> DATA_sonido_ficha_1 0xaa8b
	defw 0aa66h,0aa97h	; abb0  -> DATA_sonido_ficha_2 0xaa97
	defw 0aa72h,0aaa3h	; abb4  -> DATA_sonido_ficha_3 0xaaa3
	defw 0aa66h,0aaafh	; abb8  -> DATA_sonido_ficha_2 0xaaaf
	defw 0aa66h,0aabbh	; abbc  -> DATA_sonido_ficha_2 0xaabb
	defw 0aa5ah,0aac7h	; abc0  -> DATA_sonido_ficha_1 0xaac7
	defw 0aa5ah,0aad3h	; abc4  -> DATA_sonido_ficha_1 0xaad3
	defw 0aa5ah,0aadfh	; abc8  -> DATA_sonido_ficha_1 0xaadf
	defw 0aa66h,0aaebh	; abcc  -> DATA_sonido_ficha_2 0xaaeb
	defw 0aa66h,0aaf7h	; abd0  -> DATA_sonido_ficha_2 0xaaf7

; ======================================================================
; CODIGO 0xabd4..0xabe7  (19 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Calla el PSG.
; ----------------------------------------------------------------------
calla:
	ld b,00eh		;abd4
calla_uno:
	ld a,b			;abd6   ; los registros 13 a 0
	dec a			;abd7
	ld e,000h		;abd8
	call 00093h		;abda   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	djnz calla_uno		;abdd   ; los catorce
	ld a,007h		;abdf   ; y el mezclador cerrado
	ld e,0bfh		;abe1
	call 00093h		;abe3   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	ret			;abe6

; ----------------------------------------------------------------------
; DATOS castillo: El castillo de la pantalla final: 6 x 10 casillas
;   0xabe7..0xadc9  (482 bytes)
DATA_castillo:
	defb 006h,00ah	; abe7
	defb 000h,000h,000h,000h,000h,000h,001h,003h,000h,000h,000h,007h	; abe9  ............
	defb 03fh,0ffh,0ffh,0ffh,000h,000h,000h,080h,0f0h,0fdh,0fdh,0fdh	; abf5  ?...........
	defb 080h,080h,080h,080h,080h,040h,080h,0c0h,000h,000h,000h,000h	; ac01  .....@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac0d  ............
	defb 003h,007h,007h,007h,00fh,00ah,000h,004h,0ffh,0ffh,0ffh,0ffh	; ac19  ............
	defb 0ffh,01fh,000h,055h,0fdh,0fdh,0fbh,0fbh,0fbh,0c3h,07bh,0f7h	; ac25  ...U......{.
	defb 080h,0c0h,0e0h,0c0h,0a0h,0c0h,0e0h,0d0h,000h,000h,000h,000h	; ac31  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac3d  ............
	defb 002h,007h,003h,000h,001h,000h,000h,000h,0efh,0ffh,0bfh,05fh	; ac49  ..........._
	defb 045h,05fh,05fh,047h,0f7h,0f7h,0f7h,0f5h,0f2h,0efh,0efh,08fh	; ac55  E__G........
	defb 0e0h,0d0h,0a0h,050h,000h,0f8h,0f8h,0f8h,000h,000h,000h,000h	; ac61  ...P........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac6d  ............
	defb 000h,000h,000h,000h,000h,000h,001h,001h,040h,0e0h,0c0h,0e0h	; ac79  ........@...
	defb 0c0h,0e0h,0d0h,0e0h,007h,007h,007h,007h,007h,007h,007h,017h	; ac85  ............
	defb 0f0h,0b0h,014h,014h,016h,016h,013h,013h,002h,002h,002h,002h	; ac91  ............
	defb 002h,006h,007h,006h,000h,000h,000h,000h,000h,000h,000h,000h	; ac9d  ............
	defb 001h,001h,001h,000h,003h,002h,002h,003h,0d0h,0e0h,050h,0a0h	; aca9  ..........P.
	defb 0f9h,0f9h,0fbh,0f6h,037h,067h,057h,0d7h,0b5h,075h,075h,0f7h	; acb5  ....7gW..uu.
	defb 0f5h,0e5h,0f6h,0e6h,0d5h,0e6h,0f7h,0efh,087h,086h,08fh,08eh	; acc1  ............
	defb 00fh,08eh,08fh,00ah,000h,000h,080h,080h,000h,080h,000h,080h	; accd  ............
	defb 003h,001h,001h,001h,001h,005h,005h,005h,0d5h,0b3h,0d7h,0f6h	; acd9  ............
	defb 0d6h,0f2h,077h,073h,0f7h,0f7h,077h,036h,037h,03eh,0ffh,0feh	; ace5  ..ws..w67>..
	defb 0f7h,0ffh,0feh,0ffh,0ffh,0efh,06fh,0ffh,085h,05fh,0dbh,05bh	; acf1  ......o.._.[
	defb 0dbh,0dbh,0efh,0efh,000h,0c0h,0c0h,0c0h,080h,000h,080h,020h	; acfd  ........... 
	defb 00dh,00dh,00dh,00ch,00dh,00ch,00dh,01eh,077h,0e7h,0f7h,0fbh	; ad09  ........w...
	defb 0f7h,0fdh,07dh,0fdh,0fdh,0feh,0f9h,0f3h,0eah,0cbh,0abh,0d3h	; ad15  ..}.........
	defb 07fh,03fh,04fh,067h,04bh,06bh,04bh,06dh,0cfh,0efh,0ceh,0afh	; ad21  .?OgKkKm....
	defb 0cfh,0efh,0f6h,0efh,0a0h,020h,0a0h,020h,0a0h,060h,070h,070h	; ad2d  ..... . .`pp
	defb 01ch,00eh,01eh,01eh,01eh,00ah,017h,00ah,0ffh,0ffh,07fh,0bfh	; ad39  ............
	defb 07fh,0ffh,0fah,0d5h,09bh,05bh,09bh,0d2h,09bh,05bh,09bh,040h	; ad45  .....[...[.@
	defb 06dh,069h,04dh,029h,045h,069h,06ch,001h,0feh,0f3h,0edh,0deh	; ad51  miM)Eil.....
	defb 0dch,0dbh,007h,0ffh,070h,070h,068h,070h,0f8h,0f0h,0b8h,050h	; ad5d  ....pphp...P
	defb 001h,003h,001h,002h,001h,000h,001h,001h,008h,0ffh,0ffh,00fh	; ad69  ............
	defb 050h,0eah,0d5h,0efh,0bfh,0ffh,0ffh,0ffh,00fh,0a0h,075h,0fbh	; ad75  P.........u.
	defb 0feh,0ffh,0ffh,0ffh,0ffh,007h,050h,0bah,000h,0ffh,0ffh,0feh	; ad81  ......P.....
	defb 0fdh,0feh,07fh,0bfh,000h,0e0h,080h,060h,0c0h,0e0h,040h,060h	; ad8d  .......`..@`
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0dfh,0efh,0ffh,06ch	; ad99  ...........l
	defb 053h,04fh,03fh,0ffh,07fh,0f0h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh	; ada5  SO?.........
	defb 0fch,001h,0ffh,0ffh,0ffh,0c0h,0bfh,0ddh,03eh,0fdh,0fbh,0f4h	; adb1  ........>...
	defb 08ah,076h,0e9h,0d5h,060h,040h,040h,080h,0c0h,080h,0c0h,080h	; adbd  .v..`@@.....

; ----------------------------------------------------------------------
; DATOS relleno_ADC9: 1591 bytes sin forma de dibujo ni de codigo entre el
;   castillo y el primer ladrillo. No los usa ninguna instruccion
;   0xadc9..0xb400  (1591 bytes)
DATA_relleno_ADC9:
	defb 002h,0bfh,002h,0ffh,046h,0fdh,040h,081h,000h,08eh,002h,0fdh,0d6h,0ffh,056h,07dh	; adc9  ....F.@.......V}
	defb 000h,0f9h,000h,0fdh,028h,0fdh,000h,000h,000h,001h,000h,0fdh,01ah,0ffh,000h,088h	; add9  ....(...........
	defb 002h,0b0h,000h,0fdh,05bh,0fdh,050h,0f8h,000h,088h,000h,0fdh,092h,0fdh,000h,088h	; ade9  ....[.P.........
	defb 000h,08ch,000h,0ffh,012h,0ffh,002h,000h,0fdh,050h,0ffh,000h,0dfh,000h,01ah,00fh	; adf9  .........P......
	defb 0ffh,0b6h,0ffh,002h,0efh,000h,0c5h,000h,0fdh,006h,0ffh,040h,0efh,082h,0eeh,074h	; ae09  ...........@...t
	defb 0fdh,0f0h,07dh,000h,0adh,000h,00dh,000h,0fdh,000h,0fdh,000h,01fh,002h,005h,000h	; ae19  ..}.............
	defb 0ffh,030h,0fdh,000h,0dfh,002h,0fch,078h,0fdh,000h,0fdh,000h,07fh,002h,005h,000h	; ae29  .0.....x........
	defb 07dh,000h,07dh,000h,07fh,000h,001h,000h,009h,080h,0b7h,06fh,0fdh,018h,0fdh,002h	; ae39  }.}........o....
	defb 00fh,002h,0ffh,0bfh,0ffh,0d4h,0fdh,000h,089h,002h,0bbh,07dh,0ffh,0eeh,0ffh,000h	; ae49  ...........}....
	defb 0bdh,000h,0edh,0f0h,0fdh,050h,07dh,000h,005h,000h,08dh,000h,0ffh,022h,0fdh,000h	; ae59  .....P}......"..
	defb 089h,000h,08dh,008h,0ffh,022h,0fdh,000h,0bfh,000h,08dh,006h,0ffh,030h,0ffh,002h	; ae69  .....".......0..
	defb 08dh,000h,08dh,080h,0fdh,074h,0ffh,004h,000h,08fh,002h,0ffh,034h,0ffh,000h,00dh	; ae79  .....t......4...
	defb 000h,0edh,000h,0ffh,076h,0ffh,072h,0bfh,000h,0fdh,002h,0fdh,076h,07fh,003h,08dh	; ae89  ....v.r.....v...
	defb 000h,01bh,000h,0ffh,05ah,0fdh,058h,0fdh,000h,08ch,000h,0fdh,0f3h,05dh,000h,005h	; ae99  ....Z.X......]..
	defb 000h,009h,000h,0fdh,033h,07dh,000h,001h,002h,00ch,000h,0ffh,0bah,0fdh,026h,09eh	; aea9  ....3}........&.
	defb 000h,009h,000h,0ffh,0f8h,0ffh,000h,07dh,0f0h,0ffh,006h,08fh,000h,00fh,000h,05dh	; aeb9  .......}.......]
	defb 000h,0fdh,0dch,0bfh,002h,07fh,002h,0ffh,01ch,0fdh,0fah,0fdh,002h,0afh,002h,0fdh	; aec9  ................
	defb 000h,0ffh,06ch,0ffh,002h,018h,080h,0fdh,0e0h,0fdh,000h,0a2h,000h,089h,000h,0fdh	; aed9  ..l.............
	defb 000h,0fdh,000h,023h,000h,089h,000h,0fdh,036h,0fdh,00ch,0afh,002h,0bdh,002h,0ffh	; aee9  ...#....6.......
	defb 000h,0fdh,000h,081h,000h,0feh,002h,000h,0f9h,002h,00eh,00fh,0fdh,00ah,07dh,000h	; aef9  ..............}.
	defb 00dh,000h,0fdh,036h,0ffh,062h,0ffh,002h,09dh,000h,0ffh,0fdh,0ffh,02ah,0ffh,000h	; af09  ...6.b.......*..
	defb 081h,002h,0edh,073h,0ffh,0b0h,0fdh,000h,0e4h,000h,084h,010h,0ffh,004h,0fdh,000h	; af19  ...s............
	defb 081h,000h,008h,010h,0ffh,044h,0fdh,000h,03eh,008h,00ch,026h,0ffh,070h,0ffh,002h	; af29  .....D..>..&.p..
	defb 081h,000h,081h,080h,0fdh,0f8h,0fdh,000h,0fdh,00eh,0ffh,00ah,035h,002h,001h,000h	; af39  ............5...
	defb 0bdh,060h,0fdh,082h,0efh,002h,06bh,03eh,0fdh,07dh,0ffh,000h,077h,002h,00bh,000h	; af49  .`....k>.}..w...
	defb 0fdh,012h,0fdh,002h,0bbh,000h,0b9h,0f0h,0fdh,000h,0fdh,002h,09fh,002h,0ffh,077h	; af59  ...............w
	defb 0ffh,000h,0fdh,000h,0edh,002h,0ffh,0b0h,0fdh,0feh,0ffh,002h,0efh,000h,08fh,002h	; af69  ................
	defb 0ffh,010h,0ffh,000h,0ffh,000h,0edh,0fdh,052h,07dh,006h,09fh,002h,0ffh,002h,0ffh	; af79  ........R}......
	defb 07eh,0fdh,050h,0edh,002h,0fch,000h,0fdh,010h,0ffh,052h,0efh,000h,00fh,002h,0ffh	; af89  ~.P.......R.....
	defb 000h,0ffh,03eh,0ffh,000h,005h,000h,0fdh,05ah,0ffh,01eh,0bfh,002h,07ch,002h,0ffh	; af99  ..>.....Z....|..
	defb 07eh,0fdh,0ech,0feh,002h,0b9h,000h,0fdh,07ah,0ffh,06bh,034h,002h,00fh,002h,0b5h	; afa9  ~.......z.k4....
	defb 000h,0bfh,0f3h,0d5h,002h,0dfh,002h,081h,000h,088h,002h,07fh,03eh,07fh,07fh,0ffh	; afb9  ............>...
	defb 002h,008h,000h,0fdh,05ah,0ffh,098h,058h,080h,0ffh,002h,0ffh,030h,0ffh,006h,00fh	; afc9  ....Z..X....0...
	defb 000h,0deh,002h,0ffh,0d1h,0fdh,050h,0f5h,002h,009h,002h,0ffh,052h,0ffh,010h,08fh	; afd9  ......P.....R...
	defb 000h,088h,000h,0fdh,0f4h,0ffh,05ah,0ffh,002h,0fah,000h,0ffh,002h,0fdh,002h,0afh	; afe9  ......Z.........
	defb 000h,0ffh,002h,0ffh,004h,0ffh,012h,0e0h,0fdh,00fh,0ffh,000h,07fh,000h,00fh,005h	; aff9  ................
	defb 0ffh,060h,0fdh,000h,0ffh,002h,0ffh,076h,0ffh,07dh,0ffh,002h,05dh,002h,0ffh,000h	; b009  .`.....v.}..]...
	defb 0fdh,0ffh,0ffh,000h,0f4h,080h,0edh,000h,0fdh,000h,0ffh,002h,0ffh,002h,01dh,00eh	; b019  ................
	defb 0fdh,000h,0fdh,080h,0fdh,08ah,0ffh,0f7h,0ffh,07eh,0fdh,042h,0afh,080h,00fh,0aeh	; b029  .........~.B....
	defb 0ffh,0ffh,0ffh,080h,02dh,000h,0f5h,0c0h,00dh,000h,001h,007h,0bfh,07eh,07fh,000h	; b039  ....-........~..
	defb 00fh,000h,088h,0e0h,0fdh,0f4h,0ffh,002h,0ffh,080h,07fh,07dh,0ffh,02bh,0fdh,082h	; b049  ...........}.+..
	defb 0ffh,002h,0ffh,0f6h,0ffh,024h,0fdh,080h,0e1h,000h,083h,003h,0ffh,015h,0ffh,002h	; b059  .....$..........
	defb 0afh,000h,0cdh,040h,0fdh,078h,0fdh,000h,081h,002h,09fh,014h,0fdh,000h,0ffh,002h	; b069  ...@.x..........
	defb 08fh,000h,08dh,080h,0fdh,080h,0ffh,0a8h,000h,009h,002h,0ffh,006h,0ffh,016h,01eh	; b079  ................
	defb 002h,089h,000h,0fdh,070h,0fdh,078h,0b9h,000h,09bh,002h,0ffh,062h,0fdh,070h,06bh	; b089  ....p.x.....b.pk
	defb 002h,081h,000h,0fdh,040h,0fdh,070h,0fch,000h,009h,002h,0ffh,006h,0ffh,017h,08bh	; b099  ....@.p.........
	defb 000h,089h,000h,0fdh,0f0h,0fdh,078h,0b9h,000h,01dh,002h,0ffh,003h,0fdh,007h,09fh	; b0a9  ......x.........
	defb 002h,088h,000h,0ffh,080h,0bfh,0c0h,0fdh,060h,0bdh,002h,003h,002h,00fh,002h,0ffh	; b0b9  ........`.......
	defb 016h,0fdh,0c0h,0c1h,000h,0f9h,008h,0fdh,080h,0bfh,00ah,00fh,002h,0fch,002h,0ffh	; b0c9  ................
	defb 032h,0fdh,000h,009h,000h,0c8h,002h,0ffh,000h,0fdh,002h,08bh,002h,09fh,002h,0fdh	; b0d9  2...............
	defb 001h,0fdh,040h,0c8h,000h,0f9h,000h,0fdh,0e8h,0fdh,000h,089h,000h,08bh,002h,0ffh	; b0e9  ..@.............
	defb 004h,0fdh,070h,0f8h,002h,0bfh,002h,002h,0fdh,000h,083h,002h,0ffh,017h,0ffh,000h	; b0f9  ..p.............
	defb 001h,000h,0c9h,040h,0fdh,050h,0fdh,000h,0bdh,000h,088h,001h,07dh,000h,07fh,002h	; b109  ...@.P......}...
	defb 007h,080h,079h,060h,0fdh,020h,0fdh,000h,0d8h,000h,003h,002h,0ffh,01bh,0ffh,000h	; b119  ..y`. ..........
	defb 009h,000h,0c8h,0c0h,0fdh,0f0h,0fdh,040h,0edh,000h,005h,001h,0ffh,003h,07fh,002h	; b129  .......@........
	defb 097h,080h,079h,0f0h,0ffh,035h,0ffh,056h,07dh,001h,07fh,002h,00fh,002h,01fh,00ch	; b139  ..y..5.V}.......
	defb 0fdh,000h,0fdh,080h,0e9h,000h,0edh,074h,0fdh,000h,0fdh,000h,001h,000h,003h,004h	; b149  .......t........
	defb 0ffh,0f0h,0fdh,000h,0b1h,000h,0f5h,0f0h,0fdh,000h,0fdh,000h,08dh,000h,005h,006h	; b159  ................
	defb 0ffh,000h,0fdh,000h,008h,000h,008h,040h,0fdh,073h,0ffh,000h,0bfh,002h,08fh,004h	; b169  .......@.s......
	defb 0fdh,050h,0fdh,000h,0ffh,000h,0c4h,039h,000h,07dh,000h,00fh,000h,096h,000h,0ffh	; b179  .P.....9.}......
	defb 01eh,0fdh,000h,0c8h,000h,080h,000h,0fdh,040h,0fdh,052h,0bah,002h,0bfh,002h,0b7h	; b189  ........@.R.....
	defb 014h,07dh,050h,0fdh,002h,0fbh,000h,0fdh,000h,0fdh,000h,089h,000h,009h,000h,0bfh	; b199  .}P.............
	defb 012h,0fdh,000h,009h,000h,000h,000h,0fdh,070h,0ffh,03fh,0fdh,002h,0dfh,002h,0fdh	; b1a9  ........p.?.....
	defb 010h,0fdh,0f8h,07eh,002h,0fah,000h,000h,000h,001h,000h,0fdh,000h,03dh,003h,01fh	; b1b9  ...~.........=..
	defb 002h,001h,000h,0fdh,000h,0bdh,000h,0f0h,080h,0bfh,000h,0ffh,05eh,07fh,012h,083h	; b1c9  ............^...
	defb 002h,0fdh,002h,0ffh,030h,0fdh,000h,000h,000h,081h,000h,0fdh,000h,0fdh,002h,00fh	; b1d9  ....0...........
	defb 002h,081h,000h,0bdh,000h,0fdh,060h,0f9h,002h,03fh,002h,0ffh,00ch,0fdh,000h,089h	; b1e9  ......`..?......
	defb 000h,0fdh,002h,0ffh,072h,0ffh,012h,040h,0fdh,000h,0fdh,000h,00dh,000h,00dh,002h	; b1f9  ....r..@........
	defb 07fh,000h,0fdh,000h,089h,000h,089h,060h,0fdh,01bh,0ffh,002h,0dfh,002h,003h,000h	; b209  .......`........
	defb 0fdh,0feh,0fdh,002h,0fdh,082h,0e1h,030h,0fdh,000h,07dh,000h,001h,000h,008h,000h	; b219  .......0..}.....
	defb 0ffh,000h,0fdh,000h,0b1h,000h,0bdh,068h,0fdh,006h,07fh,002h,07fh,002h,00fh,003h	; b229  .......h........
	defb 0fdh,0b0h,0ffh,000h,0feh,000h,0feh,000h,039h,000h,084h,000h,0fdh,000h,0fdh,002h	; b239  ........9.......
	defb 00fh,000h,085h,000h,0fdh,000h,0fdh,000h,0f9h,00ah,03fh,07eh,0ffh,00eh,0ffh,000h	; b249  ..........?~....
	defb 08dh,002h,0fdh,03eh,0fdh,07ah,0fdh,000h,009h,002h,08fh,00fh,0ffh,00eh,0ffh,002h	; b259  ...>.z..........
	defb 0ddh,000h,0edh,0b0h,0fdh,030h,0fdh,000h,03fh,002h,0bfh,06fh,0fdh,05ah,0ffh,002h	; b269  .....0..?..o.Z..
	defb 089h,002h,0ddh,06dh,0fdh,034h,0ffh,08ah,000h,089h,002h,0ffh,006h,0dfh,002h,0b9h	; b279  ...m.4..........
	defb 000h,0edh,000h,0fdh,020h,0ddh,0f0h,0e1h,000h,0dbh,002h,0ffh,012h,07dh,021h,028h	; b289  .... ........}!(
	defb 000h,0fbh,080h,0ffh,0a2h,0ffh,042h,08dh,000h,083h,002h,0ffh,00ah,0ffh,006h,083h	; b299  ......B.........
	defb 000h,0c9h,000h,0fdh,050h,0fdh,060h,0c5h,000h,0afh,002h,0ffh,024h,0ffh,052h,0a3h	; b2a9  ....P.`.....$.R.
	defb 000h,0c7h,080h,0ffh,044h,0ffh,09ah,0bfh,000h,0fdh,002h,087h,002h,00fh,002h,0fdh	; b2b9  ....D...........
	defb 00ch,0fdh,070h,0d9h,000h,0d8h,000h,0fdh,09ch,0ffh,063h,04fh,002h,0adh,000h,07dh	; b2c9  ..p.......cO...}
	defb 000h,0ffh,0f0h,0fch,002h,0cdh,000h,07dh,008h,0fdh,01ch,0bfh,002h,0ffh,002h,0ffh	; b2d9  .......}........
	defb 00fh,0bdh,000h,08ch,000h,0dbh,002h,0ffh,0dah,0fdh,030h,0f9h,002h,0ffh,002h,0fdh	; b2e9  ..........0.....
	defb 0f0h,0ffh,000h,08dh,000h,08ah,002h,000h,0a9h,000h,005h,000h,0fdh,000h,0fdh,000h	; b2f9  ................
	defb 001h,000h,0a1h,000h,0fdh,000h,0fdh,000h,089h,000h,0bfh,077h,07fh,0f6h,0ffh,002h	; b309  ...........w....
	defb 004h,000h,000h,0b4h,0ffh,07eh,0fdh,000h,08dh,000h,0fdh,0feh,0ffh,0ffh,0ffh,000h	; b319  .....~..........
	defb 021h,000h,001h,000h,0fdh,000h,0fdh,000h,000h,000h,008h,000h,0fdh,000h,07dh,000h	; b329  !.............}.
	defb 009h,000h,001h,000h,07dh,000h,0fdh,000h,07dh,000h,07fh,002h,07fh,002h,07ch,0c4h	; b339  ....}...}.....|.
	defb 0fdh,000h,0fdh,002h,0ffh,000h,019h,000h,0fdh,000h,0fdh,000h,0ffh,002h,07fh,026h	; b349  ...............&
	defb 0fdh,000h,0fdh,000h,08dh,000h,001h,000h,07dh,000h,0fdh,000h,008h,000h,084h,000h	; b359  ........}.......
	defb 0fdh,000h,0fdh,000h,08dh,000h,00ch,000h,0fdh,010h,0ffh,002h,07fh,002h,0ffh,006h	; b369  ................
	defb 0fdh,000h,0fdh,000h,0ffh,000h,0fdh,03dh,000h,0fdh,0d0h,0feh,002h,0ffh,002h,0fdh	; b379  .......=........
	defb 000h,0fdh,000h,089h,000h,089h,000h,0fdh,000h,0fdh,000h,008h,000h,001h,000h,0bdh	; b389  ................
	defb 000h,07dh,000h,088h,000h,080h,000h,0fdh,000h,0fdh,000h,08fh,002h,00fh,002h,0ffh	; b399  .}..............
	defb 03ah,0fdh,000h,081h,000h,0e0h,000h,0fdh,078h,03fh,07eh,09fh,000h,0dfh,000h,0ffh	; b3a9  :.......x?~.....
	defb 090h,0ffh,0fah,0feh,080h,0feh,000h,0ffh,000h,080h,000h,07fh,007h,0bfh,00eh,01dh	; b3b9  ................
	defb 002h,000h,000h,0fdh,040h,0fdh,000h,0d0h,000h,03fh,002h,07fh,06ah,0ffh,06ah,0efh	; b3c9  ....@....?..j.j.
	defb 002h,0f9h,000h,0fdh,052h,0ffh,074h,0bah,008h,080h,000h,0ffh,002h,0ffh,002h,01eh	; b3d9  ....R.t.........
	defb 002h,088h,000h,0fdh,0c0h,0fdh,0e0h,0d0h,000h,00fh,002h,0bfh,052h,0ffh,052h,0eeh	; b3e9  ............R.R.
	defb 002h,0f9h,000h,0ffh,050h,0ffh,012h	; b3f9

; ----------------------------------------------------------------------
; DATOS ladrillo_1: Ladrillo de 16 x 16: 2 x 2 casillas (fijo 13, cae 0x04,
;   tiras 0)
;   0xb400..0xb422  (34 bytes)

; ----------------------------------------------------------------------
; LOS DIBUJOS. Todos con la misma forma: ancho y alto en casillas, y 8 bytes por casilla, por filas (0x895C).
; ----------------------------------------------------------------------
DATA_ladrillo_1:
	defb 002h,002h	; b400
	defb 032h,077h,037h,07bh,035h,057h,03fh,07fh,08ah,07fh,0feh,0fdh,0feh,0bfh,0dfh,0efh	; b402  2w7{5W?.........
	defb 03bh,037h,02fh,076h,06fh,07fh,032h,000h,0e2h,094h,06eh,0ffh,0ffh,0ddh,0aah,000h	; b412  ;7/vo.2...n.....

; ----------------------------------------------------------------------
; DATOS ladrillo_doble_1: Ladrillo de 32 x 16: 4 x 2 casillas (fijo 38, tiras
;   5)
;   0xb422..0xb464  (66 bytes)
DATA_ladrillo_doble_1:
	defb 004h,002h	; b422
	defb 03ah,07dh,07dh,07eh,03dh,07dh,03bh,01fh,0abh,0dfh,0ffh,0ffh,07fh,0ffh,0ffh,0fdh,08ah,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh,0fbh,0aah,07dh,0fbh,0f4h,0bah,0deh,0edh,0deh	; b424  :}}~=};..................}......
	defb 03fh,07fh,03fh,07fh,03fh,055h,02ah,000h,0feh,0fdh,0b3h,07fh,0bfh,01fh,02ah,000h,07bh,0b7h,0cfh,0e7h,0cfh,097h,00bh,000h,0efh,0deh,0ach,0ffh,0ffh,0bfh,056h,000h	; b444  ?.?.?U*.......*.{.............V.

; ----------------------------------------------------------------------
; DATOS nube: La nube del patio: 5 x 3 casillas (fijo 1)
;   0xb464..0xb4de  (122 bytes)
DATA_nube:
	defb 005h,003h	; b464
	defb 000h,000h,000h,000h,000h,003h,007h,00fh	; b466  ........
	defb 000h,000h,000h,005h,0ebh,0fdh,0feh,0ffh	; b46e  ........
	defb 000h,02ah,0fdh,0ffh,0ffh,0ffh,0ffh,0efh	; b476  .*......
	defb 000h,000h,040h,0a8h,0f4h,0fah,0feh,0f9h	; b47e  ..@.....
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h	; b486  ........
	defb 017h,00fh,01fh,02fh,01fh,02fh,017h,00fh	; b48e  ..././..
	defb 0fbh,0fdh,0fah,0fdh,0fah,0f7h,0ebh,0ffh	; b496  ........
	defb 0f7h,06fh,0f5h,07ah,0ffh,0ffh,0ffh,0ffh	; b49e  .o.z....
	defb 0f7h,0ffh,0fdh,0fbh,0dfh,0fbh,0ddh,0bfh	; b4a6  ........
	defb 0f0h,0e8h,0f4h,0f8h,0fch,0fah,0fch,0fah	; b4ae  ........
	defb 017h,00bh,005h,000h,000h,000h,000h,000h	; b4b6  ........
	defb 0ffh,0fah,055h,0a0h,000h,000h,000h,000h	; b4be  ..U.....
	defb 0ffh,07fh,0dfh,0aah,015h,000h,000h,000h	; b4c6  ........
	defb 0dfh,0afh,059h,080h,000h,000h,000h,000h	; b4ce  ..Y.....
	defb 0f4h,0a8h,040h,000h,000h,000h,000h,000h	; b4d6  ..@.....

; ----------------------------------------------------------------------
; DATOS sol: El sol: 4 x 4 casillas (fijo 2)
;   0xb4de..0xb560  (130 bytes)
DATA_sol:
	defb 004h,004h	; b4de
	defb 000h,003h,00fh,00dh,01ch,019h,009h,063h,008h,049h,0f3h,0f4h,076h,0bdh,09dh,0dch,060h,0fbh,00ah,01bh,0e1h,0c7h,0dfh,01dh,0e0h,070h,010h,040h,030h,070h,060h,0dch	; b4e0  .......c.I..v...`........p.@0p`.
	defb 079h,03eh,007h,003h,0f1h,03ch,01eh,006h,0ebh,02fh,0dfh,0bfh,07fh,07fh,0ffh,0ffh,0cfh,0f1h,0dch,0edh,0f6h,0fah,0f5h,0fah,0a6h,023h,05bh,0d2h,0dah,08ch,030h,07ch	; b500  y>...<.../...............#[...0|
	defb 09eh,0fch,063h,007h,05eh,0fdh,00dh,03bh,0f7h,0efh,077h,06bh,0b7h,0dbh,0efh,0ebh,0f5h,0eah,0f4h,0fah,0d5h,0aah,056h,08eh,07eh,036h,083h,09fh,086h,0e0h,0f8h,01ch	; b520  ..c.^..;..wk..........V.~6......
	defb 03bh,067h,00eh,00ch,018h,001h,001h,000h,0ech,09dh,058h,0d8h,099h,00dh,04fh,082h,09eh,0cfh,0edh,0d9h,0d8h,0a3h,01eh,008h,06ch,066h,02ch,09ch,088h,080h,000h,000h	; b540  ;g........X...O.........lf,.....

; ----------------------------------------------------------------------
; DATOS cristal: El destello que abre el muro 7 (clase 0x11): 1 x 1 casillas
;   (objeto 0x00)
;   0xb560..0xb56a  (10 bytes)
DATA_cristal:
	defb 001h,001h	; b560
	defb 008h,008h,01ch,077h,01ch,008h,008h,000h	; b562  ...w....

; ----------------------------------------------------------------------
; DATOS tronera_derecha: La boca de los dardos, mirando a la derecha: 1 x 1
;   casillas (fijo 0)
;   0xb56a..0xb574  (10 bytes)
DATA_tronera_derecha:
	defb 001h,001h	; b56a
	defb 080h,0c0h,0a9h,0feh,0feh,0a9h,0c0h,080h	; b56c  ........

; ----------------------------------------------------------------------
; DATOS cerradura_del_cristal: El sitio del destello (clase 0x12): 1 x 1
;   casillas (objeto 0x02)
;   0xb574..0xb57e  (10 bytes)
DATA_cerradura_del_cristal:
	defb 001h,001h	; b574
	defb 077h,077h,063h,008h,063h,077h,077h,000h	; b576  wwc.cww.

; ----------------------------------------------------------------------
; DATOS pieza: La pieza partida que abre el muro 6 (clase 0x0F): 2 x 2
;   casillas (objeto 0x12)
;   0xb57e..0xb5a0  (34 bytes)
DATA_pieza:
	defb 002h,002h	; b57e
	defb 000h,001h,007h,01fh,03eh,07dh,033h,0cfh,000h,080h,0c0h,080h,000h,080h,0c0h,0f6h	; b580  ....>}3.........
	defb 0ffh,07fh,07fh,03eh,01fh,00fh,003h,000h,0efh,0ddh,03eh,0fdh,03ah,0bch,0b8h,060h	; b590  ...>......>.:..`

; ----------------------------------------------------------------------
; DATOS tronera_izquierda: La boca de los dardos, en pequeno: 1 x 1 casillas
;   (fijo 27)
;   0xb5a0..0xb5aa  (10 bytes)
DATA_tronera_izquierda:
	defb 001h,001h	; b5a0
	defb 000h,080h,0a8h,0ffh,0e0h,080h,000h,000h	; b5a2  ........

; ----------------------------------------------------------------------
; DATOS telaranya_1: Telarana: 3 x 3 casillas (fijo 7)
;   0xb5aa..0xb5f4  (74 bytes)
DATA_telaranya_1:
	defb 003h,003h	; b5aa
	defb 0aeh,011h,049h,05eh,0eah,064h,0a8h,031h,08dh,0f0h,08fh,080h,080h,078h,0c7h,020h,044h,02bh,012h,0f4h,008h,014h,0a4h,044h	; b5ac  ..I^.d.1.....x. D+.....D
	defb 092h,026h,044h,07eh,089h,048h,0a4h,0e4h,020h,031h,05eh,054h,0fah,09fh,054h,068h,0c4h,022h,022h,022h,012h,091h,0f9h,039h	; b5c4  .&D~.H.. 1^T..Th."""...9
	defb 0a2h,053h,093h,04ch,088h,037h,040h,000h,090h,018h,089h,04ah,03ch,00ch,0e4h,01fh,047h,082h,004h,008h,030h,040h,080h,000h	; b5dc  .S.L.7@....J<...G...0@..

; ----------------------------------------------------------------------
; DATOS telaranya_2: Telarana, al reves: 3 x 3 casillas (fijo 54)
;   0xb5f4..0xb63e  (74 bytes)
DATA_telaranya_2:
	defb 003h,003h	; b5f4
	defb 022h,0d4h,048h,02fh,010h,028h,025h,022h,0b1h,00fh,0f1h,001h,001h,01eh,0e3h,004h,075h,088h,092h,07ah,057h,026h,015h,08ch	; b5f6  ".H/.(%"........u..zW&..
	defb 023h,044h,044h,044h,048h,089h,09fh,09ch,004h,08ch,07ah,02ah,05fh,0f9h,02ah,016h,049h,064h,022h,07eh,091h,012h,025h,027h	; b60e  #DDDH.....z*_.*.Id"~..%'
	defb 0e2h,041h,020h,010h,00ch,002h,001h,000h,009h,018h,091h,052h,03ch,030h,027h,0f8h,045h,0cah,0c9h,032h,011h,0ech,002h,000h	; b626  .A ........R<0'.E..2....

; ----------------------------------------------------------------------
; DATOS bolita_1: Bolita de 8 x 8: 1 x 1 casillas (fijo 16, tiras 14)
;   0xb63e..0xb648  (10 bytes)
DATA_bolita_1:
	defb 001h,001h	; b63e
	defb 016h,07bh,05eh,0bfh,0feh,0fdh,06ah,014h	; b640  .{^...j.

; ----------------------------------------------------------------------
; DATOS ataud_pequenyo: Ataud: 3 x 5 casillas (fijo 10)
;   0xb648..0xb6c2  (122 bytes)
DATA_ataud_pequenyo:
	defb 003h,005h	; b648
	defb 00fh,01fh,01fh,03fh,03fh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0e7h,0e7h,000h,0e7h,0e7h,0f0h,0f8h,0f8h,0fch,0fch,0feh,0feh,0ffh	; b64a  ...??...................
	defb 0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0bfh,0dfh,0e7h,0e7h,0e7h,0e7h,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0fdh,0fbh	; b662  ........................
	defb 0bfh,05fh,06fh,05fh,02fh,037h,02fh,017h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0fah,0f6h,0fah,0f4h,0ech,0f4h,0e8h	; b67a  ._o_/7/.................
	defb 01bh,017h,00bh,00dh,00bh,005h,006h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0d8h,0e8h,0d0h,0b0h,0d0h,0a0h,060h,0a0h	; b692  ......................`.
	defb 002h,003h,002h,001h,001h,001h,000h,000h,0abh,0d5h,0abh,0d5h,0abh,0d5h,0abh,0ffh,040h,0c0h,040h,080h,080h,080h,000h,000h	; b6aa  ................@.@.....

; ----------------------------------------------------------------------
; DATOS veneno_dibujo: El veneno (clase 0x0E): 1 x 1 casillas (objeto 0x06)
;   0xb6c2..0xb6cc  (10 bytes)
DATA_veneno_dibujo:
	defb 001h,001h	; b6c2
	defb 091h,056h,02ah,0f4h,03bh,054h,06ah,089h	; b6c4  .V*.;Tj.

; ----------------------------------------------------------------------
; DATOS bolita_2: Bolita de 8 x 8: 1 x 1 casillas (fijo 12, tiras 10)
;   0xb6cc..0xb6d6  (10 bytes)
DATA_bolita_2:
	defb 001h,001h	; b6cc
	defb 03eh,07fh,07eh,07dh,0ffh,07dh,0aah,014h	; b6ce  >.~}.}..

; ----------------------------------------------------------------------
; DATOS panyo: Dos panos colgados: 3 x 4 casillas (fijo 11)
;   0xb6d6..0xb738  (98 bytes)
DATA_panyo:
	defb 003h,004h	; b6d6
	defb 006h,01fh,03fh,06fh,066h,0efh,0ffh,0f6h,000h,081h,043h,026h,046h,03eh,07fh,0bfh,060h,0f8h,0f4h,0f2h,066h,0f3h,0fdh,06bh	; b6d8  ..?of.....C&F>..`...f..k
	defb 0bfh,08dh,0bfh,0e6h,0bfh,08dh,0bfh,0e6h,0dbh,018h,05bh,03eh,0dbh,018h,05bh,03eh,0fdh,0d1h,0fdh,063h,0f5h,0d1h,0fdh,063h	; b6f0  ..........[>..[>...c...c
	defb 07fh,07ch,02fh,026h,02dh,03ah,02fh,026h,067h,0e7h,042h,042h,042h,0c3h,042h,042h,0f6h,0bah,0f4h,064h,0d4h,0cch,0f4h,064h	; b708  .|/&-:/&g.BBB.BB...d...d
	defb 02dh,03ch,02fh,026h,02fh,03eh,036h,01fh,042h,0c3h,042h,042h,042h,0c3h,043h,081h,0f4h,0ach,0d4h,064h,0f4h,0ech,064h,0f8h	; b720  -</&/>6.B.BBB.C....d..d.

; ----------------------------------------------------------------------
; DATOS estrella: La estrella: cae del techo, y es Dracula en el combate: 2 x
;   2 casillas (cae 0x00)
;   0xb738..0xb75a  (34 bytes)
DATA_estrella:
	defb 002h,002h	; b738
	defb 000h,000h,010h,00ah,006h,00fh,003h,07dh,080h,080h,084h,0a8h,090h,028h,0c0h,09fh	; b73a  .......}.....(..
	defb 003h,00fh,006h,00ah,010h,000h,000h,000h,0c0h,028h,090h,0a8h,084h,080h,080h,000h	; b74a  .........(......

; ----------------------------------------------------------------------
; DATOS bloque: Bloque liso: 2 x 2 casillas (fijo 5, cae 0x02)
;   0xb75a..0xb77c  (34 bytes)
DATA_bloque:
	defb 002h,002h	; b75a
	defb 03fh,07dh,07fh,07fh,07fh,05fh,07fh,05fh,0feh,055h,0fbh,0fdh,0ffh,0fdh,0ffh,0ffh	; b75c  ?}..._._.U......
	defb 06fh,05fh,06fh,057h,06ah,055h,03fh,000h,0ffh,0fdh,0ffh,0ffh,0ffh,057h,0feh,000h	; b76c  o_oWjU?......W..

; ----------------------------------------------------------------------
; DATOS ventana_cerrada: La ventana cerrada: 3 x 4 casillas (ventana 0)
;   0xb77c..0xb7de  (98 bytes)
DATA_ventana_cerrada:
	defb 003h,004h	; b77c
	defb 000h,001h,003h,00dh,012h,02ch,031h,029h,02ch,05eh,0adh,080h,03ch,09dh,0bch,09dh,000h,080h,060h,0b0h,048h,034h,08ch,094h	; b77e  .....,1),^..<.....`.H4..
	defb 050h,045h,0b4h,065h,0adh,021h,080h,0cdh,0bch,09dh,0bdh,09dh,0bch,09dh,0bch,09dh,08ah,0a6h,0afh,0a5h,0b2h,084h,083h,0b7h	; b796  PE.e.!..................
	defb 0edh,0cdh,02dh,04dh,0a4h,0cdh,08dh,040h,0bch,09dh,0ach,09dh,0ach,09dh,0bdh,09dh,0b5h,0b2h,0b4h,033h,0b7h,0b7h,0b5h,002h	; b7ae  ..-M...@...........3....
	defb 0a0h,0edh,06ch,08dh,0a0h,0d7h,0abh,011h,0adh,09dh,0adh,09dh,000h,056h,08fh,057h,001h,0b6h,0b7h,0b3h,005h,0bah,054h,02fh	; b7c6  ..l..........V.W......T/

; ----------------------------------------------------------------------
; DATOS ventana_abierta: La ventana abierta: 3 x 4 casillas (ventana 1)
;   0xb7de..0xb840  (98 bytes)
DATA_ventana_abierta:
	defb 003h,004h	; b7de
	defb 000h,001h,002h,008h,012h,022h,02ah,02eh,02ch,05eh,02ch,000h,000h,000h,000h,000h,000h,080h,020h,030h,008h,044h,054h,054h	; b7e0  ....."*.,^,....... 0.DTT
	defb 04ah,04eh,0aah,068h,0a0h,028h,08ah,0cah,000h,000h,000h,000h,000h,000h,000h,000h,072h,056h,057h,015h,002h,014h,053h,057h	; b7f8  JN.h.(..........rVW...SW
	defb 0eeh,0cah,02ah,04ah,0a2h,0cah,088h,040h,000h,000h,000h,000h,000h,000h,000h,000h,055h,052h,074h,053h,077h,057h,015h,002h	; b810  ..*J...@........URtSwW..
	defb 0a8h,0eah,06ah,08ah,0a2h,0d0h,0abh,011h,000h,000h,000h,000h,000h,056h,08fh,057h,015h,056h,077h,053h,045h,01ah,054h,02fh	; b828  ..j..........V.W.VwSE.T/

; ----------------------------------------------------------------------
; DATOS hamburguesa: Comida: 2 x 2 casillas (objeto 0x08)
;   0xb840..0xb862  (34 bytes)
DATA_hamburguesa:
	defb 002h,002h	; b840
	defb 000h,000h,00fh,03fh,057h,06ah,000h,06ah,000h,000h,0f0h,07ch,0f6h,0feh,000h,0abh	; b842  ...?Wj.j...|....
	defb 0dfh,07bh,003h,07ah,06dh,03dh,00fh,000h,0fdh,0eah,038h,0cah,0feh,05ch,0f0h,000h	; b852  .{.zm=....8..\..

; ----------------------------------------------------------------------
; DATOS cerrojo_techo_encendido: Cerrojo del techo, encendido: 2 x 1 casillas
;   (ventana 5)
;   0xb862..0xb874  (18 bytes)
DATA_cerrojo_techo_encendido:
	defb 002h,001h	; b862
	defb 0d5h,03fh,007h,007h,000h,000h,000h,000h,057h,0fch,0e0h,0e0h,040h,020h,010h,000h	; b864  .?......W...@ ..

; ----------------------------------------------------------------------
; DATOS cerrojo_techo_apagado: Cerrojo del techo, apagado: 2 x 1 casillas
;   (ventana 4)
;   0xb874..0xb886  (18 bytes)
DATA_cerrojo_techo_apagado:
	defb 002h,001h	; b874
	defb 0d5h,03fh,007h,007h,001h,002h,004h,000h,057h,0fch,0e0h,0e0h,000h,000h,000h,000h	; b876  .?......W.......

; ----------------------------------------------------------------------
; DATOS cerrojo_1_encendido: Cerrojo de pared, encendido: 1 x 2 casillas
;   (ventana 3)
;   0xb886..0xb898  (18 bytes)
DATA_cerrojo_1_encendido:
	defb 001h,002h	; b886
	defb 080h,080h,0c0h,040h,0c2h,074h,0f8h,070h	; b888  ...@.t.p
	defb 0f0h,070h,0f0h,040h,0c0h,040h,080h,080h	; b890  .p.@.@..

; ----------------------------------------------------------------------
; DATOS cerrojo_1_apagado: Cerrojo de pared, apagado: 1 x 2 casillas (ventana
;   2)
;   0xb898..0xb8aa  (18 bytes)
DATA_cerrojo_1_apagado:
	defb 001h,002h	; b898
	defb 080h,080h,0c0h,040h,0c0h,070h,0f0h,070h	; b89a  ...@.p.p
	defb 0f8h,074h,0f2h,040h,0c0h,040h,080h,080h	; b8a2  .t.@.@..

; ----------------------------------------------------------------------
; DATOS tejado_1: Escalon del tejado: 2 x 1 casillas (fijo 26, tiras 34)
;   0xb8aa..0xb8bc  (18 bytes)
DATA_tejado_1:
	defb 002h,001h	; b8aa
	defb 001h,002h,005h,00bh,017h,02fh,05dh,0abh,07fh,0efh,07dh,0bbh,0ffh,0afh,0fdh,0ffh	; b8ac  ...../]...}.....

; ----------------------------------------------------------------------
; DATOS tejado_2: Escalon del tejado: 2 x 1 casillas (tiras 35)
;   0xb8bc..0xb8ce  (18 bytes)
DATA_tejado_2:
	defb 002h,001h	; b8bc
	defb 0feh,0efh,0beh,0d7h,0bfh,0f7h,0aah,0ffh,080h,040h,0a0h,050h,0e8h,074h,0eah,05dh	; b8be  .........@.P.t.]

; ----------------------------------------------------------------------
; DATOS tejado_pico: La punta del tejado: 2 x 1 casillas (fijo 29)
;   0xb8ce..0xb8e0  (18 bytes)
DATA_tejado_pico:
	defb 002h,001h	; b8ce
	defb 001h,002h,005h,00eh,01fh,03bh,055h,0bfh,080h,0c0h,0e0h,0f0h,0b8h,0ech,0b6h,0ffh	; b8d0  .....;U.........

; ----------------------------------------------------------------------
; DATOS tejado_3: Escalon del tejado: 2 x 1 casillas (fijo 25, tiras 37)
;   0xb8e0..0xb8f2  (18 bytes)
DATA_tejado_3:
	defb 002h,001h	; b8e0
	defb 0aeh,057h,02eh,015h,00bh,005h,002h,001h,0ffh,055h,0fbh,0fdh,06fh,0d7h,0ffh,06dh	; b8e2  .W.......U..o..m

; ----------------------------------------------------------------------
; DATOS tejado_4: Escalon del tejado: 2 x 1 casillas (tiras 36)
;   0xb8f2..0xb904  (18 bytes)
DATA_tejado_4:
	defb 002h,001h	; b8f2
	defb 0ffh,0aah,0dfh,0bfh,0f6h,0ebh,0ffh,0b6h,075h,0eah,074h,0a8h,0d0h,0a0h,040h,080h	; b8f4  ........u.t...@.

; ----------------------------------------------------------------------
; DATOS pie_de_vela: Pie de candelabro: 1 x 2 casillas (fijo 32)
;   0xb904..0xb916  (18 bytes)
DATA_pie_de_vela:
	defb 001h,002h	; b904
	defb 07eh,028h,034h,018h,000h,018h,034h,038h	; b906  ~(4...48
	defb 074h,06ah,074h,07ah,034h,000h,07ah,0fdh	; b90e  tjtz4.z.

; ----------------------------------------------------------------------
; DATOS cruz: La cruz (clase 0x13): 2 x 2 casillas (objeto 0x10)
;   0xb916..0xb938  (34 bytes)
DATA_cruz:
	defb 002h,002h	; b916
	defb 003h,001h,001h,021h,03dh,03dh,021h,001h,0e0h,0c0h,080h,0c2h,09eh,0deh,082h,0c0h	; b918  ...!==!.........
	defb 001h,001h,001h,001h,001h,001h,001h,003h,080h,0c0h,080h,040h,080h,0c0h,080h,0e0h	; b928  ...........@....

; ----------------------------------------------------------------------
; DATOS bollo: Comida: 2 x 2 casillas (objeto 0x24)
;   0xb938..0xb95a  (34 bytes)
DATA_bollo:
	defb 002h,002h	; b938
	defb 000h,000h,006h,00fh,02fh,057h,0bfh,07fh,000h,000h,060h,0f0h,0a0h,054h,0eah,0d5h	; b93a  ..../W....`..T..
	defb 0feh,0fdh,07fh,000h,000h,000h,000h,000h,0aah,055h,0fah,000h,000h,000h,000h,000h	; b94a  .........U......

; ----------------------------------------------------------------------
; DATOS rayo_tumbado_dibujo: Un trozo del rayo tumbado: 1 x 1 casillas
;   0xb95a..0xb964  (10 bytes)
DATA_rayo_tumbado_dibujo:
	defb 001h,001h	; b95a
	defb 000h,000h,040h,0a2h,015h,008h,000h,000h	; b95c  ..@.....

; ----------------------------------------------------------------------
; DATOS copa: Copa: 1 x 2 casillas (fijo 53)
;   0xb964..0xb976  (18 bytes)
DATA_copa:
	defb 001h,002h	; b964
	defb 075h,07eh,07dh,07ah,07dh,07bh,034h,03ah	; b966  u~}z}{4:
	defb 01ch,000h,008h,008h,008h,008h,01ch,07fh	; b96e  ........

; ----------------------------------------------------------------------
; DATOS libros: Estanteria con libros: 6 x 3 casillas (fijo 42)
;   0xb976..0xba08  (146 bytes)
DATA_libros:
	defb 006h,003h	; b976
	defb 030h,058h,048h,030h,000h,030h,058h,039h	; b978  0XH0.0X9
	defb 000h,000h,000h,000h,020h,070h,0f8h,0fch	; b980  .... p..
	defb 000h,000h,000h,01eh,00eh,01eh,01eh,01ch	; b988  ........
	defb 000h,000h,000h,000h,000h,0f8h,0f8h,0f0h	; b990  ........
	defb 000h,000h,000h,003h,001h,063h,079h,0fbh	; b998  .....cy.
	defb 00ch,012h,01ah,08ch,080h,08ch,096h,08eh	; b9a0  ........
	defb 058h,038h,030h,030h,010h,030h,015h,036h	; b9a8  X800.0.6
	defb 0beh,05fh,02fh,015h,00ah,000h,07fh,0abh	; b9b0  ._/.....
	defb 01eh,01ch,08ah,014h,01ah,000h,0fdh,0bbh	; b9b8  ........
	defb 0f8h,0f1h,0f9h,072h,0abh,000h,057h,0ffh	; b9c0  ...r..W.
	defb 0f3h,0f3h,0e3h,0e1h,0c2h,000h,0dfh,0eah	; b9c8  ........
	defb 096h,00eh,08ch,00ch,084h,00ch,0e4h,0ech	; b9d0  ........
	defb 010h,036h,017h,033h,014h,034h,000h,030h	; b9d8  .6.3.4.0
	defb 000h,0f8h,040h,000h,000h,000h,000h,000h	; b9e0  ..@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b9f0  ........
	defb 000h,01fh,002h,000h,000h,000h,000h,000h	; b9f8  ........
	defb 004h,06ch,0ech,0cch,024h,02ch,000h,00ch	; ba00  .l..$,..

; ----------------------------------------------------------------------
; DATOS platano: Comida: 2 x 2 casillas (objeto 0x0E)
;   0xba08..0xba2a  (34 bytes)
DATA_platano:
	defb 002h,002h	; ba08
	defb 000h,000h,000h,000h,000h,060h,0f0h,0e8h,000h,000h,000h,000h,000h,002h,007h,02bh	; ba0a  .....`.........+
	defb 055h,05ah,035h,017h,00fh,003h,000h,000h,056h,0aeh,05ch,0f8h,0f0h,0c0h,000h,000h	; ba1a  UZ5.....V.\.....

; ----------------------------------------------------------------------
; DATOS jamon: Comida: 1 x 3 casillas (objeto 0x1C)
;   0xba2a..0xba44  (26 bytes)
DATA_jamon:
	defb 001h,003h	; ba2a
	defb 008h,008h,048h,0e8h,078h,028h,018h,034h	; ba2c  ..H.x(.4
	defb 02ch,01eh,05eh,03ah,055h,0bah,07dh,0bch	; ba34  ,.^:U.}.
	defb 079h,0f0h,0fdh,07eh,0f4h,05ah,024h,018h	; ba3c  y..~.Z$.

; ----------------------------------------------------------------------
; DATOS pollo: Comida: 3 x 2 casillas (objeto 0x04)
;   0xba44..0xba76  (50 bytes)
DATA_pollo:
	defb 003h,002h	; ba44
	defb 000h,000h,000h,000h,001h,007h,00fh,00fh,000h,000h,000h,0feh,0ffh,0ffh,0f0h,0cfh,000h,000h,000h,000h,080h,0c3h,07fh,0fch	; ba46  ........................
	defb 01fh,01fh,03fh,03fh,06fh,075h,022h,000h,09dh,03ah,054h,0a9h,0c3h,0ffh,0bah,054h,0e0h,09ch,07eh,0f4h,0e8h,050h,080h,000h	; ba5e  ..??ou"..:T....T..~..P..

; ----------------------------------------------------------------------
; DATOS llave_cuadrada: La llave cuadrada (clase 1): 2 x 2 casillas (objeto
;   0x0A)
;   0xba76..0xba98  (34 bytes)
DATA_llave_cuadrada:
	defb 002h,002h	; ba76
	defb 000h,000h,000h,000h,000h,000h,07ch,044h,000h,000h,000h,000h,000h,000h,000h,000h	; ba78  ......|D........
	defb 047h,047h,044h,07ch,000h,000h,000h,000h,0feh,0eah,01ch,012h,002h,000h,000h,000h	; ba88  GGD|............

; ----------------------------------------------------------------------
; DATOS llave_triangular: La llave triangular (clase 2): 2 x 2 casillas
;   (objeto 0x20)
;   0xba98..0xbaba  (34 bytes)
DATA_llave_triangular:
	defb 002h,002h	; ba98
	defb 000h,000h,000h,060h,070h,058h,04ch,047h,000h,000h,000h,000h,000h,000h,000h,0feh	; ba9a  ...`pXLG........
	defb 047h,04ch,058h,070h,060h,000h,000h,000h,0eah,01ch,012h,002h,000h,000h,000h,000h	; baaa  GLXp`...........

; ----------------------------------------------------------------------
; DATOS llave_redonda: La llave redonda (clase 3): 2 x 2 casillas (objeto
;   0x0C)
;   0xbaba..0xbadc  (34 bytes)
DATA_llave_redonda:
	defb 002h,002h	; baba
	defb 000h,000h,000h,000h,000h,000h,03ch,066h,000h,000h,000h,000h,000h,000h,000h,000h	; babc  ......<f........
	defb 043h,043h,066h,03ch,000h,000h,000h,000h,0feh,0eah,01ch,012h,002h,000h,000h,000h	; bacc  CCf<............

; ----------------------------------------------------------------------
; DATOS cerradura_cuadrada: Su cerradura (clase 5): 2 x 2 casillas (objeto
;   0x16)
;   0xbadc..0xbafe  (34 bytes)
DATA_cerradura_cuadrada:
	defb 002h,002h	; badc
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,083h,0bbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bade  ................
	defb 0b8h,0b8h,0bbh,083h,0ffh,0ffh,0ffh,0ffh,001h,015h,0e3h,0edh,0fdh,0ffh,0ffh,0ffh	; baee  ................

; ----------------------------------------------------------------------
; DATOS cerradura_triangular: Su cerradura (clase 6): 2 x 2 casillas (objeto
;   0x14)
;   0xbafe..0xbb20  (34 bytes)
DATA_cerradura_triangular:
	defb 002h,002h	; bafe
	defb 0ffh,0ffh,0ffh,09fh,08fh,0a7h,0b3h,0b8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h	; bb00  ................
	defb 0b8h,0b3h,0a7h,08fh,09fh,0ffh,0ffh,0ffh,015h,0e3h,0edh,0fdh,0ffh,0ffh,0ffh,0ffh	; bb10  ................

; ----------------------------------------------------------------------
; DATOS cerradura_redonda: Su cerradura (clase 7): 2 x 2 casillas (objeto
;   0x1E)
;   0xbb20..0xbb42  (34 bytes)
DATA_cerradura_redonda:
	defb 002h,002h	; bb20
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c3h,099h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb22  ................
	defb 0bch,0bch,099h,0c3h,0ffh,0ffh,0ffh,0ffh,001h,015h,0e3h,0edh,0fdh,0ffh,0ffh,0ffh	; bb32  ................

; ----------------------------------------------------------------------
; DATOS llave_de_cruz: La llave en forma de cruz (clase 9): 2 x 2 casillas
;   (objeto 0x32)
;   0xbb42..0xbb64  (34 bytes)
DATA_llave_de_cruz:
	defb 002h,002h	; bb42
	defb 000h,000h,000h,000h,000h,018h,018h,018h,000h,000h,000h,000h,000h,000h,000h,000h	; bb44  ................
	defb 07fh,07fh,018h,018h,018h,000h,000h,000h,0feh,0eah,01ch,012h,002h,000h,000h,000h	; bb54  ................

; ----------------------------------------------------------------------
; DATOS cerradura_de_cruz: Su cerradura (clase 0x0A): 2 x 2 casillas (objeto
;   0x1A)
;   0xbb64..0xbb86  (34 bytes)
DATA_cerradura_de_cruz:
	defb 002h,002h	; bb64
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0e7h,0e7h,0e7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb66  ................
	defb 080h,080h,0e7h,0e7h,0e7h,0ffh,0ffh,0ffh,001h,015h,0e3h,0edh,0ffh,0ffh,0ffh,0ffh	; bb76  ................

; ----------------------------------------------------------------------
; DATOS taburete: Mesilla: 2 x 2 casillas (fijo 30)
;   0xbb86..0xbba8  (34 bytes)
DATA_taburete:
	defb 002h,002h	; bb86
	defb 07fh,0c0h,097h,0afh,097h,0aah,095h,040h,0feh,003h,0fdh,0fdh,0fdh,0fdh,055h,002h	; bb88  .......@......U.
	defb 07fh,028h,018h,030h,028h,018h,030h,0fch,0feh,014h,018h,00ch,014h,018h,00ch,03fh	; bb98  .(.0(.0........?

; ----------------------------------------------------------------------
; DATOS vela: Vela: 1 x 2 casillas (fijo 34)
;   0xbba8..0xbbba  (18 bytes)
DATA_vela:
	defb 001h,002h	; bba8
	defb 07eh,06ah,034h,018h,03ch,010h,018h,018h	; bbaa  ~j4.<...
	defb 018h,034h,07ah,034h,018h,018h,07ah,0f5h	; bbb2  .4z4..z.

; ----------------------------------------------------------------------
; DATOS candelabro: Candelabro de tres velas: 3 x 2 casillas (fijo 35)
;   0xbbba..0xbbec  (50 bytes)
DATA_candelabro:
	defb 003h,002h	; bbba
	defb 000h,030h,030h,030h,030h,030h,030h,030h,018h,018h,018h,018h,018h,018h,018h,018h,000h,00ch,00ch,00ch,00ch,00ch,00ch,00ch	; bbbc  .0000000................
	defb 000h,0f0h,040h,071h,03bh,05eh,030h,000h,000h,03ch,010h,099h,0dbh,0feh,0b5h,03ch,000h,01fh,002h,08eh,0dch,07ah,00ch,000h	; bbd4  ..@q;^0..<.....<.....z..

; ----------------------------------------------------------------------
; DATOS lampara: Lampara del techo: 3 x 3 casillas (fijo 55)
;   0xbbec..0xbc36  (74 bytes)
DATA_lampara:
	defb 003h,003h	; bbec
	defb 040h,040h,040h,064h,0a0h,044h,00ah,004h,0aah,07fh,0afh,056h,000h,018h,02ch,01ch,008h,000h,008h,04ch,014h,048h,0a0h,040h	; bbee  @@@d.D.....V..,....L.H.@
	defb 060h,040h,066h,044h,066h,044h,066h,046h,008h,018h,018h,000h,018h,02ch,01ch,018h,00ch,008h,0cch,088h,0cch,088h,0cch,088h	; bc06  `@fDfDfF.....,..........
	defb 064h,043h,077h,0ach,074h,028h,000h,000h,018h,029h,0dfh,0bah,05eh,0beh,054h,028h,04ch,088h,0dch,06ah,05ch,028h,000h,000h	; bc1e  dCw.t(...)..^.T(L..j\(..

; ----------------------------------------------------------------------
; DATOS cerrojo_2_encendido: Cerrojo de la otra pared, encendido: 1 x 2
;   casillas (ventana 7)
;   0xbc36..0xbc48  (18 bytes)
DATA_cerrojo_2_encendido:
	defb 001h,002h	; bc36
	defb 001h,001h,003h,002h,043h,02eh,01fh,00eh	; bc38  ....C...
	defb 00fh,00eh,00fh,002h,003h,002h,001h,001h	; bc40  ........

; ----------------------------------------------------------------------
; DATOS cerrojo_2_apagado: Cerrojo de la otra pared, apagado: 1 x 2 casillas
;   (ventana 6)
;   0xbc48..0xbc5a  (18 bytes)
DATA_cerrojo_2_apagado:
	defb 001h,002h	; bc48
	defb 001h,001h,003h,002h,003h,00eh,00fh,00eh	; bc4a  ........
	defb 01fh,02eh,04fh,002h,003h,002h,001h,001h	; bc52  ..O.....

; ----------------------------------------------------------------------
; DATOS esqueleto: Esqueleto tumbado: 6 x 2 casillas (fijo 72)
;   0xbc5a..0xbcbc  (98 bytes)
DATA_esqueleto:
	defb 006h,002h	; bc5a
	defb 01fh,01fh,07eh,07ch,0beh,07fh,0bbh,054h	; bc5c  ..~|...T
	defb 000h,080h,040h,040h,070h,0e8h,0d0h,0a4h	; bc64  ..@@p...
	defb 000h,000h,000h,000h,000h,000h,003h,01ch	; bc6c  ........
	defb 000h,000h,000h,000h,000h,000h,060h,090h	; bc74  ......`.
	defb 000h,000h,000h,000h,000h,000h,001h,003h	; bc7c  ........
	defb 000h,000h,000h,000h,000h,000h,08ch,00eh	; bc84  ........
	defb 02dh,052h,003h,000h,007h,002h,005h,003h	; bc8c  -R......
	defb 0dch,0f4h,0b3h,03ah,08dh,09dh,0d9h,026h	; bc94  ...:...&
	defb 02ch,0c4h,029h,029h,029h,0e9h,0afh,055h	; bc9c  ,.)))..U
	defb 090h,091h,021h,021h,021h,054h,0d5h,000h	; bca4  ..!!!T..
	defb 0c3h,0ech,068h,036h,0b6h,0e9h,0d7h,0f3h	; bcac  ..h6....
	defb 08eh,0d8h,060h,030h,0d8h,08eh,01eh,00ch	; bcb4  ..`0....

; ----------------------------------------------------------------------
; DATOS ataud_del_conde: El ataud de Dracula (clase 0x0B): 5 x 8 casillas
;   (objeto 0x18)
;   0xbcbc..0xbdfe  (322 bytes)
DATA_ataud_del_conde:
	defb 005h,008h	; bcbc
	defb 000h,000h,000h,000h,000h,001h,001h,002h	; bcbe  ........
	defb 000h,000h,07fh,080h,055h,0bfh,01fh,06fh	; bcc6  ....U..o
	defb 000h,000h,0ffh,000h,055h,0e8h,07fh,0fdh	; bcce  ....U...
	defb 000h,000h,0feh,003h,053h,0e9h,0f5h,0fah	; bcd6  ....S...
	defb 000h,000h,000h,000h,000h,080h,080h,0c0h	; bcde  ........
	defb 003h,006h,004h,009h,00dh,01bh,013h,01bh	; bce6  ........
	defb 05fh,0efh,0dfh,0ffh,0dfh,0efh,0d8h,0fbh	; bcee  _.......
	defb 07fh,0fdh,046h,0d5h,057h,095h,010h,0ffh	; bcf6  ..F.W...
	defb 0f4h,0fah,0f7h,0fah,0f7h,0ffh,037h,0bfh	; bcfe  ......7.
	defb 0c0h,060h,060h,0b0h,030h,0d8h,058h,0d0h	; bd06  .``.0.X.
	defb 013h,015h,011h,015h,011h,014h,006h,010h	; bd0e  ........
	defb 0d8h,0fah,0ddh,0ffh,0dfh,0efh,0f5h,0efh	; bd16  ........
	defb 010h,095h,053h,095h,053h,095h,0d2h,095h	; bd1e  ..S.S...
	defb 037h,07bh,0f7h,0ffh,0f7h,0ffh,0f7h,0fbh	; bd26  7{......
	defb 0a8h,090h,0b8h,098h,0b8h,048h,068h,048h	; bd2e  .....HhH
	defb 01ah,010h,00ah,013h,008h,00dh,009h,00dh	; bd36  ........
	defb 0dfh,0efh,05fh,07fh,07fh,07fh,01fh,03fh	; bd3e  .._....?
	defb 057h,095h,046h,0adh,07fh,0bdh,07fh,0fdh	; bd46  W.F.....
	defb 0f7h,0ffh,0f6h,0feh,0f6h,0feh,0f6h,0fdh	; bd4e  ........
	defb 028h,068h,098h,0d0h,090h,050h,090h,030h	; bd56  (h...P.0
	defb 00ch,004h,006h,004h,006h,004h,002h,003h	; bd5e  ........
	defb 09dh,02fh,09fh,02fh,09fh,0cfh,097h,04fh	; bd66  ././...O
	defb 0ffh,0fdh,07fh,0fdh,07eh,0fdh,07fh,0fdh	; bd6e  ....~...
	defb 0f5h,0f9h,0f4h,0fdh,0f3h,0fbh,0f2h,0fbh	; bd76  ........
	defb 0a0h,020h,0a0h,020h,020h,040h,040h,040h	; bd7e  . .  @@@
	defb 002h,001h,002h,001h,000h,001h,001h,001h	; bd86  ........
	defb 017h,04bh,065h,00ah,0adh,020h,0aah,0b7h	; bd8e  .Ke.. ..
	defb 07eh,0fdh,0ffh,0adh,056h,000h,0bfh,055h	; bd96  ~...V..U
	defb 0fah,0f4h,0f6h,074h,0b2h,004h,0e9h,0d5h	; bd9e  ...t....
	defb 040h,0c0h,0c0h,080h,080h,080h,080h,080h	; bda6  @.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdae  ........
	defb 080h,0beh,0d5h,0bbh,0d7h,03fh,057h,03bh	; bdb6  .....?W;
	defb 000h,0aah,0d5h,0efh,0dfh,0ffh,07fh,0ffh	; bdbe  ........
	defb 001h,02dh,07fh,0fdh,07fh,0bch,07eh,0fch	; bdc6  .-....~.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdce  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdd6  ........
	defb 057h,03bh,017h,02ah,015h,000h,000h,000h	; bdde  W;.*....
	defb 0dfh,0efh,0dfh,0ffh,055h,000h,000h,000h	; bde6  ....U...
	defb 07eh,0fch,07ch,0bch,054h,000h,000h,000h	; bdee  ~.|.T...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdf6  ........

; ----------------------------------------------------------------------
; DATOS cama: La cama con dosel: 6 x 9 casillas (fijo 31)
;   0xbdfe..0xbfb0  (434 bytes)
DATA_cama:
	defb 006h,009h	; bdfe
	defb 000h,07fh,03fh,000h,05bh,03dh,05dh,03ah	; be00  ..?.[=]:
	defb 000h,0ffh,0ffh,000h,0d7h,0ffh,0ffh,0afh	; be08  ........
	defb 000h,0ffh,0ffh,000h,0bdh,0fbh,0fbh,0fdh	; be10  ........
	defb 000h,0ffh,0ffh,000h,07bh,0bfh,0bfh,07fh	; be18  ....{...
	defb 000h,0ffh,0ffh,000h,0d7h,0ffh,0ffh,0ffh	; be20  ........
	defb 000h,0feh,0fch,000h,0d6h,0aeh,09eh,0cch	; be28  ........
	defb 039h,000h,00ch,00eh,016h,00ch,00dh,00dh	; be30  9.......
	defb 055h,082h,0c7h,0edh,0fah,0fdh,0beh,0ddh	; be38  U.......
	defb 055h,008h,01ch,0feh,0feh,0fch,0ech,0dch	; be40  U.......
	defb 0aah,010h,038h,07fh,07fh,03fh,037h,03bh	; be48  ..8..?7;
	defb 0aah,041h,0e3h,0b7h,05fh,0bfh,07dh,0bbh	; be50  .A.._.}.
	defb 0dch,000h,030h,038h,058h,030h,0b0h,0b0h	; be58  ..08X0..
	defb 005h,00dh,005h,00ch,01eh,01eh,004h,00ch	; be60  ........
	defb 0beh,0ddh,0bbh,05dh,0bbh,0ddh,0bbh,077h	; be68  ...]...w
	defb 0ech,0dch,0e8h,0d8h,0b8h,0d8h,0b8h,078h	; be70  .......x
	defb 037h,03bh,017h,01bh,01dh,01bh,01dh,01eh	; be78  7;......
	defb 07dh,0bbh,0ddh,0bah,0ddh,0bbh,0ddh,0eeh	; be80  }.......
	defb 090h,0b0h,090h,030h,078h,078h,010h,030h	; be88  ...0xx.0
	defb 016h,01eh,004h,01eh,004h,00dh,00dh,00dh	; be90  ........
	defb 0bah,077h,0eeh,0f5h,0ebh,0ddh,0bbh,057h	; be98  .w.....W
	defb 0f0h,070h,0e0h,0e0h,0c0h,0c0h,080h,080h	; bea0  .p......
	defb 00fh,00eh,007h,007h,003h,003h,001h,001h	; bea8  ........
	defb 05dh,0eeh,077h,0afh,0d7h,0bbh,0ddh,0eah	; beb0  ].w.....
	defb 058h,078h,010h,078h,010h,030h,0b0h,0b0h	; beb8  Xx.x.0..
	defb 00ch,00ch,016h,00eh,016h,00eh,01eh,02fh	; bec0  ......./
	defb 0afh,04ah,0a0h,000h,0a0h,0e0h,060h,060h	; bec8  .J....``
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bed0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bed8  ........
	defb 0f5h,052h,005h,000h,005h,007h,006h,006h	; bee0  .R......
	defb 030h,030h,058h,038h,058h,038h,078h,0bch	; bee8  00X8X8x.
	defb 01fh,02fh,017h,00eh,000h,01eh,02fh,05fh	; bef0  ./..../_
	defb 000h,020h,050h,060h,0d0h,060h,010h,0a0h	; bef8  . P`.`..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf08  ........
	defb 000h,004h,00ah,006h,00bh,006h,008h,005h	; bf10  ........
	defb 07ch,0bch,05ch,038h,000h,078h,0bch,07eh	; bf18  |.\8.x.~
	defb 007h,03fh,05fh,03fh,003h,02fh,01fh,03fh	; bf20  .?_?./.?
	defb 000h,000h,083h,08fh,01eh,017h,003h,000h	; bf28  ........
	defb 000h,0f5h,0eah,057h,0aah,055h,0feh,000h	; bf30  ...W.U..
	defb 000h,055h,0aah,0d5h,0fah,055h,0aah,000h	; bf38  .U...U..
	defb 000h,000h,0e1h,0f0h,0b8h,068h,080h,000h	; bf40  .....h..
	defb 01ch,0fch,07eh,0feh,00ch,0bch,07ch,0fch	; bf48  ..~...|.
	defb 01fh,03fh,01fh,02fh,01fh,02fh,01fh,03fh	; bf50  .?././.?
	defb 06ah,07fh,07fh,03fh,07bh,037h,07bh,037h	; bf58  j..?{7{7
	defb 0abh,05fh,0ffh,0feh,0bfh,07eh,0bfh,07eh	; bf60  ._...~.~
	defb 0aah,0fdh,0feh,0fdh,07eh,0fdh,07eh,0bdh	; bf68  ....~.~.
	defb 0eeh,0feh,0feh,07eh,0feh,07eh,0feh,07eh	; bf70  ...~.~.~
	defb 07ch,0fch,07ch,0bch,07ch,0bch,07ch,0fch	; bf78  |.|.|.|.
	defb 01fh,03fh,003h,05fh,03fh,05fh,02bh,055h	; bf80  .?._?_+U
	defb 04bh,037h,05bh,0a7h,0bbh,0b7h,087h,083h	; bf88  K7[.....
	defb 0bfh,0deh,0afh,0deh,0cfh,0dfh,0a7h,080h	; bf90  ........
	defb 07eh,0bfh,07eh,0bdh,07eh,0b5h,07ch,038h	; bf98  ~.~.~.|8
	defb 0beh,07eh,0beh,07dh,0fch,07dh,078h,039h	; bfa0  .~.}.}x9
	defb 07ch,0fch,00ch,07eh,0feh,07eh,0aeh,056h	; bfa8  |..~.~.V

; ----------------------------------------------------------------------
; DATOS tejado_5: Borde de tejado: 2 x 1 casillas (fijo 56)
;   0xbfb0..0xbfc2  (18 bytes)
DATA_tejado_5:
	defb 002h,001h	; bfb0
	defb 000h,000h,000h,000h,001h,003h,006h,01dh,00ah,014h,038h,070h,0e0h,0c0h,080h,080h	; bfb2  ..........8p....

; ----------------------------------------------------------------------
; DATOS tejado_6: Borde de tejado: 2 x 1 casillas (fijo 58)
;   0xbfc2..0xbfd4  (18 bytes)
DATA_tejado_6:
	defb 002h,001h	; bfc2
	defb 070h,028h,016h,00fh,007h,003h,001h,001h,000h,000h,000h,000h,080h,0c0h,060h,0b8h	; bfc4  p(............`.

; ----------------------------------------------------------------------
; DATOS hachas: Dos hachas cruzadas: 7 x 4 casillas (fijo 57)
;   0xbfd4..0xc0b6  (226 bytes)
DATA_hachas:
	defb 007h,004h	; bfd4
	defb 000h,000h,000h,000h,000h,010h,020h,030h	; bfd6  ...... 0
	defb 060h,038h,018h,017h,027h,03bh,039h,075h	; bfde  `8..';9u
	defb 000h,0c0h,0f0h,078h,0b8h,0c0h,0f0h,078h	; bfe6  ...x...x
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bfee  ........
	defb 000h,003h,00fh,01eh,01dh,003h,00fh,05eh	; bff6  .......^
	defb 006h,01ch,018h,0e8h,0e4h,0dch,0ach,056h	; bffe  .......V
	defb 000h,000h,000h,000h,000h,008h,004h,004h	; c006  ........
	defb 030h,038h,03fh,02fh,03bh,017h,01bh,015h	; c00e  08?/;...
	defb 06ah,0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f8h	; c016  j.......
	defb 0ach,046h,0e3h,081h,000h,000h,000h,000h	; c01e  .F......
	defb 000h,001h,002h,0d5h,0eeh,05ch,038h,050h	; c026  .....\8P
	defb 034h,063h,0c7h,081h,000h,000h,000h,000h	; c02e  4c......
	defb 0aah,07fh,0ffh,0ffh,07fh,03fh,01fh,01fh	; c036  .....?..
	defb 01ch,03ch,0fch,0f4h,0fch,0d8h,0e8h,0d8h	; c03e  .<......
	defb 00bh,00dh,007h,001h,000h,000h,000h,000h	; c046  ........
	defb 0f8h,0b8h,054h,0ech,03fh,000h,000h,000h	; c04e  ..T.?...
	defb 000h,001h,007h,086h,00ch,018h,070h,0a0h	; c056  ......p.
	defb 0eah,085h,003h,000h,000h,000h,000h,000h	; c05e  ........
	defb 000h,000h,080h,0c1h,060h,028h,014h,00eh	; c066  ....`(..
	defb 01fh,01dh,03eh,037h,0fch,000h,000h,000h	; c06e  ..>7....
	defb 0b0h,050h,0e0h,080h,000h,000h,000h,000h	; c076  .P......
	defb 000h,000h,000h,000h,000h,000h,003h,007h	; c07e  ........
	defb 001h,007h,00eh,03ch,050h,0a0h,0c0h,080h	; c086  ...<P...
	defb 0c0h,000h,000h,000h,000h,000h,000h,000h	; c08e  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c096  ........
	defb 003h,001h,000h,000h,000h,000h,000h,000h	; c09e  ........
	defb 080h,040h,0f0h,038h,01ch,007h,002h,001h	; c0a6  .@.8....
	defb 000h,000h,000h,000h,000h,000h,080h,0e0h	; c0ae  ........

; ----------------------------------------------------------------------
; DATOS silla: Silla de respaldo alto: 4 x 8 casillas (fijo 40)
;   0xc0b6..0xc1b8  (258 bytes)
DATA_silla:
	defb 004h,008h	; c0b6
	defb 00ah,017h,00fh,017h,00ah,000h,00eh,00eh,000h,000h,000h,000h,000h,000h,0bfh,07fh,000h,000h,000h,000h,000h,000h,0ffh,0ffh,050h,0b8h,078h,0b8h,050h,000h,070h,070h	; c0b8  ........................P.x.P.pp
	defb 00eh,00eh,00eh,00ch,00ah,006h,004h,002h,0afh,055h,000h,0ffh,0bfh,09fh,0bfh,09fh,0ffh,05fh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,070h,070h,070h,030h,050h,060h,020h,040h	; c0d8  .........U......._......ppp0P` @
	defb 006h,00ch,008h,004h,00ch,00ah,006h,00dh,0afh,09fh,0aah,095h,080h,0ffh,000h,07fh,0ffh,0ffh,0ffh,057h,001h,0ffh,000h,0ffh,060h,030h,010h,020h,030h,050h,060h,030h	; c0f8  ...................W....`0. 0P`0
	defb 00ah,006h,005h,002h,006h,00eh,00ah,000h,0bfh,057h,0aah,000h,000h,000h,000h,000h,0ffh,0ffh,0abh,000h,000h,000h,000h,000h,050h,060h,020h,040h,060h,070h,050h,000h	; c118  .........W..............P` @`pP.
	defb 015h,02fh,03fh,011h,00eh,006h,00eh,006h,000h,080h,080h,000h,015h,06bh,0d7h,0bfh,000h,001h,001h,000h,058h,0feh,0ffh,0ffh,0a8h,07ch,0fch,088h,070h,030h,070h,030h	; c138  ./?..........k......X....|..p0p0
	defb 00ah,006h,000h,01fh,017h,01fh,017h,01bh,000h,0ffh,0dfh,06fh,07fh,000h,000h,000h,000h,0ffh,0f7h,0fah,0feh,000h,000h,000h,050h,030h,000h,0f8h,0b8h,0f8h,0b8h,0d8h	; c158  ...........o............P0......
	defb 015h,01fh,000h,00eh,00eh,017h,00fh,017h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a8h,0f8h,000h,070h,070h,0b8h,078h,0b8h	; c178  ...........................pp.x.
	defb 00fh,017h,00eh,006h,00eh,00eh,017h,01fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,078h,0b8h,070h,030h,070h,070h,0b8h,0f8h	; c198  ........................x.p0pp..

; ----------------------------------------------------------------------
; DATOS mesa_tablero: El tablero de la mesa: 14 x 1 casillas (fijo 49)
;   0xc1b8..0xc22a  (114 bytes)
DATA_mesa_tablero:
	defb 00eh,001h	; c1b8
	defb 07fh,015h,010h,03fh,03fh,010h,015h,07fh	; c1ba  ...??...
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c1c2  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c1ca  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c1d2  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c1da  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c1e2  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c1ea  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c1f2  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c1fa  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c202  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c20a  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c212  .U....U.
	defb 0ffh,055h,000h,0ffh,0ffh,000h,055h,0ffh	; c21a  .U....U.
	defb 0ffh,054h,004h,0feh,0feh,004h,054h,0ffh	; c222  .T....T.

; ----------------------------------------------------------------------
; DATOS mesa_pata: Pata de la mesa: 1 x 4 casillas (fijo 50)
;   0xc22a..0xc24c  (34 bytes)
DATA_mesa_pata:
	defb 001h,004h	; c22a
	defb 0ffh,056h,06ah,056h,081h,07ch,01eh,024h	; c22c  .VjV.|.$
	defb 078h,03ch,01eh,024h,078h,03ch,01eh,024h	; c234  x<.$x<.$
	defb 078h,03ch,01eh,024h,078h,03ch,01eh,066h	; c23c  x<.$x<.f
	defb 078h,056h,0afh,03fh,0afh,05fh,0aah,05eh	; c244  xV.?._.^

; ----------------------------------------------------------------------
; DATOS mueble: Mueble: 3 x 4 casillas (fijo 41)
;   0xc24c..0xc2ae  (98 bytes)
DATA_mueble:
	defb 003h,004h	; c24c
	defb 0dfh,0eah,055h,07fh,047h,057h,042h,056h,0ffh,0ffh,055h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,054h,0feh,0e2h,0eah,06ah,06ah	; c24e  ..U.GWBV..U.......T...jj
	defb 042h,056h,042h,056h,052h,056h,052h,056h,07fh,0ffh,07fh,0ffh,07fh,0bfh,07fh,0bfh,06ah,06ah,06ah,06ah,06ah,062h,06ah,062h	; c266  BVBVRVRV........jjjjjbjb
	defb 052h,056h,052h,056h,052h,056h,052h,056h,07fh,0bfh,05fh,0bfh,05fh,0afh,055h,000h,06ah,062h,06ah,062h,06ah,062h,06ah,06ah	; c27e  RVRVRVRV.._._.U.jbjbjbjj
	defb 042h,07dh,000h,057h,0bfh,05eh,018h,038h,0ffh,055h,000h,0fdh,0ffh,000h,000h,000h,0e2h,0feh,000h,056h,0efh,07eh,018h,01ch	; c296  B}.W.^.8.U.........V.~..

; ----------------------------------------------------------------------
; DATOS silla_respaldo_1: Respaldo de silla: 1 x 3 casillas (fijo 48)
;   0xc2ae..0xc2c8  (26 bytes)
DATA_silla_respaldo_1:
	defb 001h,003h	; c2ae
	defb 020h,070h,070h,000h,070h,030h,010h,020h	; c2b0   pp.p0. 
	defb 030h,050h,060h,030h,050h,060h,020h,040h	; c2b8  0P`0P` @
	defb 060h,030h,010h,020h,030h,058h,068h,070h	; c2c0  `0. 0Xhp

; ----------------------------------------------------------------------
; DATOS silla_asiento_1: Asiento de silla: 3 x 4 casillas (fijo 47)
;   0xc2c8..0xc32a  (98 bytes)
DATA_silla_asiento_1:
	defb 003h,004h	; c2c8
	defb 030h,040h,070h,070h,077h,077h,070h,070h,000h,000h,000h,00fh,0ffh,0f0h,000h,000h,000h,000h,03eh,0fbh,0cdh,006h,00eh,00ch	; c2ca  0@ppwwpp..........>.....
	defb 070h,020h,000h,0f8h,0f7h,0ebh,070h,0abh,000h,000h,000h,0eah,0fdh,0aah,000h,0ffh,006h,004h,006h,080h,06eh,0adh,00eh,0fdh	; c2e2  p ....p.............n...
	defb 0f5h,000h,070h,060h,070h,060h,050h,07fh,075h,000h,000h,000h,000h,000h,038h,07dh,0ffh,008h,00eh,00ah,00dh,00eh,01dh,0feh	; c2fa  ..p`p`P.u.....8}........
	defb 075h,060h,070h,060h,020h,070h,0e8h,078h,075h,038h,000h,000h,000h,000h,000h,000h,0ach,01eh,00ch,00eh,000h,00eh,01dh,01eh	; c312  u`p` p.xu8..............

; ----------------------------------------------------------------------
; DATOS silla_respaldo_2: Respaldo de silla: 1 x 3 casillas (fijo 52)
;   0xc32a..0xc344  (26 bytes)
DATA_silla_respaldo_2:
	defb 001h,003h	; c32a
	defb 004h,00eh,00eh,000h,00eh,00ch,008h,004h	; c32c  ........
	defb 00ch,00ah,006h,00ch,00ah,006h,004h,002h	; c334  ........
	defb 006h,00ch,008h,004h,00ch,01ah,016h,00eh	; c33c  ........

; ----------------------------------------------------------------------
; DATOS silla_asiento_2: Asiento de silla: 3 x 4 casillas (fijo 51)
;   0xc344..0xc3a6  (98 bytes)
DATA_silla_asiento_2:
	defb 003h,004h	; c344
	defb 000h,000h,07ch,0dfh,0b3h,060h,070h,030h,000h,000h,000h,0f0h,0ffh,00fh,000h,000h,00ch,002h,00eh,00eh,0eeh,0eeh,00eh,00eh	; c346  ..|..`p0................
	defb 060h,020h,060h,001h,076h,0b5h,070h,0bfh,000h,000h,000h,057h,0bfh,055h,000h,0ffh,00eh,004h,000h,01fh,0efh,0d7h,00eh,0d5h	; c35e  ` `.v.p....W.U..........
	defb 0ffh,010h,070h,050h,0b0h,070h,0b8h,07fh,0aeh,000h,000h,000h,000h,000h,01ch,0beh,0afh,000h,00eh,006h,00eh,006h,00ah,0feh	; c376  ..pP.p..................
	defb 035h,078h,030h,070h,000h,070h,0b8h,078h,0aeh,01ch,000h,000h,000h,000h,000h,000h,0aeh,006h,00eh,006h,004h,00eh,017h,01eh	; c38e  5x0p.p.x................

; ----------------------------------------------------------------------
; DATOS dibujo_sin_uso_1: Un dibujo de 4 x 2 casillas que no esta en ninguna
;   tabla: ninguna instruccion lo usa
;   0xc3a6..0xc3e8  (66 bytes)
DATA_dibujo_sin_uso_1:
	defb 004h,002h	; c3a6
	defb 007h,01fh,03fh,03fh,07fh,07fh,07eh,07eh,0ffh,0ffh,0ffh,0e3h,09fh,07fh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0dfh,0dfh,0dfh,0beh,0f0h,0fch,03eh,0ceh,0f7h,0fbh,0fbh,07dh	; c3a8  ..??..~~..................>....}
	defb 07dh,07dh,07dh,03fh,03fh,01fh,007h,000h,0ffh,0ffh,0fch,0e3h,0ffh,0ffh,0ffh,000h,0bdh,07bh,0fbh,0fdh,0fdh,0feh,0ffh,000h,0fdh,0fdh,0fbh,0fah,0f6h,0fch,0f0h,000h	; c3c8  }}}??............{..............

; ----------------------------------------------------------------------
; DATOS dibujo_sin_uso_2: La cabecera de otro de 4 x 2, todo a cero y cortado
;   por el siguiente dibujo; tampoco se usa
;   0xc3e8..0xc422  (58 bytes)
DATA_dibujo_sin_uso_2:
	defb 004h,002h	; c3e8
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c3ea  ............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c406  ............................

; ----------------------------------------------------------------------
; DATOS dibujo_C422: Trozo de pared, suelo o techo: 4 x 2 casillas (fijo 44,
;   tiras 6)
;   0xc422..0xc464  (66 bytes)
DATA_dibujo_C422:
	defb 004h,002h	; c422
	defb 015h,02ah,05dh,02eh,057h,02fh,05fh,02fh,04dh,092h,047h,0abh,0d7h,0abh,057h,0efh,055h,0afh,0dfh,0fah,0fdh,0ebh,0fdh,0ffh,056h,0ffh,05dh,0bah,0d4h,0e8h,0f5h,0eah	; c424  .*].W/_/M.G...W.U.......V.].....
	defb 05fh,03fh,05fh,03fh,077h,02ah,015h,000h,0dfh,0efh,0ffh,0ffh,0ffh,0feh,05dh,000h,0ffh,0ffh,0ffh,0ffh,0fdh,0aah,045h,000h,0f5h,0fah,0ffh,0ffh,0feh,0f5h,06ah,000h	; c444  _?_?w*........].......E.......j.

; ----------------------------------------------------------------------
; DATOS dibujo_C464: Trozo de pared, suelo o techo: 4 x 2 casillas (fijo 43,
;   tiras 7)
;   0xc464..0xc4a6  (66 bytes)
DATA_dibujo_C464:
	defb 004h,002h	; c464
	defb 014h,02eh,05dh,02fh,05bh,035h,05bh,025h,00dh,0d2h,045h,0aah,0f7h,0ffh,0ffh,0ffh,055h,0ebh,057h,0afh,057h,0afh,0dfh,0ffh,056h,0fbh,0c5h,0b2h,0cdh,0f3h,0f9h,0f6h	; c466  ..]/[5[%..E.....U.W.W...V.......
	defb 00ah,025h,04ah,027h,057h,02ah,011h,000h,0bfh,05fh,0bfh,0ffh,0ffh,0feh,05ch,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,057h,000h,0f8h,0fch,0feh,0d5h,0aah,0d5h,02ah,000h	; c486  .%J'W*..._....\.......W.......*.

; ----------------------------------------------------------------------
; DATOS dibujo_C4A6: Trozo de pared, suelo o techo: 4 x 2 casillas (fijo 36,
;   tiras 8)
;   0xc4a6..0xc4e8  (66 bytes)
DATA_dibujo_C4A6:
	defb 004h,002h	; c4a6
	defb 000h,020h,055h,02eh,05fh,02fh,057h,02bh,00dh,0d6h,06fh,0abh,0d5h,0feh,0ffh,0ffh,054h,0afh,0d7h,0ffh,0ffh,0efh,0ffh,0ffh,016h,0fbh,0d5h,0bah,0ddh,0fbh,0fdh,0feh	; c4a8  . U._/W+..o.....T...............
	defb 057h,02fh,055h,02fh,055h,02ah,011h,000h,0ffh,0ffh,0ffh,0bfh,05fh,0bfh,05dh,000h,0ffh,0ffh,0ffh,0feh,0ffh,0eeh,054h,000h,0fch,0feh,07fh,0bfh,05eh,0a5h,04ah,000h	; c4c8  W/U/U*......_.].......T.....^.J.

; ----------------------------------------------------------------------
; DATOS dibujo_C4E8: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 14,
;   tiras 1)
;   0xc4e8..0xc50a  (34 bytes)
DATA_dibujo_C4E8:
	defb 002h,002h	; c4e8
	defb 014h,02eh,05dh,02fh,05bh,035h,05bh,025h,00dh,0d2h,045h,0aah,0f7h,0ffh,0ffh,0ffh	; c4ea  ..]/[5[%..E.....
	defb 00ah,025h,04ah,027h,057h,02ah,011h,000h,0bfh,05fh,0bfh,0ffh,0ffh,0feh,05ch,000h	; c4fa  .%J'W*..._....\.

; ----------------------------------------------------------------------
; DATOS dibujo_C50A: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 19,
;   tiras 2)
;   0xc50a..0xc52c  (34 bytes)
DATA_dibujo_C50A:
	defb 002h,002h	; c50a
	defb 015h,02ah,05dh,02eh,057h,02fh,05fh,02fh,04ch,092h,046h,0aah,0d6h,0aah,056h,0eeh	; c50c  .*].W/_/L.F...V.
	defb 05fh,03fh,05fh,03fh,077h,02ah,015h,000h,0deh,0eeh,0feh,0fah,0fch,0fah,05ch,000h	; c51c  _?_?w*........\.

; ----------------------------------------------------------------------
; DATOS dibujo_C52C: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 39,
;   tiras 3)
;   0xc52c..0xc54e  (34 bytes)
DATA_dibujo_C52C:
	defb 002h,002h	; c52c
	defb 054h,0afh,0d7h,0bfh,05fh,0afh,0dfh,0bfh,016h,0fbh,0d5h,0bah,0ddh,0fbh,0fdh,0feh	; c52e  T..._...........
	defb 0dfh,0bfh,0dfh,0aeh,057h,06eh,014h,000h,0fch,0feh,07fh,0bfh,05eh,0a5h,04ah,000h	; c53e  ....Wn......^.J.

; ----------------------------------------------------------------------
; DATOS dibujo_C54E: Trozo de pared, suelo o techo: 4 x 2 casillas (fijo 46,
;   tiras 9)
;   0xc54e..0xc590  (66 bytes)
DATA_dibujo_C54E:
	defb 004h,002h	; c54e
	defb 015h,02ah,05dh,02eh,057h,02fh,05fh,02fh,04ch,092h,046h,0afh,0dfh,0bfh,05eh,0fdh,054h,0afh,0d7h,03fh,01fh,02fh,0dfh,03fh,016h,0fbh,0d5h,0bah,0ddh,0fbh,0fdh,0feh	; c550  .*].W/_/L.F...^.T..?./.?........
	defb 05fh,03fh,05fh,03fh,077h,02ah,015h,000h,0feh,0fdh,0feh,0ffh,0fdh,0fah,05dh,000h,0dfh,03fh,0ffh,02eh,057h,06eh,094h,000h,0fch,0feh,07fh,0bfh,05eh,0a5h,04ah,000h	; c570  _?_?w*........]..?..Wn......^.J.

; ----------------------------------------------------------------------
; DATOS dibujo_C590: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 23,
;   tiras 4)
;   0xc590..0xc5b2  (34 bytes)
DATA_dibujo_C590:
	defb 002h,002h	; c590
	defb 01dh,02fh,05fh,02fh,05fh,03fh,01fh,02fh,056h,0bfh,0ffh,0ffh,0feh,0ffh,0ffh,0feh	; c592  ./_/_?./V.......
	defb 05fh,02fh,057h,02fh,05dh,02ah,014h,000h,0feh,0ffh,0ffh,0ffh,0ffh,0afh,056h,000h	; c5a2  _/W/]*........V.

; ----------------------------------------------------------------------
; DATOS armadura_1: Armadura: 4 x 10 casillas (fijo 18)
;   0xc5b2..0xc6f4  (322 bytes)
DATA_armadura_1:
	defb 004h,00ah	; c5b2
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,004h,004h,00bh,00eh,00ah,0c0h,0e0h,0d0h,008h,0c8h,0bch,0ach,0ach,000h,000h,000h,000h,000h,000h,000h,000h	; c5b4  ................................
	defb 000h,000h,000h,000h,002h,003h,003h,001h,00eh,00bh,004h,003h,004h,00bh,0feh,0a2h,0ach,0f4h,008h,030h,0c8h,034h,0dfh,0b1h,000h,000h,000h,000h,010h,030h,0f0h,060h	; c5d4  ...................0.4.......0.`
	defb 003h,005h,005h,00dh,00eh,00eh,01eh,01eh,08ah,0dfh,08bh,0dbh,0abh,0dbh,0b5h,0ebh,014h,072h,064h,06bh,065h,06eh,055h,06bh,060h,0e8h,0e8h,0a8h,06ch,09ch,05ch,0dch	; c5f4  .................rdkenUk`...l.\.
	defb 03eh,03fh,0bfh,058h,046h,03fh,01fh,026h,05fh,015h,063h,03fh,03fh,035h,03bh,017h,0fdh,054h,063h,077h,07eh,056h,06eh,074h,09eh,03eh,03eh,019h,066h,0fch,0fah,076h	; c614  >?.XF?.&_.c??5;..Tcw~Vnt.>>.f..v
	defb 058h,02fh,057h,06ah,074h,039h,03dh,03eh,029h,061h,072h,0f9h,09eh,0e5h,0feh,0ffh,048h,0c2h,0a5h,04ah,0bch,053h,0bfh,07eh,00dh,03bh,035h,0aah,096h,05eh,07eh,0ffh	; c634  X/Wjt9=>)ar.....H..J.S.~.;5..^~.
	defb 076h,076h,072h,070h,038h,01ch,004h,000h,0b7h,0d7h,0e4h,05bh,067h,053h,067h,037h,0f6h,0d5h,033h,06ch,073h,064h,073h,076h,03fh,0b7h,027h,007h,00eh,01ch,010h,000h	; c654  vvrp8......[gSg7..3lsdsv?.'.....
	defb 000h,000h,000h,000h,000h,001h,000h,000h,027h,03fh,011h,03eh,06fh,0d6h,06bh,03eh,072h,07eh,004h,07eh,07bh,035h,06bh,03eh,000h,000h,000h,000h,000h,0c0h,000h,000h	; c674  ........'?.>o.k>r~.~{5k>........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,011h,03fh,035h,053h,075h,053h,075h,063h,044h,07eh,066h,055h,067h,055h,077h,063h,000h,000h,000h,000h,000h,000h,000h,000h	; c694  .........?5SuSucD~fUgUwc........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,062h,029h,015h,01ah,036h,03ah,036h,032h,023h,02bh,02ch,014h,02eh,036h,02eh,036h,000h,000h,000h,000h,000h,000h,000h,000h	; c6b4  ........b)..6:62#+,..6.6........
	defb 000h,000h,000h,000h,000h,001h,001h,000h,022h,014h,076h,082h,06ch,0dch,0fch,0f8h,021h,01ah,03bh,03dh,030h,00dh,01fh,00fh,000h,000h,000h,000h,000h,080h,080h,000h	; c6d4  ........".v.l...!.;=0...........

; ----------------------------------------------------------------------
; DATOS armadura_2: Armadura: 4 x 10 casillas (fijo 37)
;   0xc6f4..0xc836  (322 bytes)
DATA_armadura_2:
	defb 004h,00ah	; c6f4
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,007h,00fh,00fh,00fh,017h,01ah,01ah,040h,070h,078h,07ch,078h,0f4h,0ach,0ach,000h,000h,000h,000h,000h,000h,000h,000h	; c6f6  ................@px|x...........
	defb 000h,000h,000h,000h,001h,007h,00fh,001h,01ah,00fh,009h,007h,0c3h,0e0h,0b7h,0dbh,0ach,0f8h,0c8h,0f0h,0e1h,003h,0f6h,0edh,000h,000h,000h,000h,0c0h,0f0h,0f8h,0c0h	; c716  ................................
	defb 003h,005h,00dh,00dh,00eh,00eh,01eh,01eh,0ebh,0dbh,0e8h,0dbh,0e9h,0d3h,0edh,05bh,0eah,0edh,00bh,0edh,0cbh,0e5h,0dbh,0edh,0e0h,0d0h,0c8h,0d0h,0a8h,0b0h,0b8h,034h	; c736  ...............[...............4
	defb 01eh,05bh,055h,043h,07ch,05fh,06ch,033h,0deh,035h,02bh,014h,021h,036h,039h,002h,03dh,0d6h,0eah,014h,042h,0a6h,04eh,0b0h,0bch,06dh,055h,061h,01fh,07dh,01bh,066h	; c756  .[UC|_l3.5+.!69.=...B.N..mUa.}.f
	defb 06bh,077h,00fh,056h,028h,055h,031h,06ch,03dh,022h,035h,092h,0e1h,06fh,0fah,07dh,05eh,0b2h,054h,0a4h,063h,07bh,0afh,05fh,06bh,077h,078h,0b5h,08ah,055h,0c6h,01bh	; c776  kw.V(U1l="5..o.}^.T.c{._kwx..U..
	defb 052h,036h,02ah,038h,014h,00ch,006h,000h,08eh,0a7h,053h,0adh,0b5h,05eh,0afh,05fh,0b8h,072h,0e5h,0dah,0d6h,03dh,07ah,07dh,0a5h,0b6h,02ah,08eh,094h,018h,0b0h,000h	; c796  R6*8......S..^._.r...=z}..*.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,03fh,07fh,01dh,07eh,0efh,0d7h,0ebh,06eh,07eh,07fh,05ch,03fh,07bh,075h,06bh,03fh,000h,000h,000h,000h,080h,080h,080h,000h	; c7b6  ........?..~...n~.\?{uk?........
	defb 000h,000h,000h,001h,001h,000h,000h,000h,07ch,02eh,05eh,02fh,09ch,0c9h,0a3h,05fh,01eh,03fh,03fh,05fh,00eh,044h,031h,05fh,000h,000h,000h,040h,040h,0c0h,080h,080h	; c7d6  ........|.^/..._.??_.D1_...@@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,02fh,05fh,02fh,016h,02eh,01eh,02eh,016h,06fh,05fh,06fh,01eh,02eh,016h,02eh,01eh,000h,000h,000h,000h,000h,000h,000h,000h	; c7f6  ......../_/.....o_o.............
	defb 000h,000h,000h,000h,000h,001h,001h,000h,026h,016h,076h,082h,06ch,0dch,0fch,078h,03eh,014h,027h,000h,01bh,01dh,01fh,00fh,000h,000h,000h,080h,000h,0c0h,0c0h,000h	; c816  ........&.v.l..x>.'.............

; ----------------------------------------------------------------------
; DATOS dibujo_C836: Trozo de pared, suelo o techo: 1 x 1 casillas (cae 0x0E,
;   tiras 11)
;   0xc836..0xc840  (10 bytes)
DATA_dibujo_C836:
	defb 001h,001h	; c836
	defb 03eh,07fh,07eh,07dh,0ffh,07dh,0aah,014h	; c838  >.~}.}..

; ----------------------------------------------------------------------
; DATOS dibujo_C840: Trozo de pared, suelo o techo: 1 x 1 casillas (cae 0x10,
;   tiras 12)
;   0xc840..0xc84a  (10 bytes)
DATA_dibujo_C840:
	defb 001h,001h	; c840
	defb 03eh,07fh,07eh,07dh,0ffh,07dh,0aah,014h	; c842  >.~}.}..

; ----------------------------------------------------------------------
; DATOS dibujo_C84A: Trozo de pared, suelo o techo: 1 x 1 casillas (fijo 33,
;   cae 0x12, tiras 13)
;   0xc84a..0xc854  (10 bytes)
DATA_dibujo_C84A:
	defb 001h,001h	; c84a
	defb 03eh,07fh,07eh,07dh,0ffh,07dh,0aah,014h	; c84c  >.~}.}..

; ----------------------------------------------------------------------
; DATOS tronera_1: Boca de dardos: 1 x 1 casillas (fijo 28)
;   0xc854..0xc85e  (10 bytes)
DATA_tronera_1:
	defb 001h,001h	; c854
	defb 000h,001h,015h,0ffh,007h,001h,000h,000h	; c856  ........

; ----------------------------------------------------------------------
; DATOS tronera_2: Boca de dardos del techo: 1 x 1 casillas (fijo 9)
;   0xc85e..0xc868  (10 bytes)
DATA_tronera_2:
	defb 001h,001h	; c85e
	defb 008h,008h,008h,018h,008h,01ch,00ch,03eh	; c860  .......>

; ----------------------------------------------------------------------
; DATOS gancho: Remate de rayo de pie: 1 x 1 casillas (fijo 8)
;   0xc868..0xc872  (10 bytes)
DATA_gancho:
	defb 001h,001h	; c868
	defb 07ch,030h,038h,010h,018h,010h,010h,010h	; c86a  |08.....

; ----------------------------------------------------------------------
; DATOS tronera_3: Boca de dardos: 1 x 1 casillas (fijo 6)
;   0xc872..0xc87c  (10 bytes)
DATA_tronera_3:
	defb 001h,001h	; c872
	defb 001h,003h,095h,07fh,07fh,095h,003h,001h	; c874  ........

; ----------------------------------------------------------------------
; DATOS tronera_4: Remate del techo: 1 x 1 casillas (fijo 17)
;   0xc87c..0xc886  (10 bytes)
DATA_tronera_4:
	defb 001h,001h	; c87c
	defb 0ffh,05ah,03ch,018h,03ch,018h,018h,024h	; c87e  .Z<.<..$

; ----------------------------------------------------------------------
; DATOS dibujo_C886: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 63,
;   tiras 19)
;   0xc886..0xc8a8  (34 bytes)
DATA_dibujo_C886:
	defb 002h,002h	; c886
	defb 055h,0aah,0f7h,04bh,047h,003h,007h,003h,055h,0bfh,0f3h,0e1h,0d0h,0a0h,0c0h,080h	; c888  U..KG...U.......
	defb 003h,003h,003h,001h,001h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h	; c898  ................

; ----------------------------------------------------------------------
; DATOS dibujo_C8A8: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 59,
;   cae 0x08, tiras 20)
;   0xc8a8..0xc8ca  (34 bytes)
DATA_dibujo_C8A8:
	defb 002h,002h	; c8a8
	defb 077h,0aah,054h,0bah,0fch,078h,03ch,058h,05dh,0ebh,075h,03ah,03eh,018h,014h,018h	; c8aa  w.T..x<X].u:>...
	defb 03ch,01ch,02ch,018h,008h,018h,010h,000h,010h,008h,010h,010h,000h,000h,000h,000h	; c8ba  <.,.............

; ----------------------------------------------------------------------
; DATOS dibujo_C8CA: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 61,
;   cae 0x0A, tiras 21)
;   0xc8ca..0xc8ec  (34 bytes)
DATA_dibujo_C8CA:
	defb 002h,002h	; c8ca
	defb 0abh,0d5h,0aah,05dh,0aeh,01fh,00eh,00fh,0aah,05dh,0f3h,0e1h,0e0h,060h,0c0h,080h	; c8cc  ...].....]...`..
	defb 002h,003h,007h,006h,007h,006h,002h,002h,0c0h,080h,000h,080h,000h,000h,000h,000h	; c8dc  ................

; ----------------------------------------------------------------------
; DATOS dibujo_C8EC: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 66,
;   cae 0x0C, tiras 22)
;   0xc8ec..0xc90e  (34 bytes)
DATA_dibujo_C8EC:
	defb 002h,002h	; c8ec
	defb 0abh,055h,0fah,0f5h,05ah,0b4h,03ah,015h,0aah,059h,0b5h,07bh,0f4h,0eah,078h,060h	; c8ee  .U..Z.:..Y.{..x`
	defb 016h,017h,007h,007h,007h,003h,003h,003h,060h,000h,020h,0c0h,080h,080h,080h,000h	; c8fe  ........`. .....

; ----------------------------------------------------------------------
; DATOS dibujo_C90E: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 60,
;   tiras 23)
;   0xc90e..0xc930  (34 bytes)
DATA_dibujo_C90E:
	defb 002h,002h	; c90e
	defb 0b3h,0aah,05eh,0ffh,05eh,0bdh,03fh,01fh,0f9h,0aeh,07fh,0ffh,0ffh,0d9h,0a0h,040h	; c910  ..^.^.?........@
	defb 01fh,017h,00ah,007h,003h,003h,002h,000h,080h,000h,080h,080h,000h,000h,000h,000h	; c920  ................

; ----------------------------------------------------------------------
; DATOS dibujo_C930: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 62,
;   tiras 24)
;   0xc930..0xc952  (34 bytes)
DATA_dibujo_C930:
	defb 002h,002h	; c930
	defb 0eah,07fh,0dbh,0b7h,0c5h,0aah,0dfh,06fh,0a0h,04eh,0adh,0dah,0fdh,0b6h,02eh,09ch	; c932  .......o.N......
	defb 0dfh,0f7h,0bbh,057h,0aah,054h,0bch,077h,0aah,034h,02eh,03fh,03eh,035h,0abh,0dfh	; c942  ...W.T.w.4.?>5..

; ----------------------------------------------------------------------
; DATOS dibujo_C952: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 64,
;   tiras 25)
;   0xc952..0xc974  (34 bytes)
DATA_dibujo_C952:
	defb 002h,002h	; c952
	defb 01fh,06ah,055h,0efh,0feh,0ech,057h,0e7h,054h,0cbh,0bfh,06fh,057h,0aah,076h,0e8h	; c954  .jU...W.T..oW.v.
	defb 05fh,08fh,09fh,02eh,0f7h,06bh,0b5h,05eh,0d4h,0eah,076h,0bfh,0deh,0e5h,0eah,0dah	; c964  _....k.^..v.....

; ----------------------------------------------------------------------
; DATOS dibujo_C974: Trozo de pared, suelo o techo: 2 x 2 casillas (tiras 26)
;   0xc974..0xc996  (34 bytes)
DATA_dibujo_C974:
	defb 002h,002h	; c974
	defb 02ah,015h,082h,051h,022h,051h,0b2h,0d5h,0c0h,0cah,0d7h,057h,0bbh,0b6h,0bbh,0fdh	; c976  *..Q"Q.....W....
	defb 0c3h,0d5h,0b3h,065h,0e2h,0e5h,0eah,0aah,06bh,054h,06bh,0b5h,0bah,0b5h,0cah,0d5h	; c986  ...e....kTk.....

; ----------------------------------------------------------------------
; DATOS dibujo_C996: Trozo de pared, suelo o techo: 2 x 2 casillas (tiras 27)
;   0xc996..0xc9b8  (34 bytes)
DATA_dibujo_C996:
	defb 002h,002h	; c996
	defb 0d5h,088h,002h,085h,04ah,0adh,0abh,04fh,09fh,075h,0aah,0cfh,0d7h,0aeh,0c6h,0ebh	; c998  ....J..O.u......
	defb 0a7h,077h,0b7h,051h,0a9h,0d4h,0eah,0d2h,0c5h,083h,045h,086h,0c7h,08bh,045h,0aeh	; c9a8  .w.Q......E...E.

; ----------------------------------------------------------------------
; DATOS dibujo_C9B8: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 69,
;   tiras 28)
;   0xc9b8..0xc9da  (34 bytes)
DATA_dibujo_C9B8:
	defb 002h,002h	; c9b8
	defb 002h,04dh,0a6h,05bh,0bdh,026h,0c6h,0abh,0e8h,055h,0abh,0f7h,09bh,057h,03ah,01eh	; c9ba  .M.[.&...U...W:.
	defb 07eh,0a9h,0fah,031h,07fh,028h,070h,039h,03ah,03fh,08ah,04fh,0f7h,0f5h,063h,0dbh	; c9ca  ~..1.(p9:?.O..c.

; ----------------------------------------------------------------------
; DATOS dibujo_C9DA: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 71,
;   tiras 29)
;   0xc9da..0xc9fc  (34 bytes)
DATA_dibujo_C9DA:
	defb 002h,002h	; c9da
	defb 002h,04dh,0a6h,05bh,0bdh,026h,0c6h,0abh,0e8h,055h,0abh,0f7h,09bh,057h,03ah,01ah	; c9dc  .M.[.&...U...W:.
	defb 07eh,0a9h,0fah,030h,07ch,028h,070h,020h,072h,031h,092h,061h,0f1h,061h,000h,000h	; c9ec  ~..0|(p r1.a.a..

; ----------------------------------------------------------------------
; DATOS dibujo_C9FC: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 65,
;   tiras 30)
;   0xc9fc..0xca1e  (34 bytes)
DATA_dibujo_C9FC:
	defb 002h,002h	; c9fc
	defb 02ah,015h,082h,059h,036h,05bh,0b6h,0ddh,0c0h,0cah,0d7h,057h,0bbh,0b6h,0bbh,0fdh	; c9fe  *..Y6[.....W....
	defb 0c3h,0d5h,0b3h,065h,0c2h,0c5h,080h,000h,06bh,054h,06bh,0b1h,0b8h,0a1h,0c0h,000h	; ca0e  ...e....kTk.....

; ----------------------------------------------------------------------
; DATOS dibujo_CA1E: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 70,
;   tiras 31)
;   0xca1e..0xca40  (34 bytes)
DATA_dibujo_CA1E:
	defb 002h,002h	; ca1e
	defb 0eah,07fh,0dbh,0b7h,0c5h,0aah,0dfh,06fh,0a0h,04eh,0adh,0dah,0fdh,0b6h,02eh,09ch	; ca20  .......o.N......
	defb 05fh,0b6h,07ah,096h,008h,094h,008h,000h,0aah,0b4h,04eh,0bfh,05eh,095h,00bh,000h	; ca30  _.z.......N.^...

; ----------------------------------------------------------------------
; DATOS dibujo_CA40: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 68,
;   tiras 32)
;   0xca40..0xca62  (34 bytes)
DATA_dibujo_CA40:
	defb 002h,002h	; ca40
	defb 0d5h,088h,02ah,0d5h,04ah,0adh,0abh,04fh,09fh,075h,0aah,0cfh,0d7h,0aeh,0c6h,0ebh	; ca42  ..*.J..O.u......
	defb 0a7h,077h,0b7h,051h,0a9h,0c0h,0c2h,002h,0c5h,083h,041h,082h,0c3h,081h,001h,080h	; ca52  .w.Q......A.....

; ----------------------------------------------------------------------
; DATOS dibujo_CA62: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 67,
;   tiras 33)
;   0xca62..0xca84  (34 bytes)
DATA_dibujo_CA62:
	defb 002h,002h	; ca62
	defb 02ah,015h,082h,059h,036h,05bh,0b6h,0ddh,0c0h,0cah,0d7h,057h,0bbh,0b6h,0bbh,0fdh	; ca64  *..Y6[.....W....
	defb 0c3h,0d5h,0b3h,065h,0c2h,0c5h,080h,000h,06bh,054h,06bh,0b1h,0b8h,0a1h,0c0h,000h	; ca74  ...e....kTk.....

; ----------------------------------------------------------------------
; DATOS dibujo_CA84: Trozo de pared, suelo o techo: 2 x 2 casillas (fijo 3,
;   objeto 0x28, cae 0x06, tiras 38)
;   0xca84..0xcaa6  (34 bytes)
DATA_dibujo_CA84:
	defb 002h,002h	; ca84
	defb 015h,02bh,05fh,02fh,05fh,03fh,057h,03fh,05eh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,0ffh	; ca86  .+_/_?W?^.......
	defb 057h,02bh,057h,02fh,01fh,02eh,055h,03ah,0ffh,0ffh,0ffh,0ffh,05fh,0afh,057h,02eh	; ca96  W+W/..U:...._.W.

; ----------------------------------------------------------------------
; DATOS dibujo_CAA6: Trozo de pared, suelo o techo: 4 x 2 casillas (fijo 45,
;   tiras 39)
;   0xcaa6..0xcae8  (66 bytes)
DATA_dibujo_CAA6:
	defb 004h,002h	; caa6
	defb 014h,02eh,05dh,02fh,05fh,03fh,05fh,02fh,00dh,0d6h,06fh,0ffh,0ffh,0ffh,0ffh,0ffh,055h,0afh,0d7h,0ffh,0ffh,0efh,0ffh,0ffh,056h,0fbh,0d5h,0bah,0ddh,0fbh,0fdh,0feh	; caa8  ..]/_?_/..o.....U.......V.......
	defb 01fh,02fh,05fh,02fh,057h,02ah,011h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,05dh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0efh,057h,000h,0fch,0feh,0ffh,0ffh,0feh,0f5h,0eah,000h	; cac8  ./_/W*........].......W.........

; ----------------------------------------------------------------------
; DATOS dibujo_CAE8: Trozo de pared, suelo o techo: 2 x 4 casillas (tiras 40)
;   0xcae8..0xcb2a  (66 bytes)
DATA_dibujo_CAE8:
	defb 002h,004h	; cae8
	defb 015h,02bh,05fh,02fh,05fh,03fh,057h,03fh,05eh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,0ffh	; caea  .+_/_?W?^.......
	defb 057h,02bh,057h,02fh,01fh,02fh,057h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cafa  W+W/./W?........
	defb 057h,02fh,05fh,02fh,05fh,02fh,057h,02fh,0ffh,0feh,0ffh,0feh,0ffh,0feh,0feh,0feh	; cb0a  W/_/_/W/........
	defb 017h,02fh,01fh,02bh,05fh,02ah,015h,000h,0ffh,0ffh,0fdh,0fah,0fdh,0fah,054h,000h	; cb1a  ./.+_*........T.

; ----------------------------------------------------------------------
; DATOS dibujo_CB2A: Trozo de pared, suelo o techo: 2 x 4 casillas (fijo 4,
;   tiras 15)
;   0xcb2a..0xcb6c  (66 bytes)
DATA_dibujo_CB2A:
	defb 002h,004h	; cb2a
	defb 014h,02eh,05dh,02fh,05bh,035h,05bh,025h,00dh,0d2h,045h,0aah,0f7h,0ffh,0ffh,0ffh	; cb2c  ..]/[5[%..E.....
	defb 00ah,025h,04ah,027h,057h,02ah,011h,06ah,0bfh,05fh,0bfh,0ffh,0ffh,0feh,05ch,0ach	; cb3c  .%J'W*.j._....\.
	defb 055h,02fh,05fh,07ah,07dh,06bh,07dh,07fh,054h,0ebh,055h,0bah,0d4h,0e8h,0f5h,0eah	; cb4c  U/_z}k}.T.U.....
	defb 07fh,07fh,07fh,07fh,07dh,02ah,005h,000h,0f5h,0fah,0ffh,0ffh,0feh,0f5h,06ah,000h	; cb5c  ....}*........j.

; ----------------------------------------------------------------------
; DATOS dibujo_CB6C: Trozo de pared, suelo o techo: 2 x 4 casillas (fijo 21,
;   tiras 16)
;   0xcb6c..0xcbae  (66 bytes)
DATA_dibujo_CB6C:
	defb 002h,004h	; cb6c
	defb 015h,029h,05ah,02fh,05fh,03fh,057h,03fh,04ah,055h,0beh,07dh,0feh,0fdh,0feh,0ffh	; cb6e  .)Z/_?W?JU.}....
	defb 055h,02bh,057h,02bh,01dh,02bh,055h,03ah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb7e  U+W+.+U:........
	defb 015h,02ah,05dh,02eh,057h,02fh,05fh,02fh,04dh,092h,047h,0abh,0d7h,0abh,057h,0efh	; cb8e  .*].W/_/M.G...W.
	defb 05fh,03fh,05fh,03fh,077h,02ah,015h,000h,0dfh,0eeh,0ffh,0feh,0feh,0feh,05ch,000h	; cb9e  _?_?w*........\.

; ----------------------------------------------------------------------
; DATOS dibujo_CBAE: Trozo de pared, suelo o techo: 2 x 4 casillas (fijo 15,
;   tiras 17)
;   0xcbae..0xcbf0  (66 bytes)
DATA_dibujo_CBAE:
	defb 002h,004h	; cbae
	defb 015h,02ah,055h,02bh,057h,03bh,057h,03fh,056h,0abh,057h,0fbh,0f4h,0fbh,0feh,0ffh	; cbb0  .*U+W;W?V.W.....
	defb 057h,02bh,057h,02fh,05eh,02ah,055h,03ah,0dfh,0efh,0d7h,0cfh,097h,02fh,05fh,0ffh	; cbc0  W+W/^*U:...../_.
	defb 055h,02ah,017h,02fh,05fh,02fh,057h,02fh,07fh,0beh,05fh,0beh,0ffh,0feh,0feh,0feh	; cbd0  U*./_/W/.._.....
	defb 017h,02fh,01fh,02bh,05fh,02ah,015h,000h,0ffh,0ffh,0fdh,0fah,0fdh,0fah,054h,000h	; cbe0  ./.+_*........T.

; ----------------------------------------------------------------------
; DATOS dibujo_CBF0: Trozo de pared, suelo o techo: 2 x 4 casillas (tiras 18)
;   0xcbf0..0xcc32  (66 bytes)
DATA_dibujo_CBF0:
	defb 002h,004h	; cbf0
	defb 015h,02bh,05fh,02fh,05fh,03fh,057h,03fh,05eh,0ffh,0ffh,0ffh,0feh,0ffh,0feh,0ffh	; cbf2  .+_/_?W?^.......
	defb 057h,02bh,057h,06fh,04fh,02fh,057h,03fh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0ffh	; cc02  W+WoO/W?........
	defb 057h,02fh,05fh,02fh,05dh,02ah,055h,02ah,0ffh,0feh,0ffh,0ffh,0dfh,0efh,0dfh,0efh	; cc12  W/_/]*U*........
	defb 055h,06ah,05dh,028h,05dh,02ah,014h,000h,05fh,0afh,05dh,0bah,0fdh,0fah,054h,000h	; cc22  Uj](]*.._.]...T.

; ----------------------------------------------------------------------
; DATOS rayo_de_pie_dibujo: Un trozo del rayo de pie: 1 x 1 casillas
;   0xcc32..0xcc3c  (10 bytes)
DATA_rayo_de_pie_dibujo:
	defb 001h,001h	; cc32
	defb 008h,010h,020h,010h,008h,008h,010h,010h	; cc34  .. .....

; ----------------------------------------------------------------------
; DATOS ascensor_dibujo: El sprite del ascensor, con su tamano delante
;   0xcc3c..0xcc5e  (34 bytes)
DATA_ascensor_dibujo:
	defb 002h,002h	; cc3c
	defb 07fh,0aah,0d7h,06bh,057h,02ah,01dh,047h,0feh,0afh,0ffh,0feh,0feh,0fch,058h,0e2h,0ffh,040h,00bh,045h,0ffh,041h,003h,001h,0ffh,0a2h,0d0h,0a2h,0ffh,082h,0c0h,080h	; cc3e  ...kW*.G......X..@.E.A..........

; ----------------------------------------------------------------------
; DATOS dardo_derecha: El dardo hacia la derecha: tamano (lo lee 0xA0B3) y 16
;   bytes
;   0xcc5e..0xcc70  (18 bytes)
DATA_dardo_derecha:
	defb 002h,001h	; cc5e
	defb 000h,000h,000h,0e0h,03fh,0e0h,000h,000h,000h,000h,000h,002h,0ffh,002h,000h,000h	; cc60  ....?...........

; ----------------------------------------------------------------------
; DATOS dardo_abajo: El dardo hacia abajo
;   0xcc70..0xcc82  (18 bytes)
DATA_dardo_abajo:
	defb 001h,002h	; cc70
	defb 014h,014h,01ch,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,01ch,008h	; cc72  ................

; ----------------------------------------------------------------------
; DATOS dardo_izquierda: El dardo hacia la izquierda
;   0xcc82..0xcc94  (18 bytes)
DATA_dardo_izquierda:
	defb 002h,001h	; cc82
	defb 000h,000h,000h,040h,0ffh,040h,000h,000h,000h,000h,000h,007h,0fch,007h,000h,000h	; cc84  ...@.@..........

; ----------------------------------------------------------------------
; DATOS llama_1: La llama de las velas: 1 x 1 casillas (llama 1)
;   0xcc94..0xcc9e  (10 bytes)
DATA_llama_1:
	defb 001h,001h	; cc94
	defb 010h,010h,014h,028h,018h,028h,010h,010h	; cc96  ...(.(..

; ----------------------------------------------------------------------
; DATOS llama_2: La llama de las velas: 1 x 1 casillas (llama 2)
;   0xcc9e..0xcca8  (10 bytes)
DATA_llama_2:
	defb 001h,001h	; cc9e
	defb 020h,020h,028h,010h,030h,010h,008h,010h	; cca0    (.0...

; ----------------------------------------------------------------------
; DATOS llama_3: La llama de las velas: 1 x 1 casillas (llama 3)
;   0xcca8..0xccb2  (10 bytes)
DATA_llama_3:
	defb 001h,001h	; cca8
	defb 000h,008h,010h,028h,018h,008h,010h,000h	; ccaa  ...(....

; ----------------------------------------------------------------------
; DATOS llama_4: La llama de las velas: 1 x 1 casillas (llama 4)
;   0xccb2..0xccbc  (10 bytes)
DATA_llama_4:
	defb 001h,001h	; ccb2
	defb 010h,000h,018h,008h,010h,028h,010h,010h	; ccb4  .....(..

; ----------------------------------------------------------------------
; DATOS fuego_1: El fuego grande: 2 x 2 casillas (fuego 1)
;   0xccbc..0xccde  (34 bytes)
DATA_fuego_1:
	defb 002h,002h	; ccbc
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ccbe  ................
	defb 000h,000h,080h,0a0h,0a4h,0a5h,0ffh,0feh,000h,000h,021h,021h,029h,0a9h,0ffh,07fh	; ccce  ..........!!)...

; ----------------------------------------------------------------------
; DATOS fuego_2: El fuego grande: 2 x 2 casillas (fuego 2)
;   0xccde..0xcd00  (34 bytes)
DATA_fuego_2:
	defb 002h,002h	; ccde
	defb 000h,000h,000h,000h,000h,008h,010h,020h,000h,000h,000h,000h,000h,010h,008h,004h	; cce0  ....... ........
	defb 044h,0c8h,070h,030h,01ch,00dh,007h,002h,002h,013h,08eh,04ch,038h,0b0h,0e0h,040h	; ccf0  D.p0.......L8..@

; ----------------------------------------------------------------------
; DATOS fuego_3: El fuego grande: 2 x 2 casillas (fuego 3)
;   0xcd00..0xcd22  (34 bytes)
DATA_fuego_3:
	defb 002h,002h	; cd00
	defb 000h,000h,000h,003h,002h,003h,003h,003h,000h,000h,000h,0c0h,0c0h,0c0h,040h,0c0h	; cd02  ..............@.
	defb 002h,002h,002h,003h,003h,002h,003h,002h,040h,0c0h,040h,040h,0c0h,0c0h,0c0h,040h	; cd12  ........@.@@...@

; ----------------------------------------------------------------------
; DATOS fuego_4: El fuego grande: 2 x 2 casillas (fuego 4)
;   0xcd22..0xcd44  (34 bytes)
DATA_fuego_4:
	defb 002h,002h	; cd22
	defb 000h,000h,000h,000h,000h,008h,010h,020h,000h,000h,000h,000h,000h,010h,008h,004h	; cd24  ....... ........
	defb 044h,0c8h,070h,030h,01ch,00dh,007h,002h,002h,013h,08eh,04ch,038h,0b0h,0e0h,040h	; cd34  D.p0.......L8..@

; ----------------------------------------------------------------------
; DATOS retrato: El retrato de Dracula: 7 x 7 casillas (fijo 22)
;   0xcd44..0xcece  (394 bytes)
DATA_retrato:
	defb 007h,007h	; cd44
	defb 0aeh,055h,0abh,0dah,0a5h,069h,056h,037h	; cd46  .U...iV7
	defb 000h,0bfh,050h,0d7h,037h,0f7h,0f0h,07fh	; cd4e  ..P.7...
	defb 000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh	; cd56  ........
	defb 000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh	; cd5e  ........
	defb 000h,0ffh,000h,0ffh,0fah,055h,000h,0ffh	; cd66  .....U..
	defb 000h,0fdh,00ah,0cbh,0ach,04fh,00fh,0feh	; cd6e  .....O..
	defb 075h,0aah,0d5h,05bh,0a5h,096h,06ah,0ech	; cd76  u..[..j.
	defb 04fh,07fh,041h,055h,059h,055h,059h,055h	; cd7e  O.AUYUYU
	defb 000h,000h,000h,000h,001h,002h,004h,009h	; cd86  ........
	defb 002h,00fh,032h,055h,0aah,055h,0bfh,07fh	; cd8e  ..2U.U..
	defb 000h,0f0h,02ch,056h,0e9h,0f1h,0e2h,0cdh	; cd96  ..,V....
	defb 000h,000h,000h,000h,000h,080h,0c0h,060h	; cd9e  .......`
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cda6  ........
	defb 0f2h,0feh,082h,0aah,0b2h,0aah,0b2h,0aah	; cdae  ........
	defb 059h,055h,059h,055h,059h,055h,059h,055h	; cdb6  YUYUYUYU
	defb 00ah,009h,00bh,011h,01ch,01bh,01ch,01ch	; cdbe  ........
	defb 0ffh,0ffh,0ffh,0f3h,078h,080h,000h,000h	; cdc6  ....x...
	defb 0deh,0bfh,0ffh,0bfh,03fh,01dh,018h,004h	; cdce  ....?...
	defb 0a0h,0d0h,0f8h,0d0h,0b8h,050h,028h,058h	; cdd6  .....P(X
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cdde  ........
	defb 0b2h,0aah,0b2h,0aah,0b2h,0aah,0b2h,0aah	; cde6  ........
	defb 059h,055h,059h,055h,059h,055h,059h,055h	; cdee  YUYUYUYU
	defb 01ch,01ch,028h,02ah,021h,013h,009h,008h	; cdf6  ..(*!...
	defb 000h,000h,000h,003h,0e4h,043h,080h,000h	; cdfe  .....C..
	defb 002h,015h,0e3h,010h,0a0h,0c0h,000h,002h	; ce06  ........
	defb 0e9h,0fbh,0ffh,0feh,01dh,02ah,055h,0eah	; ce0e  .....*U.
	defb 000h,080h,080h,0c0h,0c0h,0c0h,080h,080h	; ce16  ........
	defb 0b2h,0aah,0b2h,0aah,0b2h,0aah,0b2h,0aah	; ce1e  ........
	defb 059h,055h,059h,055h,059h,055h,059h,055h	; ce26  YUYUYUYU
	defb 008h,004h,004h,002h,006h,01eh,00bh,015h	; ce2e  ........
	defb 000h,042h,046h,038h,003h,03dh,051h,010h	; ce36  .BF8.=Q.
	defb 005h,02bh,013h,086h,04fh,08fh,017h,01bh	; ce3e  .+..O...
	defb 0ddh,0beh,07dh,0fah,0fdh,0fah,0fdh,0fbh	; ce46  ..}.....
	defb 080h,080h,080h,000h,000h,000h,000h,000h	; ce4e  ........
	defb 0b2h,0aah,0b2h,0aah,0b2h,0aah,0b2h,0aah	; ce56  ........
	defb 059h,055h,059h,055h,041h,07fh,04fh,037h	; ce5e  YUYUA.O7
	defb 01ah,015h,00ah,00dh,006h,001h,000h,000h	; ce66  ........
	defb 080h,040h,0c0h,060h,0b1h,05eh,0a8h,0d1h	; ce6e  .@.`.^..
	defb 017h,01bh,037h,06bh,0d7h,06bh,0d5h,0aah	; ce76  ..7k.k..
	defb 0f5h,0eah,0d5h,0efh,0dfh,0ffh,07eh,0fdh	; ce7e  ......~.
	defb 080h,080h,0c0h,0e0h,0f0h,070h,0b8h,054h	; ce86  .....p.T
	defb 0b2h,0aah,0b2h,0aah,082h,0feh,0f2h,0ech	; ce8e  ........
	defb 056h,06dh,0b3h,0cah,0b5h,056h,0abh,05ch	; ce96  Vm...V.\
	defb 000h,0ffh,0e0h,06fh,0afh,0afh,060h,0ffh	; ce9e  ...o..`.
	defb 000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh	; cea6  ........
	defb 000h,0ffh,000h,0ffh,0ffh,0ffh,000h,0ffh	; ceae  ........
	defb 000h,0ffh,000h,0ffh,0fdh,0aah,000h,0ffh	; ceb6  ........
	defb 000h,0ffh,007h,0e6h,055h,0a5h,006h,0ffh	; cebe  ....U...
	defb 06ah,0b6h,0cdh,053h,0adh,06ah,0d5h,03ah	; cec6  j..S.j.:

; ----------------------------------------------------------------------
; DATOS estallido: Los cuatro dibujos del estallido: 0x901D usa su primera
;   casilla para los muros y 0xA921 los enteros para el conde
;   0xcece..0xcf56  (136 bytes)
DATA_estallido:
	defb 001h,001h	; cece
	defb 004h,00eh,01fh,00eh,044h,0e0h,040h,000h,000h,004h,00eh,01fh,00eh,024h,070h,020h,002h,027h,072h,0f8h,072h,027h,002h,000h,000h,000h,000h,004h,00eh,01fh,00eh,004h	; ced0  ....D.@......$p .'r.r'..........
	defb 001h,001h	; cef0
	defb 000h,004h,00eh,004h,000h,040h,000h,000h,000h,040h,004h,00eh,004h,000h,020h,000h,000h,002h,020h,070h,020h,002h,000h,000h,000h,000h,008h,000h,004h,04eh,004h,000h	; cef2  .....@...@.... ... p ........N..
	defb 001h,001h	; cf12
	defb 000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,000h,000h,010h,000h,080h,000h,000h,008h,000h,000h	; cf14  ................... ............
	defb 001h,001h	; cf34
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf36  ................................

; ----------------------------------------------------------------------
; DATOS estallido_sobra: Cuarenta bytes detras del estallido que no usa
;   ninguna instruccion
;   0xcf56..0xcf7e  (40 bytes)
DATA_estallido_sobra:
	defb 001h,001h,002h,008h,040h,012h,087h,022h	; cf56  ....@.."
	defb 070h,024h,001h,001h,008h,020h,084h,00eh	; cf5e  p$... ..
	defb 024h,070h,024h,011h,001h,001h,010h,004h	; cf66  $p$.....
	defb 04eh,0e4h,050h,004h,002h,027h,001h,001h	; cf6e  N.P..'..
	defb 009h,040h,002h,088h,020h,002h,027h,072h	; cf76  .@.. .'r

; ----------------------------------------------------------------------
; DATOS estaca: La estaca (clase 0x0D): 2 x 2 casillas (objeto 0x2C)
;   0xcf7e..0xcfa0  (34 bytes)
DATA_estaca:
	defb 002h,002h	; cf7e
	defb 000h,000h,000h,000h,000h,001h,003h,003h,000h,010h,028h,074h,0e8h,0d0h,0e0h,040h	; cf80  ..........(t...@
	defb 007h,00eh,01ch,018h,020h,040h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; cf90  .... @..........

; ----------------------------------------------------------------------
; DATOS martillo: El martillo (clase 0x0C): 2 x 2 casillas (objeto 0x2E)
;   0xcfa0..0xcfc2  (34 bytes)
DATA_martillo:
	defb 002h,002h	; cfa0
	defb 003h,002h,000h,03fh,03fh,03fh,03fh,035h,000h,080h,000h,0f8h,0f8h,0d0h,0e8h,050h	; cfa2  ...????5.......P
	defb 000h,003h,003h,003h,003h,003h,003h,003h,000h,080h,000h,080h,000h,080h,000h,080h	; cfb2  ................

; ----------------------------------------------------------------------
; DATOS gargola_1: Gargola: 4 x 5 casillas (fijo 24)
;   0xcfc2..0xd064  (162 bytes)
DATA_gargola_1:
	defb 004h,005h	; cfc2
	defb 000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h,000h,000h,000h,080h,0a0h,000h,000h,007h,00ah,015h,01fh,037h,02fh,000h,000h,080h,060h,0fch,0feh,001h,080h	; cfc4  ......................7/...`....
	defb 005h,003h,00fh,01ah,017h,03bh,037h,03dh,050h,0f8h,074h,0f9h,07dh,0fdh,0bah,0bbh,05fh,0ech,0bch,078h,0b9h,0fbh,0f5h,0efh,078h,000h,060h,0b0h,050h,0e8h,078h,0e8h	; cfe4  .....;7=P.t.}..._..x....x.`.P.x.
	defb 018h,028h,028h,020h,000h,001h,007h,007h,09ah,087h,00eh,005h,08fh,057h,0abh,05dh,0edh,0dfh,0f5h,0edh,0f1h,080h,0e4h,08eh,0dch,0fch,07ch,06ch,02ch,00ch,006h,006h	; d004  .(( .........W.]..........|l,...
	defb 04ch,038h,0e8h,008h,004h,001h,001h,003h,0bbh,037h,02eh,077h,06fh,0dfh,0bch,070h,0beh,07fh,0ebh,0d5h,0a0h,000h,000h,001h,002h,000h,000h,080h,080h,0c0h,064h,0f8h	; d024  L8.......7.wo..p..............d.
	defb 003h,007h,006h,007h,002h,003h,003h,000h,0b8h,070h,0e0h,072h,0ffh,07dh,0afh,0fch,002h,000h,054h,0bfh,0ffh,0f0h,000h,000h,030h,01ch,000h,080h,0e0h,070h,008h,004h	; d044  .........p.r.}....T.....0....p..

; ----------------------------------------------------------------------
; DATOS gargola_2: Gargola: 4 x 5 casillas (fijo 20)
;   0xd064..0xd106  (162 bytes)
DATA_gargola_2:
	defb 004h,005h	; d064
	defb 000h,000h,001h,006h,03fh,07fh,080h,001h,000h,000h,0e0h,050h,0a8h,0f8h,0ech,0f4h,000h,000h,000h,000h,000h,000h,001h,005h,000h,000h,000h,000h,000h,000h,080h,040h	; d066  ....?......P...................@
	defb 01eh,000h,006h,00dh,00ah,017h,01eh,017h,0fah,037h,03dh,01eh,09dh,0dfh,0afh,0f7h,00ah,01fh,02eh,09fh,0beh,0bfh,05dh,0ddh,0a0h,0c0h,0f0h,058h,0e8h,0dch,0ech,0bch	; d086  .........7=...........]....X....
	defb 03bh,03fh,03eh,036h,034h,030h,060h,060h,0b7h,0fbh,0afh,0b7h,08fh,001h,027h,071h,059h,0e1h,070h,0a0h,0f1h,0eah,0d5h,0bah,018h,014h,014h,004h,000h,080h,0e0h,0e0h	; d0a6  ;?>640``......'qY.p.............
	defb 040h,000h,000h,001h,001h,003h,026h,01fh,07dh,0feh,0d7h,0abh,005h,000h,000h,080h,0ddh,0ech,074h,0eeh,0f6h,0fbh,03dh,00eh,032h,01ch,017h,010h,020h,080h,080h,0c0h	; d0c6  @.....&.}.........t...=.2... ...
	defb 00ch,038h,000h,001h,007h,00eh,010h,020h,040h,000h,02ah,0fdh,0ffh,00fh,000h,000h,01dh,00eh,007h,04eh,0ffh,0beh,0f5h,03fh,0c0h,0e0h,060h,0e0h,040h,0c0h,0c0h,000h	; d0e6  .8..... @.*........N...?..`.@...

; ----------------------------------------------------------------------
; DATOS cerradura_de_pieza: El hueco de la pieza (clase 0x10): 2 x 2 casillas
;   (objeto 0x22)
;   0xd106..0xd128  (34 bytes)
DATA_cerradura_de_pieza:
	defb 002h,002h	; d106
	defb 0ffh,0feh,0f8h,0e0h,0c1h,082h,0cch,030h,0ffh,07fh,03fh,07fh,0ffh,07fh,03fh,009h	; d108  .......0..?...?.
	defb 000h,080h,080h,0c1h,0e0h,0f0h,0fch,0ffh,010h,022h,0c1h,002h,0c5h,043h,047h,09fh	; d118  ........."...CG.

; ----------------------------------------------------------------------
; DATOS ladrillo_suelto: El ladrillo que hace de llave (clase 4): 2 x 2
;   casillas (objeto 0x2A)
;   0xd128..0xd14a  (34 bytes)
DATA_ladrillo_suelto:
	defb 002h,002h	; d128
	defb 000h,000h,001h,003h,007h,00fh,01eh,03dh,040h,0e0h,0f0h,058h,0bch,05ch,0f4h,0ech	; d12a  .......=@..X.\..
	defb 05fh,06fh,057h,02ah,017h,00ah,007h,002h,0d4h,0a8h,050h,0a0h,040h,080h,000h,000h	; d13a  _oW*......P.@...

; ----------------------------------------------------------------------
; DATOS hueco_del_ladrillo: Su hueco (clase 8): 2 x 2 casillas (objeto 0x30)
;   0xd14a..0xd16c  (34 bytes)
DATA_hueco_del_ladrillo:
	defb 002h,002h	; d14a
	defb 0ffh,0ffh,0feh,0fch,0f8h,0f0h,0e1h,0c2h,0bfh,01fh,00fh,0a7h,043h,0a3h,00bh,013h	; d14c  ............C...
	defb 0a0h,090h,0a8h,0d5h,0e8h,0f5h,0f8h,0fdh,02bh,057h,0afh,05fh,0bfh,07fh,0ffh,0ffh	; d15c  ........+W._....

; ----------------------------------------------------------------------
; DATOS letras: El juego de letras, desde el espacio (0x20) hasta la Z y seis
;   mas. La base es 0xD06C: 0x8639
;   0xd16c..0xd344  (472 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d16c  ........
	defb 000h,010h,010h,010h,010h,000h,010h,000h	; d174  ........
	defb 000h,024h,024h,000h,000h,000h,000h,000h	; d17c  .$$.....
	defb 000h,024h,07eh,024h,024h,07eh,024h,000h	; d184  .$~$$~$.
	defb 000h,008h,03eh,028h,03eh,00ah,03eh,008h	; d18c  ..>(>.>.
	defb 000h,062h,064h,008h,010h,026h,046h,000h	; d194  .bd..&F.
	defb 000h,010h,028h,010h,02ah,044h,03ah,000h	; d19c  ..(.*D:.
	defb 000h,008h,010h,000h,000h,000h,000h,000h	; d1a4  ........
	defb 000h,004h,008h,008h,008h,008h,004h,000h	; d1ac  ........
	defb 000h,020h,010h,010h,010h,010h,020h,000h	; d1b4  . .... .
	defb 000h,000h,014h,008h,03eh,008h,014h,000h	; d1bc  ....>...
	defb 000h,000h,008h,008h,03eh,008h,008h,000h	; d1c4  ....>...
	defb 000h,000h,000h,000h,000h,008h,008h,010h	; d1cc  ........
	defb 000h,000h,000h,07eh,07eh,000h,000h,000h	; d1d4  ...~~...
	defb 000h,000h,000h,000h,000h,018h,018h,000h	; d1dc  ........
	defb 000h,000h,002h,004h,008h,010h,020h,000h	; d1e4  ...... .
	defb 000h,034h,066h,06ah,072h,062h,034h,000h	; d1ec  .4fjrb4.
	defb 000h,018h,020h,048h,008h,018h,03ch,000h	; d1f4  .. H..<.
	defb 000h,02ch,046h,004h,018h,032h,07eh,000h	; d1fc  .,F..2~.
	defb 000h,07eh,004h,018h,006h,046h,02ch,000h	; d204  .~...F,.
	defb 000h,00ch,014h,024h,04ch,06eh,00ch,000h	; d20c  ...$Ln..
	defb 000h,07eh,060h,07ch,006h,046h,02ch,000h	; d214  .~`|.F,.
	defb 000h,03ch,040h,07ch,04eh,046h,034h,000h	; d21c  .<@|NF4.
	defb 000h,06eh,046h,00ch,018h,010h,038h,000h	; d224  .nF...8.
	defb 000h,02ch,046h,03ch,046h,046h,02ch,000h	; d22c  .,F<FF,.
	defb 000h,03ch,04eh,046h,02eh,002h,03ch,000h	; d234  .<NF..<.
	defb 000h,000h,000h,010h,000h,000h,010h,000h	; d23c  ........
	defb 000h,000h,010h,000h,000h,010h,010h,020h	; d244  ....... 
	defb 000h,000h,004h,008h,010h,008h,004h,000h	; d24c  ........
	defb 000h,000h,000h,03eh,000h,03eh,000h,000h	; d254  ...>.>..
	defb 000h,000h,010h,008h,004h,008h,010h,000h	; d25c  ........
	defb 000h,03ch,042h,004h,008h,000h,008h,000h	; d264  .<B.....
	defb 000h,03ch,04ah,056h,05eh,040h,03ch,000h	; d26c  .<JV^@<.
	defb 000h,038h,022h,066h,05eh,062h,062h,000h	; d274  .8"f^bb.
	defb 000h,05ch,042h,06ch,062h,062h,07ch,000h	; d27c  .\Blbb|.
	defb 000h,01ch,042h,060h,060h,052h,03ch,000h	; d284  ..B``R<.
	defb 000h,058h,044h,062h,066h,064h,068h,000h	; d28c  .XDbfdh.
	defb 000h,06eh,070h,06ch,060h,060h,05eh,000h	; d294  .npl``^.
	defb 000h,05eh,04eh,040h,06ch,060h,060h,000h	; d29c  .^N@l``.
	defb 000h,01ch,042h,060h,06eh,066h,03ch,000h	; d2a4  ..B`nf<.
	defb 000h,046h,046h,03ch,062h,062h,062h,000h	; d2ac  .FF<bbb.
	defb 000h,03ch,008h,010h,018h,018h,03ch,000h	; d2b4  .<....<.
	defb 000h,006h,006h,006h,042h,062h,038h,000h	; d2bc  ....Bb8.
	defb 000h,044h,048h,070h,048h,064h,066h,000h	; d2c4  .DHpHdf.
	defb 000h,060h,060h,030h,020h,066h,07eh,000h	; d2cc  .``0 f~.
	defb 000h,036h,04ah,02ah,022h,062h,066h,000h	; d2d4  .6J*"bf.
	defb 000h,046h,066h,052h,06ah,066h,062h,000h	; d2dc  .FfRjfb.
	defb 000h,02ch,066h,042h,062h,076h,03ch,000h	; d2e4  .,fBbv<.
	defb 000h,06ch,046h,04eh,03ch,040h,060h,000h	; d2ec  .lFN<@`.
	defb 000h,02ch,066h,042h,062h,074h,03ah,000h	; d2f4  .,fBbt:.
	defb 000h,06ch,062h,022h,03ch,024h,063h,000h	; d2fc  .lb"<$c.
	defb 000h,03ch,060h,02ch,006h,04eh,03ch,000h	; d304  .<`,.N<.
	defb 000h,03eh,0c0h,010h,010h,018h,038h,000h	; d30c  .>....8.
	defb 000h,042h,062h,046h,066h,076h,034h,000h	; d314  .BbFfv4.
	defb 000h,062h,062h,046h,02ch,02ch,010h,000h	; d31c  .bbF,,..
	defb 000h,066h,066h,062h,042h,04ah,024h,000h	; d324  .ffbBJ$.
	defb 000h,062h,064h,018h,018h,026h,046h,000h	; d32c  .bd..&F.
	defb 000h,0e2h,066h,034h,008h,018h,018h,000h	; d334  ..f4....
	defb 000h,07eh,044h,018h,030h,022h,07eh,000h	; d33c  .~D.0"~.

; ----------------------------------------------------------------------
; DATOS marco_1: Pieza del marcador: 2 x 2 casillas (marco 1)
;   0xd344..0xd366  (34 bytes)
DATA_marco_1:
	defb 002h,002h	; d344
	defb 000h,07fh,07fh,075h,06eh,07eh,06dh,077h,000h,0beh,0dfh,01fh,00fh,007h,001h,080h	; d346  ...un~mw........
	defb 063h,060h,040h,060h,040h,060h,060h,060h,080h,0c0h,040h,040h,020h,007h,003h,006h	; d356  c`@`@```..@@ ...

; ----------------------------------------------------------------------
; DATOS marco_2: Pieza del marcador: 2 x 2 casillas (marco 2)
;   0xd366..0xd388  (34 bytes)
DATA_marco_2:
	defb 002h,002h	; d366
	defb 000h,060h,020h,040h,060h,060h,030h,070h,016h,037h,037h,078h,0bfh,07fh,0bfh,05fh	; d368  .` @``0p.77x..._
	defb 038h,05eh,03fh,05fh,067h,079h,07eh,000h,00dh,010h,000h,0c0h,0f0h,0fbh,0fdh,000h	; d378  8^?_gy~.........

; ----------------------------------------------------------------------
; DATOS marco_3: Pieza del marcador: 2 x 2 casillas (marco 3)
;   0xd388..0xd3aa  (34 bytes)
DATA_marco_3:
	defb 002h,002h	; d388
	defb 068h,0ech,0ech,01eh,0fdh,0feh,0fdh,0fah,000h,006h,004h,002h,006h,006h,00ch,00eh	; d38a  h...............
	defb 0b0h,008h,000h,003h,00fh,0dfh,0bfh,000h,01ch,07ah,0fch,0fah,0e6h,09eh,07eh,000h	; d39a  .........z....~.

; ----------------------------------------------------------------------
; DATOS marco_4: Pieza del marcador: 2 x 2 casillas (marco 4)
;   0xd3aa..0xd3cc  (34 bytes)
DATA_marco_4:
	defb 002h,002h	; d3aa
	defb 000h,07dh,0fbh,0f8h,0f0h,0e0h,080h,001h,000h,0feh,0feh,0aeh,076h,07eh,0b6h,0eeh	; d3ac  .}..........v~..
	defb 001h,003h,002h,002h,004h,0e0h,0c0h,060h,0c6h,006h,002h,006h,002h,006h,006h,006h	; d3bc  .......`........

; ----------------------------------------------------------------------
; DATOS marco_5: Pieza del marcador: 2 x 2 casillas (marco 5)
;   0xd3cc..0xd3ee  (34 bytes)
DATA_marco_5:
	defb 002h,002h	; d3cc
	defb 000h,0ffh,0feh,080h,0c1h,0f9h,0fbh,0f7h,000h,06ah,0ffh,0feh,0fch,0f8h,0f8h,0f0h	; d3ce  .........j......
	defb 06fh,01fh,01fh,03fh,07fh,0ffh,06ah,000h,0e8h,0d4h,0aeh,0bfh,01eh,06fh,0efh,000h	; d3de  o..?..j......o..

; ----------------------------------------------------------------------
; DATOS marco_6: Pieza del marcador: 2 x 2 casillas (marco 6)
;   0xd3ee..0xd410  (34 bytes)
DATA_marco_6:
	defb 002h,002h	; d3ee
	defb 000h,0ffh,0ffh,000h,055h,07dh,03bh,017h,000h,0ffh,0ffh,000h,0d7h,0fbh,0f9h,0f0h	; d3f0  ....U};.........
	defb 00fh,00fh,01fh,035h,080h,0ffh,0ffh,000h,0e8h,0ech,0deh,0aah,000h,0ffh,0ffh,000h	; d400  ...5............

; ----------------------------------------------------------------------
; DATOS marco_7: Pieza del marcador: 2 x 2 casillas (marco 7)
;   0xd410..0xd432  (34 bytes)
DATA_marco_7:
	defb 002h,002h	; d410
	defb 020h,040h,060h,030h,07ch,03eh,07fh,03fh,000h,006h,01ch,07eh,0bch,07eh,0bch,0dah	; d412   @`0|>.?...~.~..
	defb 05fh,06fh,063h,05dh,03ah,07dh,03ch,070h,0e6h,0f8h,0feh,0fch,07eh,09ch,006h,004h	; d422  _oc]:}<p....~...

; ----------------------------------------------------------------------
; DATOS marco_8: Pieza del marcador: 2 x 2 casillas (marco 8)
;   0xd432..0xd454  (34 bytes)
DATA_marco_8:
	defb 002h,002h	; d432
	defb 040h,028h,02eh,06eh,02dh,063h,027h,067h,006h,006h,036h,0e6h,0f6h,0e4h,0f6h,0f4h	; d434  @(.n-c'g..6.....
	defb 06fh,06fh,067h,06fh,06eh,06ch,068h,060h,0c6h,0a4h,072h,064h,0f6h,064h,036h,016h	; d444  oogonlh`..rd.d6.

; ----------------------------------------------------------------------
; DATOS barra_fuerza: Un trozo de la barra de la fuerza: 1 x 1 casillas
;   0xd454..0xd45e  (10 bytes)
DATA_barra_fuerza:
	defb 001h,001h	; d454
	defb 000h,000h,007h,0deh,0bdh,070h,000h,000h	; d456  .....p..

; ----------------------------------------------------------------------
; DATOS libre_D45E: Veinticuatro ceros
;   0xd45e..0xd476  (24 bytes)
DATA_libre_D45E:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d45e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d46e  ........

; ----------------------------------------------------------------------
; DATOS marcador_lista: Las 40 piezas del marcador: X en pixeles, altura mas
;   0x50 y numero de pieza
;   0xd476..0xd4ee  (120 bytes)
DATA_marcador_lista:
	defb 000h,080h,001h	; d476
	defb 000h,070h,007h	; d479
	defb 000h,060h,008h	; d47c
	defb 000h,050h,002h	; d47f
	defb 010h,050h,005h	; d482
	defb 020h,050h,006h	; d485
	defb 030h,050h,003h	; d488
	defb 030h,060h,008h	; d48b
	defb 030h,070h,007h	; d48e
	defb 030h,080h,004h	; d491
	defb 020h,080h,006h	; d494
	defb 010h,080h,005h	; d497
	defb 040h,078h,006h	; d49a
	defb 050h,078h,005h	; d49d
	defb 060h,078h,006h	; d4a0
	defb 070h,078h,005h	; d4a3
	defb 080h,078h,006h	; d4a6
	defb 090h,078h,005h	; d4a9
	defb 0a0h,078h,006h	; d4ac
	defb 040h,058h,005h	; d4af
	defb 050h,058h,006h	; d4b2
	defb 060h,058h,005h	; d4b5
	defb 070h,058h,006h	; d4b8
	defb 080h,058h,005h	; d4bb
	defb 090h,058h,006h	; d4be
	defb 0a0h,058h,005h	; d4c1
	defb 0b0h,050h,002h	; d4c4
	defb 0c0h,050h,006h	; d4c7
	defb 0d0h,050h,005h	; d4ca
	defb 0e0h,050h,006h	; d4cd
	defb 0f0h,050h,003h	; d4d0
	defb 0f0h,060h,008h	; d4d3
	defb 0f0h,070h,007h	; d4d6
	defb 0f0h,080h,004h	; d4d9
	defb 0e0h,080h,006h	; d4dc
	defb 0d0h,080h,005h	; d4df
	defb 0c0h,080h,006h	; d4e2
	defb 0b0h,080h,001h	; d4e5
	defb 0b0h,070h,007h	; d4e8
	defb 0b0h,060h,008h	; d4eb

; ----------------------------------------------------------------------
; DATOS tonada_sin_uso: 66 parejas (duracion, nota) acabadas en 0xFF. Las
;   duraciones son 2, 4 y 8, y las notas, de -10 a 14, solo caen en la escala
;   mayor (0 2 4 5 7 9 11 de cada doce). Ninguna instruccion las lee
;   0xd4ee..0xd573  (133 bytes)
DATA_tonada_sin_uso:
	defb 008h,0f6h,008h,007h,008h,007h,004h,007h,008h,009h,008h,00bh,008h,00ch,008h,009h	; d4ee  ................
	defb 004h,007h,004h,007h,008h,00ch,008h,00bh,008h,009h,008h,007h,004h,009h,004h,007h	; d4fe  ................
	defb 008h,005h,008h,007h,008h,005h,008h,004h,004h,002h,004h,002h,008h,002h,008h,004h	; d50e  ................
	defb 008h,005h,008h,002h,004h,004h,004h,004h,008h,009h,008h,00bh,008h,00ch,008h,009h	; d51e  ................
	defb 004h,00bh,004h,00bh,004h,00eh,008h,00bh,008h,00ch,004h,009h,004h,009h,008h,00bh	; d52e  ................
	defb 008h,00ch,008h,00eh,008h,00ch,002h,00bh,004h,009h,008h,009h,008h,007h,004h,005h	; d53e  ................
	defb 004h,002h,004h,007h,008h,007h,008h,005h,004h,004h,004h,000h,008h,002h,008h,004h	; d54e  ................
	defb 008h,005h,008h,009h,004h,007h,004h,00ch,008h,00ch,008h,00bh,008h,009h,008h,00bh	; d55e  ................
	defb 004h,00ch,004h,00ch,0ffh	; d56e

; ----------------------------------------------------------------------
; DATOS libre_D573: Ceros
;   0xd573..0xd5cc  (89 bytes)
DATA_libre_D573:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d573  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d583  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d593  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; d5c3  .........

; ----------------------------------------------------------------------
; DATOS corazon: El corazon de Dracula, desde el decimo acierto del combate
;   0xd5cc..0xd5ee  (34 bytes)
DATA_corazon:
	defb 002h,002h	; d5cc
	defb 000h,01ch,03eh,07fh,07fh,07fh,07fh,03fh,000h,070h,0f8h,0fch,0fch,0fch,0fch,0f8h,03fh,01fh,01fh,00fh,007h,003h,001h,000h,0f8h,0f0h,0f0h,0e0h,0c0h,080h,000h,000h	; d5ce  ..>....?.p......?...............

; ----------------------------------------------------------------------
; DATOS marca_dibujo: La marca de la fuerza: una casilla
;   0xd5ee..0xd5f8  (10 bytes)
DATA_marca_dibujo:
	defb 001h,001h	; d5ee
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; d5f0  ........

; ----------------------------------------------------------------------
; DATOS moto_dibujo_1: La moto, con Phantomas pedaleando: 5 x 2 casillas (moto
;   1)
;   0xd5f8..0xd64a  (82 bytes)
DATA_moto_dibujo_1:
	defb 005h,002h	; d5f8
	defb 000h,000h,000h,001h,001h,001h,001h,01eh	; d5fa  ........
	defb 038h,074h,0f8h,0e7h,0f1h,09eh,0e0h,0f1h	; d602  8t......
	defb 000h,000h,001h,001h,001h,081h,081h,0e1h	; d60a  ........
	defb 00ah,00dh,008h,00ch,00eh,03fh,03fh,03bh	; d612  .....??;
	defb 004h,00ch,094h,06ch,01ch,0ffh,0ffh,0f7h	; d61a  ...l....
	defb 021h,052h,04ch,04ch,052h,021h,09eh,07fh	; d622  !RLLR!..
	defb 06ah,0edh,0fch,0e4h,085h,002h,001h,0ffh	; d62a  j.......
	defb 0d1h,0e9h,0c9h,0c9h,02bh,013h,0e3h,0feh	; d632  ....+...
	defb 03bh,02ah,03bh,03bh,0bfh,0bfh,07fh,03fh	; d63a  ;*;;...?
	defb 0ffh,0c1h,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh	; d642  ........

; ----------------------------------------------------------------------
; DATOS moto_dibujo_2: La moto, con Phantomas pedaleando: 5 x 2 casillas (moto
;   2)
;   0xd64a..0xd69c  (82 bytes)
DATA_moto_dibujo_2:
	defb 005h,002h	; d64a
	defb 000h,000h,000h,001h,001h,001h,001h,01eh	; d64c  ........
	defb 038h,074h,0f8h,0e7h,0f1h,09eh,0e0h,0f1h	; d654  8t......
	defb 000h,003h,003h,003h,001h,081h,081h,0e1h	; d65c  ........
	defb 008h,08ch,08ah,08dh,00eh,03fh,03fh,03eh	; d664  .....??>
	defb 024h,05ch,084h,00ch,01ch,0ffh,0ffh,0dfh	; d66c  $\......
	defb 029h,048h,04fh,07ch,044h,025h,09eh,07fh	; d674  )HO|D%..
	defb 072h,0f4h,0fch,0ffh,09ch,00ah,001h,0ffh	; d67c  r.......
	defb 0d1h,0c9h,0f9h,0c9h,04bh,053h,0e3h,0feh	; d684  ....KS..
	defb 037h,03bh,03dh,02fh,0bfh,0bfh,07fh,03fh	; d68c  7;=/...?
	defb 0fbh,0f7h,0efh,0fdh,0ffh,0ffh,0ffh,0ffh	; d694  ........

; ----------------------------------------------------------------------
; DATOS moto_dibujo_3: La moto, con Phantomas pedaleando: 5 x 2 casillas (moto
;   3)
;   0xd69c..0xd6ee  (82 bytes)
DATA_moto_dibujo_3:
	defb 005h,002h	; d69c
	defb 000h,000h,000h,001h,001h,001h,001h,01fh	; d69e  ........
	defb 038h,074h,0f8h,0e7h,0f1h,09eh,0c0h,0e1h	; d6a6  8t......
	defb 003h,004h,005h,005h,003h,081h,081h,0e1h	; d6ae  ........
	defb 08ah,04dh,048h,04ch,08eh,03fh,03fh,03bh	; d6b6  .MHL.??;
	defb 004h,01ch,0a4h,04ch,01ch,0ffh,0ffh,0f7h	; d6be  ...L....
	defb 025h,044h,07ch,04fh,048h,029h,09eh,07fh	; d6c6  %D|OH)..
	defb 0f2h,0f4h,0dfh,0fch,0dch,002h,001h,0ffh	; d6ce  ........
	defb 0d1h,0c9h,0c9h,0f9h,08bh,093h,0e3h,0feh	; d6d6  ........
	defb 03fh,020h,03fh,03bh,0bfh,0bfh,07fh,03fh	; d6de  ? ?;...?
	defb 0f7h,0d5h,0f7h,0f7h,0ffh,0ffh,0ffh,0ffh	; d6e6  ........

; ----------------------------------------------------------------------
; DATOS moto_dibujo_4: La moto, con Phantomas pedaleando: 5 x 2 casillas (moto
;   4)
;   0xd6ee..0xd740  (82 bytes)
DATA_moto_dibujo_4:
	defb 005h,002h	; d6ee
	defb 000h,000h,000h,001h,001h,001h,001h,01fh	; d6f0  ........
	defb 038h,074h,0f8h,0e7h,0f1h,09eh,0c0h,0e1h	; d6f8  8t......
	defb 004h,008h,009h,009h,005h,083h,081h,0e1h	; d700  ........
	defb 049h,02eh,028h,02ch,04eh,0bfh,03fh,02fh	; d708  I.(,N.?/
	defb 004h,08ch,054h,02ch,01ch,0ffh,0ffh,0fdh	; d710  ..T,....
	defb 023h,064h,05ch,04eh,049h,031h,09eh,07fh	; d718  #d\NI1..
	defb 0f2h,0feh,0fdh,0fch,0f4h,003h,001h,0ffh	; d720  ........
	defb 0f1h,0c9h,0c9h,0e9h,09bh,013h,0e3h,0feh	; d728  ........
	defb 03dh,03bh,037h,03eh,0bfh,0bfh,07fh,03fh	; d730  =;7>...?
	defb 0efh,0f7h,0fbh,0dfh,0ffh,0ffh,0ffh,0ffh	; d738  ........

; ----------------------------------------------------------------------
; DATOS rueda: La rueda de la moto (clase 0x14): 2 x 2 casillas (objeto 0x26)
;   0xd740..0xd762  (34 bytes)
DATA_rueda:
	defb 002h,002h	; d740
	defb 000h,000h,007h,00fh,01fh,03eh,03ch,03eh,000h,000h,0e0h,0f0h,0f8h,07ch,03ch,07ch	; d742  .....><>.....|<|
	defb 03fh,02fh,027h,02ch,014h,00eh,007h,000h,0fch,0f4h,0ech,024h,068h,0b0h,0e0h,000h	; d752  ?/',.......$h...

; ----------------------------------------------------------------------
; DATOS titulo: PHANTOMAS II, de la presentacion: 15 x 7 casillas
;   0xd762..0xdaac  (842 bytes)
DATA_titulo:
	defb 00fh,007h	; d762
	defb 001h,002h,003h,003h,003h,003h,003h,003h	; d764  ........
	defb 055h,0aah,0ffh,0feh,0e7h,0e3h,0e3h,0e3h	; d76c  U.......
	defb 01fh,09fh,05fh,09fh,05fh,09fh,05fh,09fh	; d774  .._._._.
	defb 02ah,03ch,03ah,03ch,03ah,03ch,03ah,03ch	; d77c  *<:<:<:<
	defb 07dh,0fah,0ffh,0ffh,0f1h,0f1h,0f1h,0f1h	; d784  }.......
	defb 04fh,0afh,0cfh,0afh,0cfh,0afh,0cfh,0afh	; d78c  O.......
	defb 084h,082h,084h,0c2h,0c4h,0c6h,0c7h,0e7h	; d794  ........
	defb 0fah,0ffh,0ffh,0fdh,01eh,09dh,05eh,09dh	; d79c  ......^.
	defb 0adh,04eh,0afh,04dh,008h,078h,078h,078h	; d7a4  .N.M.xxx
	defb 047h,0a7h,0d7h,0e7h,0d7h,0e7h,0d7h,0e7h	; d7ac  G.......
	defb 0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,0e0h,0e0h	; d7b4  ........
	defb 054h,029h,075h,0f9h,0f5h,0f9h,0f5h,0f9h	; d7bc  T)u.....
	defb 0fah,0fdh,0ffh,0ffh,0e3h,0e3h,0e3h,0e3h	; d7c4  ........
	defb 080h,043h,087h,04fh,09fh,05eh,0bdh,07eh	; d7cc  .C.O.^.~
	defb 0e0h,0f8h,0fch,0fch,056h,0aah,004h,00ah	; d7d4  ....V...
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; d7dc  ........
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h	; d7e4  ........
	defb 05fh,09fh,05fh,09fh,05fh,09fh,05fh,09fh	; d7ec  _._._._.
	defb 03ah,03ch,03ah,03ch,03ah,03ch,03ah,0fch	; d7f4  :<:<:<:.
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0ffh	; d7fc  ........
	defb 0cfh,0afh,0cfh,0afh,0cfh,0afh,0cfh,0afh	; d804  ........
	defb 0e7h,0e7h,0f7h,077h,077h,07fh,03fh,03fh	; d80c  ...ww.??
	defb 05eh,09dh,05eh,09dh,05eh,09dh,05eh,09dh	; d814  ^.^.^.^.
	defb 078h,078h,078h,078h,078h,078h,078h,078h	; d81c  xxxxxxxx
	defb 0d7h,0e7h,0d7h,0e7h,0d7h,0e7h,0d7h,0e7h	; d824  ........
	defb 0e0h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d82c  ........
	defb 0f5h,0f9h,0f5h,0f9h,0f5h,0f9h,0f5h,0f9h	; d834  ........
	defb 0e3h,0e3h,0e3h,0e2h,0e2h,0e2h,0e2h,0feh	; d83c  ........
	defb 07dh,07ah,07ch,0f8h,0f4h,0e8h,0f4h,0f8h	; d844  }z|.....
	defb 000h,000h,000h,000h,000h,010h,000h,001h	; d84c  ........
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; d854  ........
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h	; d85c  ........
	defb 05fh,09fh,05fh,09fh,05fh,09fh,05fh,09fh	; d864  _._._._.
	defb 0fah,0fch,0fah,0fch,0fah,03ch,03ah,03ch	; d86c  .....<:<
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f1h,0f1h,0f1h	; d874  ........
	defb 0cfh,0afh,0cfh,0afh,0cfh,0afh,0cfh,0afh	; d87c  ........
	defb 03fh,01fh,01fh,01fh,00fh,00fh,00fh,007h	; d884  ?.......
	defb 05eh,09dh,05eh,09dh,05eh,09dh,05eh,09dh	; d88c  ^.^.^.^.
	defb 078h,078h,078h,078h,078h,078h,078h,078h	; d894  xxxxxxxx
	defb 0d7h,0e7h,0d7h,0e7h,0d7h,0e7h,0d7h,0e7h	; d89c  ........
	defb 0f1h,0fbh,0fbh,0fbh,0fbh,0ffh,0ffh,0ffh	; d8a4  ........
	defb 0f5h,0f9h,0f5h,0f9h,0f5h,0f9h,0f5h,0f9h	; d8ac  ........
	defb 0feh,0feh,0feh,0feh,0feh,0e2h,0e2h,0e3h	; d8b4  ........
	defb 0f4h,0fch,0f4h,0fch,0f4h,0fah,07dh,07ah	; d8bc  ......}z
	defb 020h,000h,000h,008h,041h,02ah,000h,094h	; d8c4   ...A*..
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; d8cc  ........
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h	; d8d4  ........
	defb 05fh,09fh,05fh,09fh,05fh,09fh,05fh,09fh	; d8dc  _._._._.
	defb 03ah,03ch,03ah,03ch,03ah,03ch,03ah,03ch	; d8e4  :<:<:<:<
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d8ec  ........
	defb 0cfh,0afh,0cfh,0afh,0cfh,0ach,0c3h,0afh	; d8f4  ........
	defb 007h,007h,007h,007h,000h,0ffh,0ffh,0ffh	; d8fc  ........
	defb 05eh,09dh,05eh,09dh,01eh,0e1h,0feh,0ffh	; d904  ^.^.....
	defb 078h,078h,078h,078h,078h,078h,078h,07dh	; d90c  xxxxxxx}
	defb 0d7h,0e7h,0d7h,0e7h,0d7h,0e7h,0d7h,0e7h	; d914  ........
	defb 0ffh,0dfh,0ddh,0deh,0ddh,0deh,0ddh,0ceh	; d91c  ........
	defb 0f5h,079h,075h,079h,075h,079h,075h,079h	; d924  .yuyuyuy
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h	; d92c  ........
	defb 03dh,03eh,09fh,09eh,08fh,04fh,087h,047h	; d934  =>...O.G
	defb 0c2h,0e9h,0f0h,0e8h,074h,0b8h,07eh,0beh	; d93c  ....t.~.
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; d944  ........
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h	; d94c  ........
	defb 05fh,09fh,05fh,09fh,05fh,09fh,05fh,09fh	; d954  _._._._.
	defb 03ah,03ch,03ah,03ch,03ah,03ch,03ah,03ch	; d95c  :<:<:<:<
	defb 0f1h,0f1h,0f0h,0f1h,0f3h,0f7h,0efh,0dfh	; d964  ........
	defb 0dfh,03fh,0ffh,0ffh,0c0h,0dfh,0c2h,0fbh	; d96c  .?......
	defb 0ffh,0ffh,0ffh,0ffh,000h,0ffh,001h,0ach	; d974  ........
	defb 0ffh,0ffh,0ffh,0ffh,003h,0fbh,0c3h,05fh	; d97c  ......._
	defb 0bfh,0cfh,0f7h,0f9h,0feh,0ffh,0ffh,0ffh	; d984  ........
	defb 0d7h,0e7h,0d7h,0e7h,0d7h,027h,0c7h,0f7h	; d98c  .....'..
	defb 0cch,0ceh,0cch,0ceh,0cch,0cah,0c4h,0c4h	; d994  ........
	defb 075h,079h,075h,079h,075h,079h,075h,079h	; d99c  uyuyuyuy
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h	; d9a4  ........
	defb 083h,043h,081h,041h,081h,041h,081h,041h	; d9ac  .C.A.A.A
	defb 0cfh,0aeh,0dfh,0aeh,0dfh,0eeh,0ffh,0feh	; d9b4  ........
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; d9bc  ........
	defb 0e7h,0ffh,0ffh,0feh,0fdh,0eah,0d4h,0e0h	; d9c4  ........
	defb 05fh,09fh,05fh,09fh,01fh,01fh,01fh,01fh	; d9cc  _._.....
	defb 03ah,03ch,03ah,03dh,03bh,037h,00fh,03fh	; d9d4  :<:=;7.?
	defb 0bfh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d9dc  ........
	defb 0fbh,0fah,0f9h,0fah,0f9h,0fah,0f1h,0fah	; d9e4  ........
	defb 096h,0aah,012h,0c2h,042h,042h,042h,042h	; d9ec  ....BBBB
	defb 01fh,01fh,017h,02bh,025h,022h,021h,020h	; d9f4  ...+%"! 
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,05fh,02fh	; d9fc  ......_/
	defb 0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; da04  ........
	defb 0c4h,000h,0e0h,0f8h,0ffh,0ffh,0ffh,0ffh	; da0c  ........
	defb 075h,079h,075h,079h,080h,0ffh,0ffh,0ffh	; da14  uyuy....
	defb 0e3h,0e3h,0e3h,0e3h,000h,0ffh,0ffh,0ffh	; da1c  ........
	defb 081h,043h,087h,09fh,07fh,0ffh,0ffh,0ffh	; da24  .C......
	defb 0ffh,0eah,0d3h,0edh,0d6h,0aah,05ch,0b4h	; da2c  ......\.
	defb 003h,003h,003h,003h,003h,003h,003h,003h	; da34  ........
	defb 0d0h,0e0h,0d0h,0a0h,0d0h,0e0h,0d0h,0e0h	; da3c  ........
	defb 01fh,01eh,01dh,013h,00fh,01fh,03fh,07fh	; da44  ......?.
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; da4c  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0feh	; da54  ........
	defb 0f4h,0f8h,0d4h,0a8h,044h,09ch,050h,09fh	; da5c  ....D.P.
	defb 042h,042h,042h,042h,07eh,000h,000h,0ffh	; da64  BBBB~...
	defb 020h,020h,020h,020h,020h,03ch,004h,0fch	; da6c       <..
	defb 015h,002h,001h,000h,000h,000h,000h,000h	; da74  ........
	defb 0ffh,0bfh,05fh,0abh,015h,002h,000h,000h	; da7c  .._.....
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0bah,055h,000h	; da84  ......U.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0aah,055h,000h	; da8c  ......U.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0aah,054h,000h	; da94  ......T.
	defb 0ffh,0feh,0fdh,0eah,055h,080h,000h,000h	; da9c  ....U...
	defb 068h,050h,020h,080h,000h,000h,000h,000h	; daa4  hP .....

; ----------------------------------------------------------------------
; DATOS relleno_DAAC: Restos de lo que hubiera en memoria: ninguna instruccion
;   los usa
;   0xdaac..0xdb01  (85 bytes)
DATA_relleno_DAAC:
	defb 0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,0ffh,000h,0ffh,000h	; daac  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,000h,0ffh,000h	; dabc  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0eah,05fh,0eah,05fh,0b6h,05fh,02bh	; dacc  .........._._._+
	defb 060h,09ch,09fh,0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h,0eah,05fh,0eah,05fh,0b6h	; dadc  `..._._._+`._._.
	defb 05fh,02bh,060h,09ch,09fh,092h,0f3h,0eah,05fh,0eah,05fh,0eah,05fh,0b6h,05fh,0eah	; daec  _+`....._._._._.
	defb 05fh,0eah,05fh,0eah,05fh	; dafc
