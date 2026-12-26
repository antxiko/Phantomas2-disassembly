; ==========================================================================
; PHANTOMAS 2 - MSX - las salas y los sprites (resto del fichero mapa, copiado a 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS pantalla_00_09: Columna 0, fila 9: 1 enemigos
;   0x4000..0x4057  (87 bytes)

; ----------------------------------------------------------------------
; LAS PANTALLAS. Cada una: columna, fila, tamano en bytes, y once listas que empiezan por cuantos elementos llevan:
; tiras (6 bytes): X, altura, grupo de dibujos, direccion (0 derecha, 1 abajo, 2 y 3 en diagonal hacia arriba), veces, color
; dibujos sueltos (4): X, altura, numero, color
; enemigos (8): tipo, velocidad, eje, X, altura, los dos limites, bytes por dibujo
; lo que cae (7): estado, X, altura, dibujo, altura de salida, altura de llegada, color
; dardos (4): sentido, X, altura, donde desaparecen
; ascensores (6): eje, velocidad, X, altura, los dos limites
; rayos (5): tipo, reloj, X, altura, hasta donde    fuegos (5): reloj, tipo, dibujo, X, altura
; cerrojos: cuantos; si hay, cuantos quedan, X y altura de la ventana, y por cada uno (4) encendido, X, altura, tipo
; objetos (6): X, altura, dibujo, clase, estado (1 = esta), color
; ----------------------------------------------------------------------
DATA_pantalla_00_09:
	defb 000h,009h,057h	; 4000
	defb 00bh	; 4003
	defb 000h,0b0h,001h,001h,008h,002h	; 4004
	defb 008h,0b0h,001h,001h,008h,002h	; 400a
	defb 010h,0b0h,001h,001h,008h,002h	; 4010
	defb 018h,040h,001h,000h,005h,003h	; 4016
	defb 018h,0b0h,000h,001h,007h,003h	; 401c
	defb 01ch,048h,002h,000h,012h,005h	; 4022
	defb 024h,0b0h,000h,001h,005h,003h	; 4028
	defb 028h,070h,001h,000h,003h,003h	; 402e
	defb 028h,0b0h,001h,001h,004h,002h	; 4034
	defb 030h,0b0h,001h,001h,004h,002h	; 403a
	defb 038h,0b0h,001h,001h,004h,002h	; 4040
	defb 000h	; 4046
	defb 001h	; 4047
	defb 000h,001h,000h,028h,058h,01ch,036h,040h	; 4048  ...(X.6@
	defb 000h	; 4050
	defb 000h	; 4051
	defb 000h	; 4052
	defb 000h	; 4053
	defb 000h	; 4054
	defb 000h	; 4055
	defb 000h	; 4056

; ----------------------------------------------------------------------
; DATOS pantalla_00_08: Columna 0, fila 8: 2 enemigos, 1 dardos, 1 objetos
;   0x4057..0x40aa  (83 bytes)
DATA_pantalla_00_08:
	defb 000h,008h,053h	; 4057
	defb 004h	; 405a
	defb 000h,0b0h,00dh,001h,004h,007h	; 405b
	defb 004h,040h,00ch,000h,003h,007h	; 4061
	defb 024h,040h,00bh,000h,007h,007h	; 4067
	defb 016h,078h,00bh,000h,002h,006h	; 406d
	defb 005h	; 4073
	defb 004h,090h,000h,046h	; 4074
	defb 014h,0a8h,001h,047h	; 4078
	defb 038h,0b0h,002h,046h	; 407c
	defb 028h,060h,003h,006h	; 4080
	defb 038h,078h,004h,006h	; 4084
	defb 002h	; 4088
	defb 001h,001h,000h,00ch,050h,004h,018h,020h	; 4089  ....P.. 
	defb 002h,001h,000h,030h,050h,024h,03ah,020h	; 4091  ...0P$: 
	defb 000h	; 4099
	defb 001h	; 409a
	defb 000h,006h,090h,03ah	; 409b
	defb 000h	; 409f
	defb 000h	; 40a0
	defb 000h	; 40a1
	defb 000h	; 40a2
	defb 001h	; 40a3
	defb 024h,098h,000h,011h,001h,046h	; 40a4

; ----------------------------------------------------------------------
; DATOS pantalla_01_09: Columna 1, fila 9: 1 enemigos
;   0x40aa..0x40f5  (75 bytes)
DATA_pantalla_01_09:
	defb 001h,009h,04bh	; 40aa
	defb 009h	; 40ad
	defb 000h,040h,001h,000h,008h,003h	; 40ae
	defb 030h,0b0h,001h,001h,007h,003h	; 40b4
	defb 038h,0b0h,001h,001h,007h,002h	; 40ba
	defb 000h,048h,002h,000h,018h,005h	; 40c0
	defb 000h,070h,001h,000h,004h,003h	; 40c6
	defb 018h,0b0h,001h,001h,004h,003h	; 40cc
	defb 000h,0b0h,001h,001h,004h,002h	; 40d2
	defb 008h,0b0h,001h,001h,004h,002h	; 40d8
	defb 010h,0b0h,001h,001h,004h,002h	; 40de
	defb 000h	; 40e4
	defb 001h	; 40e5
	defb 000h,001h,000h,00eh,058h,002h,028h,040h	; 40e6  ....X.(@
	defb 000h	; 40ee
	defb 000h	; 40ef
	defb 000h	; 40f0
	defb 000h	; 40f1
	defb 000h	; 40f2
	defb 000h	; 40f3
	defb 000h	; 40f4

; ----------------------------------------------------------------------
; DATOS pantalla_01_08: Columna 1, fila 8: 3 enemigos, 1 dardos, 1 objetos
;   0x40f5..0x4166  (113 bytes)
DATA_pantalla_01_08:
	defb 001h,008h,071h	; 40f5
	defb 007h	; 40f8
	defb 000h,040h,00ch,000h,004h,007h	; 40f9
	defb 030h,040h,001h,000h,002h,005h	; 40ff
	defb 03eh,050h,002h,001h,002h,004h	; 4105
	defb 024h,0b0h,000h,000h,007h,002h	; 410b
	defb 030h,0a0h,001h,000h,002h,003h	; 4111
	defb 032h,090h,000h,001h,004h,005h	; 4117
	defb 032h,050h,002h,000h,002h,004h	; 411d
	defb 006h	; 4123
	defb 012h,050h,005h,006h	; 4124
	defb 016h,060h,005h,006h	; 4128
	defb 00eh,070h,005h,006h	; 412c
	defb 020h,080h,005h,006h	; 4130
	defb 03ch,048h,006h,004h	; 4134
	defb 00ah,0b0h,001h,047h	; 4138
	defb 003h	; 413c
	defb 003h,001h,000h,00ah,080h,002h,01ch,020h	; 413d  ....... 
	defb 003h,001h,000h,00ah,090h,002h,014h,020h	; 4145  ....... 
	defb 004h,001h,000h,008h,050h,000h,00eh,020h	; 414d  ....P.. 
	defb 000h	; 4155
	defb 001h	; 4156
	defb 002h,038h,048h,016h	; 4157
	defb 000h	; 415b
	defb 000h	; 415c
	defb 000h	; 415d
	defb 000h	; 415e
	defb 001h	; 415f
	defb 01ah,098h,002h,012h,001h,046h	; 4160

; ----------------------------------------------------------------------
; DATOS pantalla_03_09: Columna 3, fila 9: 2 enemigos, 3 dardos, 1 rayos
;   0x4166..0x41ee  (136 bytes)
DATA_pantalla_03_09:
	defb 003h,009h,088h	; 4166
	defb 00bh	; 4169
	defb 004h,040h,001h,000h,007h,005h	; 416a
	defb 000h,060h,000h,001h,003h,004h	; 4170
	defb 000h,068h,002h,000h,002h,004h	; 4176
	defb 000h,090h,002h,000h,002h,004h	; 417c
	defb 000h,0b0h,000h,001h,002h,004h	; 4182
	defb 004h,0b0h,001h,000h,007h,005h	; 4188
	defb 03ch,0b0h,000h,001h,002h,004h	; 418e
	defb 03ch,070h,003h,001h,002h,004h	; 4194
	defb 00ah,078h,002h,000h,004h,006h	; 419a
	defb 014h,058h,002h,000h,006h,002h	; 41a0
	defb 020h,078h,002h,000h,009h,006h	; 41a6
	defb 006h	; 41ac
	defb 004h,048h,000h,006h	; 41ad
	defb 004h,058h,000h,005h	; 41b1
	defb 004h,068h,000h,006h	; 41b5
	defb 004h,0a0h,007h,007h	; 41b9
	defb 03ah,0a0h,008h,007h	; 41bd
	defb 03ah,048h,009h,007h	; 41c1
	defb 002h	; 41c5
	defb 005h,001h,000h,026h,088h,020h,02ch,030h	; 41c6  ...&. ,0
	defb 006h,001h,001h,01ch,080h,0a0h,068h,020h	; 41ce  ......h 
	defb 000h	; 41d6
	defb 003h	; 41d7
	defb 000h,006h,068h,018h	; 41d8
	defb 000h,006h,058h,010h	; 41dc
	defb 000h,006h,048h,036h	; 41e0
	defb 000h	; 41e4
	defb 001h	; 41e5
	defb 001h,00ah,03ah,098h,048h	; 41e6
	defb 000h	; 41eb
	defb 000h	; 41ec
	defb 000h	; 41ed

; ----------------------------------------------------------------------
; DATOS pantalla_04_09: Columna 4, fila 9: 2 enemigos, 1 dardos, 1 ascensores,
;   3 objetos
;   0x41ee..0x4282  (148 bytes)
DATA_pantalla_04_09:
	defb 004h,009h,094h	; 41ee
	defb 009h	; 41f1
	defb 000h,070h,003h,001h,002h,002h	; 41f2
	defb 004h,040h,000h,000h,00dh,003h	; 41f8
	defb 034h,048h,002h,000h,002h,004h	; 41fe
	defb 038h,050h,003h,000h,002h,002h	; 4204
	defb 038h,058h,002h,000h,004h,003h	; 420a
	defb 000h,0b0h,000h,001h,002h,002h	; 4210
	defb 004h,0b0h,001h,000h,007h,002h	; 4216
	defb 032h,090h,002h,000h,007h,004h	; 421c
	defb 022h,060h,002h,000h,004h,004h	; 4222
	defb 009h	; 4228
	defb 004h,070h,000h,006h	; 4229
	defb 004h,068h,00ah,001h	; 422d
	defb 00eh,068h,00ah,002h	; 4231
	defb 018h,068h,00ah,003h	; 4235
	defb 014h,0a0h,00bh,002h	; 4239
	defb 02ah,058h,00ch,005h	; 423d
	defb 02ch,050h,00dh,004h	; 4241
	defb 03ch,068h,00eh,003h	; 4245
	defb 03ch,0b0h,00fh,002h	; 4249
	defb 002h	; 424d
	defb 007h,001h,000h,022h,048h,01eh,028h,008h	; 424e  ..."H.(.
	defb 008h,000h,000h,030h,048h,000h,000h,008h	; 4256  ...0H...
	defb 000h	; 425e
	defb 001h	; 425f
	defb 000h,006h,070h,02ah	; 4260
	defb 001h	; 4264
	defb 001h,002h,02ch,088h,0a0h,060h	; 4265
	defb 000h	; 426b
	defb 000h	; 426c
	defb 000h	; 426d
	defb 003h	; 426e
	defb 032h,0a0h,004h,000h,001h,046h	; 426f
	defb 00ch,048h,006h,00eh,001h,047h	; 4275
	defb 016h,048h,006h,00eh,001h,045h	; 427b
	defb 000h	; 4281

; ----------------------------------------------------------------------
; DATOS pantalla_05_09: Columna 5, fila 9: 1 enemigos, 1 caen, 2 dardos, 1
;   ascensores, 1 rayos, 1 objetos
;   0x4282..0x4335  (179 bytes)
DATA_pantalla_05_09:
	defb 005h,009h,0b3h	; 4282
	defb 00fh	; 4285
	defb 000h,050h,003h,000h,004h,006h	; 4286
	defb 000h,058h,002h,000h,009h,005h	; 428c
	defb 000h,060h,002h,000h,002h,005h	; 4292
	defb 000h,068h,002h,000h,002h,005h	; 4298
	defb 010h,050h,002h,001h,004h,005h	; 429e
	defb 012h,040h,002h,000h,017h,005h	; 42a4
	defb 012h,038h,002h,000h,017h,005h	; 42aa
	defb 03ch,0b0h,002h,001h,00eh,004h	; 42b0
	defb 03eh,0b0h,002h,001h,00eh,004h	; 42b6
	defb 000h,0b0h,002h,000h,00ah,004h	; 42bc
	defb 000h,0a8h,002h,000h,00ah,004h	; 42c2
	defb 000h,0a0h,002h,001h,003h,004h	; 42c8
	defb 002h,0a0h,002h,001h,003h,004h	; 42ce
	defb 01ch,0b0h,002h,000h,010h,004h	; 42d4
	defb 01ch,0a8h,002h,000h,010h,004h	; 42da
	defb 009h	; 42e0
	defb 004h,090h,000h,006h	; 42e1
	defb 014h,0a0h,010h,005h	; 42e5
	defb 012h,048h,000h,006h	; 42e9
	defb 01eh,0a0h,011h,006h	; 42ed
	defb 026h,0a0h,011h,006h	; 42f1
	defb 02ch,0a0h,008h,005h	; 42f5
	defb 02ch,048h,009h,005h	; 42f9
	defb 034h,090h,012h,002h	; 42fd
	defb 020h,078h,00dh,005h	; 4301
	defb 001h	; 4305
	defb 002h,001h,000h,008h,068h,004h,00eh,020h	; 4306  ....h.. 
	defb 001h	; 430e
	defb 000h,028h,0a0h,000h,0a0h,050h,044h	; 430f
	defb 002h	; 4316
	defb 001h,01eh,098h,058h	; 4317
	defb 000h,006h,090h,01ah	; 431b
	defb 001h	; 431f
	defb 000h,001h,012h,080h,002h,01ah	; 4320
	defb 001h	; 4326
	defb 001h,014h,02ch,098h,048h	; 4327
	defb 000h	; 432c
	defb 000h	; 432d
	defb 001h	; 432e
	defb 02eh,050h,004h,000h,001h,046h	; 432f

; ----------------------------------------------------------------------
; DATOS pantalla_05_08: Columna 5, fila 8: 2 enemigos, 2 dardos, 2 objetos
;   0x4335..0x43a8  (115 bytes)
DATA_pantalla_05_08:
	defb 005h,008h,073h	; 4335
	defb 005h	; 4338
	defb 004h,0b0h,001h,000h,007h,006h	; 4339
	defb 03ch,0b0h,003h,001h,004h,006h	; 433f
	defb 000h,050h,003h,000h,004h,005h	; 4345
	defb 000h,070h,003h,000h,002h,006h	; 434b
	defb 01ch,040h,000h,000h,008h,006h	; 4351
	defb 009h	; 4357
	defb 008h,060h,00eh,005h	; 4358
	defb 000h,080h,013h,006h	; 435c
	defb 000h,0b0h,004h,006h	; 4360
	defb 034h,068h,014h,003h	; 4364
	defb 02eh,060h,015h,006h	; 4368
	defb 018h,098h,016h,005h	; 436c
	defb 010h,040h,017h,004h	; 4370
	defb 02ch,060h,006h,006h	; 4374
	defb 02ch,048h,006h,006h	; 4378
	defb 002h	; 437c
	defb 005h,002h,000h,018h,058h,010h,026h,030h	; 437d  ....X.&0
	defb 005h,002h,000h,00ah,080h,004h,012h,038h	; 4385  .......8
	defb 000h	; 438d
	defb 002h	; 438e
	defb 002h,028h,060h,00ch	; 438f
	defb 002h,028h,048h,010h	; 4393
	defb 000h	; 4397
	defb 000h	; 4398
	defb 000h	; 4399
	defb 000h	; 439a
	defb 002h	; 439b
	defb 00ah,068h,006h,00eh,001h,046h	; 439c
	defb 008h,068h,006h,00eh,001h,045h	; 43a2

; ----------------------------------------------------------------------
; DATOS pantalla_02_05: Columna 2, fila 5: 1 enemigos, 1 dardos, 3 ascensores
;   0x43a8..0x440b  (99 bytes)
DATA_pantalla_02_05:
	defb 002h,005h,063h	; 43a8
	defb 008h	; 43ab
	defb 000h,040h,001h,000h,008h,004h	; 43ac
	defb 010h,0b0h,000h,001h,007h,005h	; 43b2
	defb 014h,0b0h,000h,000h,003h,005h	; 43b8
	defb 03ch,0b0h,000h,001h,003h,004h	; 43be
	defb 038h,0b0h,000h,001h,002h,004h	; 43c4
	defb 03ch,070h,000h,001h,003h,005h	; 43ca
	defb 038h,060h,000h,001h,002h,005h	; 43d0
	defb 028h,0b0h,001h,000h,002h,004h	; 43d6
	defb 002h	; 43dc
	defb 014h,068h,018h,005h	; 43dd
	defb 03ah,088h,006h,007h	; 43e1
	defb 001h	; 43e5
	defb 005h,002h,000h,01ah,0a0h,014h,01eh,030h	; 43e6  .......0
	defb 000h	; 43ee
	defb 001h	; 43ef
	defb 002h,036h,088h,014h	; 43f0
	defb 003h	; 43f4
	defb 000h,001h,020h,060h,01ch,028h	; 43f5
	defb 000h,001h,01eh,080h,014h,02ah	; 43fb
	defb 000h,0ffh,02ch,0a0h,026h,034h	; 4401
	defb 000h	; 4407
	defb 000h	; 4408
	defb 000h	; 4409
	defb 000h	; 440a

; ----------------------------------------------------------------------
; DATOS pantalla_06_06: Columna 6, fila 6: 1 enemigos, 1 dardos, 1 ascensores,
;   3 cerrojos, 1 objetos
;   0x440b..0x4493  (136 bytes)
DATA_pantalla_06_06:
	defb 006h,006h,088h	; 440b
	defb 00ah	; 440e
	defb 00eh,040h,002h,000h,002h,006h	; 440f
	defb 00eh,0a8h,002h,000h,002h,006h	; 4415
	defb 00eh,0a0h,000h,001h,006h,005h	; 441b
	defb 012h,0a0h,002h,000h,002h,006h	; 4421
	defb 012h,040h,000h,000h,003h,005h	; 4427
	defb 01eh,040h,002h,001h,002h,006h	; 442d
	defb 028h,040h,000h,000h,005h,004h	; 4433
	defb 03ch,0b0h,003h,001h,004h,004h	; 4439
	defb 01ch,0b0h,001h,000h,004h,004h	; 443f
	defb 016h,090h,002h,000h,002h,006h	; 4445
	defb 006h	; 444b
	defb 00eh,038h,019h,007h	; 444c
	defb 00eh,0b0h,01ah,007h	; 4450
	defb 012h,0b0h,010h,006h	; 4454
	defb 038h,060h,00dh,006h	; 4458
	defb 012h,068h,000h,006h	; 445c
	defb 012h,088h,000h,007h	; 4460
	defb 001h	; 4464
	defb 009h,001h,000h,02eh,050h,028h,038h,020h	; 4465  ....P(8 
	defb 000h	; 446d
	defb 001h	; 446e
	defb 000h,014h,088h,038h	; 446f
	defb 001h	; 4473
	defb 000h,001h,028h,080h,012h,038h	; 4474
	defb 000h	; 447a
	defb 000h	; 447b
	defb 003h	; 447c
	defb 003h,020h,070h	; 447d
	defb 001h,01eh,0a0h,001h	; 4480
	defb 001h,028h,0a0h,001h	; 4484
	defb 001h,038h,0a0h,001h	; 4488
	defb 001h	; 448c
	defb 038h,070h,008h,000h,001h,046h	; 448d

; ----------------------------------------------------------------------
; DATOS pantalla_06_05: Columna 6, fila 5: 1 enemigos, 1 ascensores, 1 rayos,
;   1 objetos
;   0x4493..0x44d7  (68 bytes)
DATA_pantalla_06_05:
	defb 006h,005h,044h	; 4493
	defb 003h	; 4496
	defb 010h,038h,007h,003h,00bh,006h	; 4497
	defb 03ch,038h,008h,002h,00bh,006h	; 449d
	defb 01ch,038h,002h,000h,010h,005h	; 44a3
	defb 003h	; 44a9
	defb 016h,040h,01bh,007h	; 44aa
	defb 038h,040h,01ch,007h	; 44ae
	defb 026h,090h,01dh,006h	; 44b2
	defb 001h	; 44b6
	defb 00ah,000h,000h,028h,0b0h,000h,000h,080h	; 44b7  ...(....
	defb 000h	; 44bf
	defb 000h	; 44c0
	defb 001h	; 44c1
	defb 000h,001h,026h,058h,01ch,030h	; 44c2
	defb 001h	; 44c8
	defb 000h,014h,018h,040h,038h	; 44c9
	defb 000h	; 44ce
	defb 000h	; 44cf
	defb 001h	; 44d0
	defb 026h,080h,00ah,001h,001h,046h	; 44d1

; ----------------------------------------------------------------------
; DATOS pantalla_06_07: Columna 6, fila 7: 2 enemigos, 1 dardos, 1 ascensores,
;   1 rayos, 3 cerrojos
;   0x44d7..0x455e  (135 bytes)
DATA_pantalla_06_07:
	defb 006h,007h,087h	; 44d7
	defb 00ah	; 44da
	defb 000h,040h,000h,000h,009h,007h	; 44db
	defb 000h,0b0h,000h,001h,005h,007h	; 44e1
	defb 004h,0b0h,000h,000h,007h,007h	; 44e7
	defb 028h,0b0h,002h,001h,002h,006h	; 44ed
	defb 024h,040h,002h,001h,002h,006h	; 44f3
	defb 026h,038h,009h,003h,00ch,006h	; 44f9
	defb 03ch,0b0h,000h,001h,002h,007h	; 44ff
	defb 02ch,0b0h,001h,000h,002h,007h	; 4505
	defb 02ah,0b0h,002h,001h,002h,005h	; 450b
	defb 026h,098h,002h,003h,002h,006h	; 4511
	defb 004h	; 4517
	defb 026h,040h,00ch,006h	; 4518
	defb 004h,068h,01bh,006h	; 451c
	defb 030h,068h,01ch,006h	; 4520
	defb 03ah,090h,006h,005h	; 4524
	defb 002h	; 4528
	defb 004h,001h,000h,00eh,050h,004h,024h,020h	; 4529  ....P.$ 
	defb 005h,002h,000h,014h,060h,004h,028h,030h	; 4531  ....`.(0
	defb 000h	; 4539
	defb 001h	; 453a
	defb 002h,036h,090h,006h	; 453b
	defb 001h	; 453f
	defb 000h,0ffh,01eh,080h,014h,032h	; 4540
	defb 001h	; 4546
	defb 000h,014h,006h,068h,030h	; 4547
	defb 000h	; 454c
	defb 003h	; 454d
	defb 003h,00eh,088h	; 454e
	defb 001h,032h,0a0h,001h	; 4551
	defb 001h,016h,0a0h,001h	; 4555
	defb 001h,004h,098h,000h	; 4559
	defb 000h	; 455d

; ----------------------------------------------------------------------
; DATOS pantalla_05_06: Columna 5, fila 6: 2 dardos, 2 rayos, 2 fuegos
;   0x455e..0x45f1  (147 bytes)
DATA_pantalla_05_06:
	defb 005h,006h,093h	; 455e
	defb 009h	; 4561
	defb 000h,040h,000h,000h,004h,003h	; 4562
	defb 010h,040h,002h,001h,002h,003h	; 4568
	defb 01ah,040h,002h,001h,002h,003h	; 456e
	defb 01ch,040h,001h,000h,004h,003h	; 4574
	defb 03ch,0b0h,000h,001h,008h,004h	; 457a
	defb 004h,0b0h,001h,000h,007h,003h	; 4580
	defb 000h,0b0h,000h,001h,003h,003h	; 4586
	defb 000h,080h,002h,000h,002h,003h	; 458c
	defb 000h,058h,002h,000h,002h,003h	; 4592
	defb 00dh	; 4598
	defb 000h,050h,00dh,003h	; 4599
	defb 004h,048h,009h,007h	; 459d
	defb 004h,0a0h,008h,007h	; 45a1
	defb 008h,0a0h,011h,007h	; 45a5
	defb 00ch,0a0h,011h,007h	; 45a9
	defb 010h,0a0h,008h,007h	; 45ad
	defb 010h,048h,009h,007h	; 45b1
	defb 022h,050h,01eh,006h	; 45b5
	defb 028h,088h,01fh,005h	; 45b9
	defb 036h,050h,01eh,006h	; 45bd
	defb 036h,060h,020h,005h	; 45c1
	defb 024h,060h,020h,005h	; 45c5
	defb 014h,098h,016h,004h	; 45c9
	defb 000h	; 45cd
	defb 000h	; 45ce
	defb 002h	; 45cf
	defb 001h,008h,098h,050h	; 45d0
	defb 001h,00ch,098h,050h	; 45d4
	defb 000h	; 45d8
	defb 002h	; 45d9
	defb 001h,014h,010h,098h,048h	; 45da
	defb 001h,00ah,004h,098h,048h	; 45df
	defb 002h	; 45e4
	defb 014h,000h,001h,024h,068h	; 45e5
	defb 014h,000h,001h,036h,068h	; 45ea
	defb 000h	; 45ef
	defb 000h	; 45f0

; ----------------------------------------------------------------------
; DATOS pantalla_04_06: Columna 4, fila 6: 1 enemigos, 1 dardos, 1 ascensores,
;   1 rayos, 3 fuegos
;   0x45f1..0x468a  (153 bytes)
DATA_pantalla_04_06:
	defb 004h,006h,099h	; 45f1
	defb 00bh	; 45f4
	defb 000h,0b0h,000h,001h,008h,006h	; 45f5
	defb 004h,0b0h,000h,000h,004h,006h	; 45fb
	defb 004h,040h,001h,000h,003h,006h	; 4601
	defb 01ch,040h,002h,001h,002h,005h	; 4607
	defb 026h,040h,002h,001h,002h,005h	; 460d
	defb 028h,040h,000h,000h,005h,006h	; 4613
	defb 03ch,050h,000h,001h,002h,006h	; 4619
	defb 03ch,058h,002h,000h,002h,005h	; 461f
	defb 03ch,080h,002h,000h,002h,005h	; 4625
	defb 03ch,0b0h,000h,001h,003h,006h	; 462b
	defb 01ch,0b0h,000h,000h,008h,006h	; 4631
	defb 009h	; 4637
	defb 004h,098h,01bh,007h	; 4638
	defb 03ah,098h,01ch,007h	; 463c
	defb 03ah,058h,006h,006h	; 4640
	defb 01ah,0a0h,021h,003h	; 4644
	defb 006h,088h,01fh,004h	; 4648
	defb 016h,050h,01eh,005h	; 464c
	defb 016h,060h,022h,006h	; 4650
	defb 014h,070h,023h,006h	; 4654
	defb 022h,088h,00dh,007h	; 4658
	defb 001h	; 465c
	defb 00bh,0ffh,000h,02eh,050h,026h,038h,020h	; 465d  ....P&8 
	defb 000h	; 4665
	defb 001h	; 4666
	defb 002h,036h,058h,018h	; 4667
	defb 001h	; 466b
	defb 000h,0ffh,026h,070h,01eh,038h	; 466c
	defb 001h	; 4672
	defb 000h,014h,006h,098h,03ah	; 4673
	defb 003h	; 4678
	defb 014h,000h,001h,014h,078h	; 4679
	defb 014h,000h,001h,016h,078h	; 467e
	defb 014h,000h,001h,018h,078h	; 4683
	defb 000h	; 4688
	defb 000h	; 4689

; ----------------------------------------------------------------------
; DATOS pantalla_05_05: Columna 5, fila 5: 2 dardos, 1 ascensores, 2 rayos, 4
;   objetos
;   0x468a..0x4715  (139 bytes)
DATA_pantalla_05_05:
	defb 005h,005h,08bh	; 468a
	defb 007h	; 468d
	defb 000h,040h,000h,000h,00fh,006h	; 468e
	defb 000h,060h,000h,001h,002h,006h	; 4694
	defb 000h,0b0h,000h,001h,003h,005h	; 469a
	defb 000h,080h,002h,000h,002h,006h	; 46a0
	defb 004h,0b0h,001h,000h,007h,006h	; 46a6
	defb 03ch,0b0h,003h,001h,004h,005h	; 46ac
	defb 032h,0a0h,002h,001h,00ch,004h	; 46b2
	defb 009h	; 46b8
	defb 004h,090h,01bh,007h	; 46b9
	defb 030h,090h,01ch,007h	; 46bd
	defb 006h,0a0h,008h,007h	; 46c1
	defb 006h,048h,009h,007h	; 46c5
	defb 012h,058h,024h,006h	; 46c9
	defb 030h,048h,006h,006h	; 46cd
	defb 030h,068h,006h,006h	; 46d1
	defb 030h,080h,006h,005h	; 46d5
	defb 034h,090h,025h,001h	; 46d9
	defb 000h	; 46dd
	defb 000h	; 46de
	defb 002h	; 46df
	defb 002h,02ch,080h,004h	; 46e0
	defb 002h,02ch,068h,000h	; 46e4
	defb 001h	; 46e8
	defb 000h,001h,016h,078h,010h,02eh	; 46e9
	defb 002h	; 46ef
	defb 001h,014h,006h,098h,048h	; 46f0
	defb 000h,00ah,006h,090h,030h	; 46f5
	defb 000h	; 46fa
	defb 000h	; 46fb
	defb 004h	; 46fc
	defb 016h,0a0h,00ch,003h,001h,046h	; 46fd
	defb 014h,0a0h,006h,00eh,001h,045h	; 4703
	defb 01ah,0a0h,006h,00eh,001h,045h	; 4709
	defb 024h,058h,00eh,000h,001h,044h	; 470f

; ----------------------------------------------------------------------
; DATOS pantalla_04_07: Columna 4, fila 7: 2 enemigos, 3 fuegos, 2 objetos
;   0x4715..0x47b3  (158 bytes)
DATA_pantalla_04_07:
	defb 004h,007h,09eh	; 4715
	defb 00bh	; 4718
	defb 000h,040h,001h,000h,007h,003h	; 4719
	defb 000h,070h,002h,001h,006h,004h	; 471f
	defb 000h,0b0h,000h,000h,007h,003h	; 4725
	defb 038h,0a0h,002h,000h,002h,004h	; 472b
	defb 01ch,0b0h,002h,001h,002h,004h	; 4731
	defb 03ch,0b0h,000h,001h,008h,003h	; 4737
	defb 03ah,0b0h,002h,001h,010h,004h	; 473d
	defb 038h,040h,002h,001h,002h,004h	; 4743
	defb 026h,0b0h,000h,000h,005h,003h	; 4749
	defb 006h,050h,001h,000h,003h,005h	; 474f
	defb 024h,070h,000h,000h,003h,006h	; 4755
	defb 009h	; 475b
	defb 032h,050h,026h,003h	; 475c
	defb 036h,060h,027h,004h	; 4760
	defb 006h,090h,028h,006h	; 4764
	defb 018h,090h,028h,006h	; 4768
	defb 010h,070h,029h,005h	; 476c
	defb 01eh,050h,00eh,005h	; 4770
	defb 012h,080h,022h,004h	; 4774
	defb 010h,090h,023h,004h	; 4778
	defb 024h,0a0h,00ch,006h	; 477c
	defb 002h	; 4780
	defb 002h,001h,000h,028h,080h,024h,02ch,020h	; 4781  ...(.$, 
	defb 005h,0ffh,000h,028h,060h,020h,02eh,030h	; 4789  ...(` .0
	defb 000h	; 4791
	defb 000h	; 4792
	defb 000h	; 4793
	defb 000h	; 4794
	defb 003h	; 4795
	defb 014h,000h,001h,014h,098h	; 4796
	defb 014h,000h,001h,012h,098h	; 479b
	defb 014h,000h,001h,010h,098h	; 47a0
	defb 000h	; 47a5
	defb 002h	; 47a6
	defb 02ch,050h,004h,000h,001h,046h	; 47a7
	defb 002h,048h,006h,00eh,001h,045h	; 47ad

; ----------------------------------------------------------------------
; DATOS pantalla_04_04: Columna 4, fila 4: 1 enemigos, 2 dardos, 1 ascensores,
;   1 rayos, 2 cerrojos
;   0x47b3..0x482e  (123 bytes)
DATA_pantalla_04_04:
	defb 004h,004h,07bh	; 47b3
	defb 008h	; 47b6
	defb 000h,0b0h,003h,001h,002h,007h	; 47b7
	defb 000h,050h,000h,001h,002h,007h	; 47bd
	defb 004h,040h,001h,000h,003h,007h	; 47c3
	defb 024h,040h,000h,000h,007h,007h	; 47c9
	defb 03ch,070h,000h,001h,003h,007h	; 47cf
	defb 03ch,0b0h,000h,001h,003h,007h	; 47d5
	defb 010h,0b0h,000h,000h,00bh,007h	; 47db
	defb 02ch,070h,002h,000h,006h,006h	; 47e1
	defb 006h	; 47e7
	defb 004h,088h,000h,007h	; 47e8
	defb 00eh,0a0h,010h,006h	; 47ec
	defb 032h,0a0h,008h,007h	; 47f0
	defb 032h,078h,009h,007h	; 47f4
	defb 03ah,068h,006h,007h	; 47f8
	defb 012h,060h,024h,006h	; 47fc
	defb 001h	; 4800
	defb 00ch,0ffh,000h,00ch,050h,004h,018h,020h	; 4801  ....P.. 
	defb 000h	; 4809
	defb 002h	; 480a
	defb 002h,036h,068h,000h	; 480b
	defb 000h,006h,088h,01eh	; 480f
	defb 001h	; 4813
	defb 000h,001h,028h,060h,024h,038h	; 4814
	defb 001h	; 481a
	defb 001h,00ah,032h,098h,078h	; 481b
	defb 000h	; 4820
	defb 002h	; 4821
	defb 002h,022h,090h	; 4822
	defb 001h,016h,0a0h,001h	; 4825
	defb 001h,03ah,098h,002h	; 4829
	defb 000h	; 482d

; ----------------------------------------------------------------------
; DATOS pantalla_02_03: Columna 2, fila 3: 1 enemigos, 1 ascensores, 1 objetos
;   0x482e..0x486b  (61 bytes)
DATA_pantalla_02_03:
	defb 002h,003h,03dh	; 482e
	defb 004h	; 4831
	defb 010h,038h,007h,003h,00bh,007h	; 4832
	defb 03ch,038h,008h,002h,00bh,007h	; 4838
	defb 014h,038h,002h,000h,008h,006h	; 483e
	defb 02ch,038h,002h,000h,008h,006h	; 4844
	defb 001h	; 484a
	defb 026h,090h,01dh,007h	; 484b
	defb 001h	; 484f
	defb 005h,0ffh,000h,026h,060h,01eh,02ch,030h	; 4850  ...&`.,0
	defb 000h	; 4858
	defb 000h	; 4859
	defb 001h	; 485a
	defb 000h,001h,024h,050h,01ah,032h	; 485b
	defb 000h	; 4861
	defb 000h	; 4862
	defb 000h	; 4863
	defb 001h	; 4864
	defb 026h,080h,010h,013h,001h,046h	; 4865

; ----------------------------------------------------------------------
; DATOS pantalla_02_04: Columna 2, fila 4: 2 enemigos, 1 dardos, 3 cerrojos
;   0x486b..0x48df  (116 bytes)
DATA_pantalla_02_04:
	defb 002h,004h,074h	; 486b
	defb 008h	; 486e
	defb 010h,0b0h,000h,000h,005h,006h	; 486f
	defb 02ch,0a0h,002h,000h,001h,005h	; 4875
	defb 02ch,0b0h,000h,000h,004h,006h	; 487b
	defb 03ch,0b0h,000h,001h,003h,006h	; 4881
	defb 03ch,070h,000h,001h,003h,006h	; 4887
	defb 010h,0a0h,003h,001h,003h,005h	; 488d
	defb 010h,040h,001h,000h,002h,006h	; 4893
	defb 028h,040h,001h,000h,003h,006h	; 4899
	defb 005h	; 489f
	defb 022h,060h,00dh,005h	; 48a0
	defb 02ch,078h,017h,006h	; 48a4
	defb 014h,080h,010h,006h	; 48a8
	defb 01ah,080h,00eh,006h	; 48ac
	defb 014h,068h,000h,007h	; 48b0
	defb 002h	; 48b4
	defb 00dh,001h,000h,018h,050h,016h,01ch,020h	; 48b5  ....P.. 
	defb 005h,0feh,000h,02eh,088h,02ah,036h,030h	; 48bd  .....*60
	defb 000h	; 48c5
	defb 001h	; 48c6
	defb 000h,016h,068h,038h	; 48c7
	defb 000h	; 48cb
	defb 000h	; 48cc
	defb 000h	; 48cd
	defb 003h	; 48ce
	defb 003h,022h,0a0h	; 48cf
	defb 001h,032h,0a0h,001h	; 48d2
	defb 001h,016h,0a0h,001h	; 48d6
	defb 001h,014h,050h,000h	; 48da
	defb 000h	; 48de

; ----------------------------------------------------------------------
; DATOS pantalla_04_01: Columna 4, fila 1: 3 enemigos
;   0x48df..0x4926  (71 bytes)
DATA_pantalla_04_01:
	defb 004h,001h,047h	; 48df
	defb 005h	; 48e2
	defb 000h,0b0h,003h,001h,004h,005h	; 48e3
	defb 00ah,078h,001h,000h,004h,004h	; 48e9
	defb 01ah,098h,000h,000h,003h,005h	; 48ef
	defb 01ah,040h,001h,000h,002h,005h	; 48f5
	defb 03ch,0b0h,003h,001h,004h,006h	; 48fb
	defb 001h	; 4901
	defb 02ch,058h,02ah,006h	; 4902
	defb 003h	; 4906
	defb 006h,001h,000h,01ah,068h,004h,038h,020h	; 4907  ....h.8 
	defb 002h,001h,000h,01ch,088h,00ah,026h,020h	; 490f  ......& 
	defb 005h,002h,001h,02ah,090h,0a8h,078h,030h	; 4917  ...*..x0
	defb 000h	; 491f
	defb 000h	; 4920
	defb 000h	; 4921
	defb 000h	; 4922
	defb 000h	; 4923
	defb 000h	; 4924
	defb 000h	; 4925

; ----------------------------------------------------------------------
; DATOS pantalla_04_02: Columna 4, fila 2: 2 enemigos, 1 ascensores, 3 fuegos,
;   2 cerrojos
;   0x4926..0x4997  (113 bytes)
DATA_pantalla_04_02:
	defb 004h,002h,071h	; 4926
	defb 004h	; 4929
	defb 000h,0b0h,003h,001h,004h,007h	; 492a
	defb 004h,038h,002h,000h,018h,006h	; 4930
	defb 03ch,0b0h,003h,001h,004h,007h	; 4936
	defb 01ah,0b0h,001h,000h,002h,007h	; 493c
	defb 007h	; 4942
	defb 016h,0a0h,00dh,007h	; 4943
	defb 00ch,080h,027h,007h	; 4947
	defb 004h,050h,00eh,007h	; 494b
	defb 01ch,080h,02bh,007h	; 494f
	defb 038h,080h,017h,007h	; 4953
	defb 01eh,048h,022h,005h	; 4957
	defb 01ch,058h,023h,005h	; 495b
	defb 002h	; 495f
	defb 00bh,0ffh,000h,026h,058h,022h,030h,020h	; 4960  ...&X"0 
	defb 00ch,001h,000h,022h,090h,01ch,02eh,020h	; 4968  ..."... 
	defb 000h	; 4970
	defb 000h	; 4971
	defb 001h	; 4972
	defb 000h,001h,028h,080h,024h,02eh	; 4973
	defb 000h	; 4979
	defb 003h	; 497a
	defb 014h,000h,001h,020h,060h	; 497b
	defb 014h,000h,001h,01eh,060h	; 4980
	defb 014h,000h,001h,01ch,060h	; 4985
	defb 002h	; 498a
	defb 002h,010h,068h	; 498b
	defb 001h,004h,070h,000h	; 498e
	defb 001h,030h,0b0h,001h	; 4992
	defb 000h	; 4996

; ----------------------------------------------------------------------
; DATOS pantalla_05_02: Columna 5, fila 2: 1 enemigos, 1 objetos
;   0x4997..0x49d4  (61 bytes)
DATA_pantalla_05_02:
	defb 005h,002h,03dh	; 4997
	defb 005h	; 499a
	defb 010h,038h,007h,003h,00bh,007h	; 499b
	defb 03ch,038h,008h,002h,00bh,007h	; 49a1
	defb 014h,038h,002h,000h,007h,006h	; 49a7
	defb 02ah,038h,002h,000h,009h,005h	; 49ad
	defb 02eh,040h,002h,000h,002h,004h	; 49b3
	defb 001h	; 49b9
	defb 026h,090h,01dh,007h	; 49ba
	defb 001h	; 49be
	defb 00ah,000h,000h,028h,0b0h,000h,000h,080h	; 49bf  ...(....
	defb 000h	; 49c7
	defb 000h	; 49c8
	defb 000h	; 49c9
	defb 000h	; 49ca
	defb 000h	; 49cb
	defb 000h	; 49cc
	defb 001h	; 49cd
	defb 026h,080h,012h,00fh,001h,046h	; 49ce

; ----------------------------------------------------------------------
; DATOS pantalla_05_03: Columna 5, fila 3: 1 enemigos, 2 caen, 1 dardos, 1
;   ascensores, 2 cerrojos, 1 objetos
;   0x49d4..0x4a50  (124 bytes)
DATA_pantalla_05_03:
	defb 005h,003h,07ch	; 49d4
	defb 009h	; 49d7
	defb 010h,0b0h,003h,001h,004h,004h	; 49d8
	defb 014h,0b0h,002h,000h,014h,005h	; 49de
	defb 014h,0a8h,002h,000h,014h,004h	; 49e4
	defb 03ch,0b0h,003h,001h,004h,004h	; 49ea
	defb 01ch,040h,000h,000h,008h,004h	; 49f0
	defb 01ch,058h,002h,000h,002h,005h	; 49f6
	defb 020h,060h,002h,000h,004h,005h	; 49fc
	defb 02ch,058h,002h,000h,006h,006h	; 4a02
	defb 022h,088h,002h,000h,002h,005h	; 4a08
	defb 002h	; 4a0e
	defb 038h,060h,00dh,005h	; 4a0f
	defb 014h,068h,000h,007h	; 4a13
	defb 001h	; 4a17
	defb 00dh,0ffh,000h,028h,050h,020h,038h,020h	; 4a18  ...(P 8 
	defb 002h	; 4a20
	defb 000h,02eh,0a0h,000h,0a0h,068h,003h	; 4a21
	defb 000h,032h,0a0h,000h,0a0h,068h,003h	; 4a28
	defb 001h	; 4a2f
	defb 000h,016h,068h,02ah	; 4a30
	defb 001h	; 4a34
	defb 000h,0ffh,018h,078h,014h,02ah	; 4a35
	defb 000h	; 4a3b
	defb 000h	; 4a3c
	defb 002h	; 4a3d
	defb 002h,026h,0a0h	; 4a3e
	defb 001h,014h,098h,000h	; 4a41
	defb 001h,03ah,080h,002h	; 4a45
	defb 001h	; 4a49
	defb 038h,090h,014h,006h,001h,046h	; 4a4a

; ----------------------------------------------------------------------
; DATOS pantalla_05_04: Columna 5, fila 4: 4 enemigos, 2 caen, 1 dardos, 1
;   fuegos
;   0x4a50..0x4ad8  (136 bytes)
DATA_pantalla_05_04:
	defb 005h,004h,088h	; 4a50
	defb 00ah	; 4a53
	defb 004h,040h,001h,000h,007h,005h	; 4a54
	defb 000h,070h,003h,001h,002h,004h	; 4a5a
	defb 000h,0b0h,000h,001h,003h,004h	; 4a60
	defb 004h,0b0h,001h,000h,002h,005h	; 4a66
	defb 01ch,0b0h,001h,000h,004h,005h	; 4a6c
	defb 03ch,0b0h,003h,001h,004h,004h	; 4a72
	defb 018h,090h,002h,000h,004h,005h	; 4a78
	defb 02ch,060h,000h,000h,002h,006h	; 4a7e
	defb 00eh,068h,002h,000h,004h,005h	; 4a84
	defb 020h,070h,000h,000h,002h,004h	; 4a8a
	defb 002h	; 4a90
	defb 004h,088h,000h,007h	; 4a91
	defb 034h,090h,012h,003h	; 4a95
	defb 004h	; 4a99
	defb 006h,001h,000h,010h,080h,008h,018h,020h	; 4a9a  ....... 
	defb 00ch,001h,000h,00eh,050h,004h,018h,020h	; 4aa2  ....P.. 
	defb 007h,001h,000h,022h,048h,01ah,026h,008h	; 4aaa  ..."H.&.
	defb 007h,001h,000h,02eh,048h,028h,032h,008h	; 4ab2  ....H(2.
	defb 002h	; 4aba
	defb 000h,02ch,0a0h,000h,0a0h,070h,005h	; 4abb
	defb 000h,030h,0a0h,000h,0a0h,070h,005h	; 4ac2
	defb 001h	; 4ac9
	defb 000h,006h,088h,028h	; 4aca
	defb 000h	; 4ace
	defb 000h	; 4acf
	defb 001h	; 4ad0
	defb 014h,001h,001h,024h,080h	; 4ad1
	defb 000h	; 4ad6
	defb 000h	; 4ad7

; ----------------------------------------------------------------------
; DATOS pantalla_03_04: Columna 3, fila 4: 1 dardos, 1 rayos, 4 fuegos
;   0x4ad8..0x4b38  (96 bytes)
DATA_pantalla_03_04:
	defb 003h,004h,060h	; 4ad8
	defb 007h	; 4adb
	defb 000h,050h,003h,000h,010h,007h	; 4adc
	defb 000h,070h,001h,001h,002h,007h	; 4ae2
	defb 010h,070h,001h,001h,002h,007h	; 4ae8
	defb 020h,070h,001h,001h,002h,007h	; 4aee
	defb 030h,080h,001h,001h,003h,007h	; 4af4
	defb 03ch,0b0h,000h,001h,004h,006h	; 4afa
	defb 000h,0b0h,000h,001h,003h,007h	; 4b00
	defb 003h	; 4b06
	defb 03ah,088h,006h,046h	; 4b07
	defb 03ah,090h,01ch,046h	; 4b0b
	defb 004h,090h,01bh,046h	; 4b0f
	defb 000h	; 4b13
	defb 000h	; 4b14
	defb 001h	; 4b15
	defb 002h,036h,088h,004h	; 4b16
	defb 000h	; 4b1a
	defb 001h	; 4b1b
	defb 000h,014h,006h,090h,03ah	; 4b1c
	defb 004h	; 4b21
	defb 014h,001h,001h,00ah,060h	; 4b22
	defb 014h,001h,001h,01ah,060h	; 4b27
	defb 014h,001h,001h,022h,080h	; 4b2c
	defb 014h,001h,001h,02ah,060h	; 4b31
	defb 000h	; 4b36
	defb 000h	; 4b37

; ----------------------------------------------------------------------
; DATOS pantalla_01_06: Columna 1, fila 6: 2 enemigos, 1 rayos
;   0x4b38..0x4b96  (94 bytes)
DATA_pantalla_01_06:
	defb 001h,006h,05eh	; 4b38
	defb 006h	; 4b3b
	defb 02eh,038h,00ah,002h,010h,007h	; 4b3c
	defb 03ch,060h,000h,001h,003h,004h	; 4b42
	defb 030h,0b0h,000h,000h,004h,006h	; 4b48
	defb 034h,0a0h,000h,000h,002h,006h	; 4b4e
	defb 03ch,0a0h,000h,001h,002h,005h	; 4b54
	defb 01eh,0b0h,000h,000h,003h,005h	; 4b5a
	defb 006h	; 4b60
	defb 018h,0a0h,01bh,007h	; 4b61
	defb 032h,0a0h,01ch,007h	; 4b65
	defb 032h,038h,00ch,007h	; 4b69
	defb 038h,050h,00dh,005h	; 4b6d
	defb 000h,098h,001h,047h	; 4b71
	defb 00ah,070h,001h,047h	; 4b75
	defb 002h	; 4b79
	defb 005h,002h,000h,024h,098h,01ch,02ch,030h	; 4b7a  ...$..,0
	defb 005h,002h,000h,032h,060h,02ch,036h,030h	; 4b82  ...2`,60
	defb 000h	; 4b8a
	defb 000h	; 4b8b
	defb 000h	; 4b8c
	defb 001h	; 4b8d
	defb 000h,014h,01ah,0a0h,032h	; 4b8e
	defb 000h	; 4b93
	defb 000h	; 4b94
	defb 000h	; 4b95

; ----------------------------------------------------------------------
; DATOS pantalla_01_07: Columna 1, fila 7: 1 enemigos, 1 fuegos
;   0x4b96..0x4bdc  (70 bytes)
DATA_pantalla_01_07:
	defb 001h,007h,046h	; 4b96
	defb 004h	; 4b99
	defb 030h,0b0h,003h,001h,004h,005h	; 4b9a
	defb 03ch,0b0h,000h,001h,002h,005h	; 4ba0
	defb 03ch,080h,000h,001h,004h,005h	; 4ba6
	defb 034h,040h,000h,000h,003h,005h	; 4bac
	defb 005h	; 4bb2
	defb 038h,0a0h,00dh,005h	; 4bb3
	defb 034h,080h,00eh,005h	; 4bb7
	defb 004h,0a0h,001h,047h	; 4bbb
	defb 01ch,078h,001h,047h	; 4bbf
	defb 00eh,060h,001h,047h	; 4bc3
	defb 001h	; 4bc7
	defb 00bh,002h,001h,038h,068h,090h,050h,020h	; 4bc8  ...8h.P 
	defb 000h	; 4bd0
	defb 000h	; 4bd1
	defb 000h	; 4bd2
	defb 000h	; 4bd3
	defb 001h	; 4bd4
	defb 014h,001h,001h,034h,050h	; 4bd5
	defb 000h	; 4bda
	defb 000h	; 4bdb

; ----------------------------------------------------------------------
; DATOS pantalla_02_07: Columna 2, fila 7: 2 enemigos, 1 objetos
;   0x4bdc..0x4c47  (107 bytes)
DATA_pantalla_02_07:
	defb 002h,007h,06bh	; 4bdc
	defb 00ah	; 4bdf
	defb 000h,0b0h,001h,000h,008h,006h	; 4be0
	defb 000h,0a0h,000h,001h,007h,006h	; 4be6
	defb 004h,040h,000h,000h,00eh,005h	; 4bec
	defb 004h,050h,000h,000h,003h,006h	; 4bf2
	defb 004h,060h,000h,000h,002h,006h	; 4bf8
	defb 028h,050h,000h,000h,005h,006h	; 4bfe
	defb 03ch,060h,000h,001h,003h,005h	; 4c04
	defb 03ch,0a0h,000h,001h,002h,006h	; 4c0a
	defb 010h,068h,002h,000h,005h,005h	; 4c10
	defb 020h,070h,000h,002h,002h,006h	; 4c16
	defb 003h	; 4c1c
	defb 016h,0a0h,00eh,006h	; 4c1d
	defb 01eh,0a0h,013h,006h	; 4c21
	defb 02eh,070h,02ch,006h	; 4c25
	defb 002h	; 4c29
	defb 002h,001h,000h,02eh,060h,028h,038h,020h	; 4c2a  ....`(8 
	defb 005h,002h,001h,028h,080h,0a0h,070h,030h	; 4c32  ...(..p0
	defb 000h	; 4c3a
	defb 000h	; 4c3b
	defb 000h	; 4c3c
	defb 000h	; 4c3d
	defb 000h	; 4c3e
	defb 000h	; 4c3f
	defb 001h	; 4c40
	defb 01ah,0a0h,016h,005h,001h,046h	; 4c41

; ----------------------------------------------------------------------
; DATOS pantalla_04_00: Columna 4, fila 0: 1 enemigos, 1 objetos
;   0x4c47..0x4c82  (59 bytes)
DATA_pantalla_04_00:
	defb 004h,000h,03bh	; 4c47
	defb 002h	; 4c4a
	defb 000h,038h,007h,003h,00fh,007h	; 4c4b
	defb 03ch,038h,008h,002h,00fh,007h	; 4c51
	defb 005h	; 4c57
	defb 00eh,040h,02dh,007h	; 4c58
	defb 00eh,050h,003h,007h	; 4c5c
	defb 02ah,040h,02dh,007h	; 4c60
	defb 02eh,050h,003h,007h	; 4c64
	defb 01eh,0b0h,01dh,007h	; 4c68
	defb 001h	; 4c6c
	defb 005h,002h,000h,01ch,050h,012h,028h,030h	; 4c6d  ....P.(0
	defb 000h	; 4c75
	defb 000h	; 4c76
	defb 000h	; 4c77
	defb 000h	; 4c78
	defb 000h	; 4c79
	defb 000h	; 4c7a
	defb 001h	; 4c7b
	defb 01ah,090h,018h,00bh,001h,046h	; 4c7c

; ----------------------------------------------------------------------
; DATOS pantalla_03_07: Columna 3, fila 7: 2 enemigos, 3 fuegos, 1 objetos
;   0x4c82..0x4d24  (162 bytes)
DATA_pantalla_03_07:
	defb 003h,007h,0a2h	; 4c82
	defb 00ah	; 4c85
	defb 000h,060h,002h,001h,004h,005h	; 4c86
	defb 000h,0b0h,002h,001h,006h,005h	; 4c8c
	defb 002h,0b0h,002h,000h,01dh,006h	; 4c92
	defb 000h,040h,000h,000h,009h,005h	; 4c98
	defb 024h,050h,002h,001h,004h,006h	; 4c9e
	defb 022h,050h,002h,001h,002h,005h	; 4ca4
	defb 006h,060h,000h,000h,00bh,007h	; 4caa
	defb 02eh,040h,001h,000h,002h,006h	; 4cb0
	defb 03eh,070h,002h,001h,008h,005h	; 4cb6
	defb 006h,078h,002h,001h,003h,004h	; 4cbc
	defb 00dh	; 4cc2
	defb 03ch,0b0h,00dh,006h	; 4cc3
	defb 03ah,070h,004h,005h	; 4cc7
	defb 036h,050h,02eh,006h	; 4ccb
	defb 032h,080h,00eh,006h	; 4ccf
	defb 008h,080h,02fh,006h	; 4cd3
	defb 008h,098h,030h,006h	; 4cd7
	defb 00ch,088h,031h,003h	; 4cdb
	defb 010h,080h,032h,003h	; 4cdf
	defb 022h,080h,032h,003h	; 4ce3
	defb 026h,080h,033h,005h	; 4ce7
	defb 02ah,098h,034h,005h	; 4ceb
	defb 014h,098h,035h,006h	; 4cef
	defb 01eh,098h,035h,006h	; 4cf3
	defb 002h	; 4cf7
	defb 00bh,002h,001h,02eh,088h,0a8h,070h,020h	; 4cf8  ......p 
	defb 009h,0feh,001h,036h,070h,0a8h,060h,020h	; 4d00  ...6p.` 
	defb 000h	; 4d08
	defb 000h	; 4d09
	defb 000h	; 4d0a
	defb 000h	; 4d0b
	defb 003h	; 4d0c
	defb 014h,000h,001h,014h,0a0h	; 4d0d
	defb 014h,000h,001h,01eh,0a0h	; 4d12
	defb 014h,001h,001h,016h,050h	; 4d17
	defb 000h	; 4d1c
	defb 001h	; 4d1d
	defb 01ch,050h,004h,000h,001h,046h	; 4d1e

; ----------------------------------------------------------------------
; DATOS pantalla_03_08: Columna 3, fila 8: 3 enemigos, 1 dardos, 1 fuegos
;   0x4d24..0x4da6  (130 bytes)
DATA_pantalla_03_08:
	defb 003h,008h,082h	; 4d24
	defb 00ch	; 4d27
	defb 000h,040h,001h,000h,008h,005h	; 4d28
	defb 000h,060h,000h,001h,002h,005h	; 4d2e
	defb 012h,060h,003h,000h,003h,003h	; 4d34
	defb 01eh,050h,000h,000h,004h,005h	; 4d3a
	defb 03ch,060h,000h,001h,002h,006h	; 4d40
	defb 000h,0a0h,000h,001h,003h,006h	; 4d46
	defb 004h,0a0h,000h,001h,002h,005h	; 4d4c
	defb 008h,0a0h,000h,000h,002h,003h	; 4d52
	defb 000h,0b0h,001h,000h,005h,006h	; 4d58
	defb 030h,0b0h,001h,000h,002h,005h	; 4d5e
	defb 038h,0a0h,001h,001h,002h,004h	; 4d64
	defb 02eh,0a0h,002h,001h,002h,004h	; 4d6a
	defb 003h	; 4d70
	defb 02ch,090h,00eh,006h	; 4d71
	defb 026h,070h,02ch,006h	; 4d75
	defb 02eh,068h,018h,003h	; 4d79
	defb 003h	; 4d7d
	defb 00dh,001h,000h,024h,060h,01eh,02ah,020h	; 4d7e  ...$`.* 
	defb 00eh,001h,000h,014h,070h,012h,01ah,010h	; 4d86  ....p...
	defb 004h,0ffh,000h,008h,050h,004h,00eh,020h	; 4d8e  ....P.. 
	defb 000h	; 4d96
	defb 001h	; 4d97
	defb 002h,022h,068h,000h	; 4d98
	defb 000h	; 4d9c
	defb 000h	; 4d9d
	defb 001h	; 4d9e
	defb 014h,001h,001h,038h,050h	; 4d9f
	defb 000h	; 4da4
	defb 000h	; 4da5

; ----------------------------------------------------------------------
; DATOS pantalla_02_08: Columna 2, fila 8: 2 enemigos, 2 dardos
;   0x4da6..0x4e21  (123 bytes)
DATA_pantalla_02_08:
	defb 002h,008h,07bh	; 4da6
	defb 00bh	; 4da9
	defb 000h,050h,000h,001h,002h,007h	; 4daa
	defb 004h,040h,000h,000h,00dh,006h	; 4db0
	defb 038h,050h,000h,001h,002h,006h	; 4db6
	defb 03ch,060h,000h,001h,003h,007h	; 4dbc
	defb 03ch,0b0h,000h,001h,004h,006h	; 4dc2
	defb 038h,0b0h,000h,001h,003h,007h	; 4dc8
	defb 034h,0b0h,000h,001h,003h,006h	; 4dce
	defb 030h,0b0h,000h,001h,002h,006h	; 4dd4
	defb 000h,0b0h,000h,001h,002h,005h	; 4dda
	defb 004h,0b0h,000h,000h,00bh,007h	; 4de0
	defb 030h,090h,002h,000h,002h,005h	; 4de6
	defb 005h	; 4dec
	defb 016h,0a0h,016h,007h	; 4ded
	defb 01ah,050h,01eh,005h	; 4df1
	defb 03ah,058h,006h,002h	; 4df5
	defb 03ah,060h,006h,002h	; 4df9
	defb 02ah,0a0h,036h,007h	; 4dfd
	defb 002h	; 4e01
	defb 00eh,001h,000h,026h,048h,01eh,034h,010h	; 4e02  ...&H.4.
	defb 00ch,001h,000h,00ch,050h,004h,016h,020h	; 4e0a  ....P.. 
	defb 000h	; 4e12
	defb 002h	; 4e13
	defb 002h,036h,058h,000h	; 4e14
	defb 002h,036h,060h,000h	; 4e18
	defb 000h	; 4e1c
	defb 000h	; 4e1d
	defb 000h	; 4e1e
	defb 000h	; 4e1f
	defb 000h	; 4e20

; ----------------------------------------------------------------------
; DATOS pantalla_04_03: Columna 4, fila 3: 2 enemigos, 3 rayos, 1 objetos
;   0x4e21..0x4eaf  (142 bytes)
DATA_pantalla_04_03:
	defb 004h,003h,08eh	; 4e21
	defb 00ah	; 4e24
	defb 000h,0b0h,003h,001h,004h,006h	; 4e25
	defb 004h,0b0h,002h,000h,01ch,005h	; 4e2b
	defb 004h,0a8h,001h,000h,005h,006h	; 4e31
	defb 004h,098h,000h,000h,005h,005h	; 4e37
	defb 004h,088h,001h,000h,002h,005h	; 4e3d
	defb 004h,078h,000h,000h,002h,006h	; 4e43
	defb 010h,068h,002h,000h,00fh,006h	; 4e49
	defb 03ch,0b0h,003h,001h,004h,006h	; 4e4f
	defb 010h,038h,002h,000h,016h,005h	; 4e55
	defb 034h,058h,000h,003h,002h,006h	; 4e5b
	defb 008h	; 4e61
	defb 03ah,040h,01ch,047h	; 4e62
	defb 004h,040h,01bh,047h	; 4e66
	defb 00ch,078h,01bh,007h	; 4e6a
	defb 03ah,078h,01ch,007h	; 4e6e
	defb 022h,070h,009h,007h	; 4e72
	defb 022h,098h,008h,007h	; 4e76
	defb 02ah,088h,00dh,006h	; 4e7a
	defb 038h,098h,00dh,006h	; 4e7e
	defb 002h	; 4e82
	defb 005h,0feh,000h,01ch,058h,004h,02eh,030h	; 4e83  ....X..0
	defb 005h,002h,001h,02eh,090h,0a8h,088h,030h	; 4e8b  .......0
	defb 000h	; 4e93
	defb 000h	; 4e94
	defb 000h	; 4e95
	defb 003h	; 4e96
	defb 001h,014h,022h,090h,070h	; 4e97
	defb 000h,00ah,00eh,078h,03ah	; 4e9c
	defb 000h,01eh,006h,040h,03ah	; 4ea1
	defb 000h	; 4ea6
	defb 000h	; 4ea7
	defb 001h	; 4ea8
	defb 014h,088h,01ah,00ah,001h,046h	; 4ea9

; ----------------------------------------------------------------------
; DATOS pantalla_04_05: Columna 4, fila 5: 2 enemigos, 2 ascensores
;   0x4eaf..0x4f28  (121 bytes)
DATA_pantalla_04_05:
	defb 004h,005h,079h	; 4eaf
	defb 008h	; 4eb2
	defb 000h,0b0h,000h,000h,007h,002h	; 4eb3
	defb 000h,0a0h,003h,001h,003h,002h	; 4eb9
	defb 000h,040h,000h,000h,005h,002h	; 4ebf
	defb 01ch,040h,000h,000h,008h,003h	; 4ec5
	defb 03ch,060h,000h,001h,003h,003h	; 4ecb
	defb 024h,0b0h,000h,000h,006h,002h	; 4ed1
	defb 03ch,0b0h,000h,001h,003h,002h	; 4ed7
	defb 03ch,080h,002h,000h,002h,004h	; 4edd
	defb 008h	; 4ee3
	defb 008h,0a0h,037h,006h	; 4ee4
	defb 022h,0a0h,010h,003h	; 4ee8
	defb 022h,080h,010h,003h	; 4eec
	defb 026h,088h,01fh,005h	; 4ef0
	defb 034h,050h,01eh,004h	; 4ef4
	defb 020h,050h,01eh,004h	; 4ef8
	defb 034h,070h,00ch,004h	; 4efc
	defb 00ah,060h,00dh,004h	; 4f00
	defb 002h	; 4f04
	defb 005h,002h,000h,014h,0a0h,00eh,01ch,030h	; 4f05  .......0
	defb 004h,001h,000h,00ah,050h,004h,010h,020h	; 4f0d  ....P.. 
	defb 000h	; 4f15
	defb 000h	; 4f16
	defb 002h	; 4f17
	defb 000h,0ffh,012h,070h,00eh,022h	; 4f18
	defb 000h,001h,016h,090h,00eh,022h	; 4f1e
	defb 000h	; 4f24
	defb 000h	; 4f25
	defb 000h	; 4f26
	defb 000h	; 4f27

; ----------------------------------------------------------------------
; DATOS pantalla_03_05: Columna 3, fila 5: 2 enemigos, 2 caen, 1 ascensores, 3
;   objetos
;   0x4f28..0x4fb1  (137 bytes)
DATA_pantalla_03_05:
	defb 003h,005h,089h	; 4f28
	defb 009h	; 4f2b
	defb 000h,070h,003h,001h,002h,004h	; 4f2c
	defb 004h,040h,001h,000h,003h,006h	; 4f32
	defb 028h,040h,001h,000h,003h,005h	; 4f38
	defb 030h,050h,001h,000h,002h,005h	; 4f3e
	defb 03ch,0a0h,000h,001h,005h,006h	; 4f44
	defb 000h,0b0h,001h,000h,008h,005h	; 4f4a
	defb 000h,0a0h,000h,001h,002h,003h	; 4f50
	defb 01ch,0a0h,000h,000h,003h,004h	; 4f56
	defb 00ch,060h,002h,000h,004h,005h	; 4f5c
	defb 004h	; 4f62
	defb 006h,0a0h,037h,007h	; 4f63
	defb 014h,0a0h,037h,007h	; 4f67
	defb 01ch,078h,02ah,005h	; 4f6b
	defb 034h,0a0h,025h,005h	; 4f6f
	defb 002h	; 4f73
	defb 006h,0ffh,000h,00ch,070h,004h,010h,020h	; 4f74  ....p.. 
	defb 00fh,001h,000h,00ah,058h,006h,018h,030h	; 4f7c  ....X..0
	defb 002h	; 4f84
	defb 000h,028h,0a0h,002h,0a0h,050h,006h	; 4f85
	defb 000h,02ch,0a0h,002h,0a0h,058h,006h	; 4f8c
	defb 000h	; 4f93
	defb 001h	; 4f94
	defb 000h,001h,010h,080h,00ah,018h	; 4f95
	defb 000h	; 4f9b
	defb 000h	; 4f9c
	defb 000h	; 4f9d
	defb 003h	; 4f9e
	defb 02ch,048h,006h,00eh,001h,046h	; 4f9f
	defb 02eh,048h,006h,00eh,001h,045h	; 4fa5
	defb 030h,060h,00eh,000h,001h,044h	; 4fab

; ----------------------------------------------------------------------
; DATOS pantalla_03_06: Columna 3, fila 6: 1 enemigos, 3 dardos, 1 objetos
;   0x4fb1..0x5028  (119 bytes)
DATA_pantalla_03_06:
	defb 003h,006h,077h	; 4fb1
	defb 00ah	; 4fb4
	defb 000h,050h,003h,000h,010h,007h	; 4fb5
	defb 000h,0b0h,000h,000h,007h,006h	; 4fbb
	defb 000h,0a0h,000h,001h,003h,006h	; 4fc1
	defb 004h,0a0h,000h,000h,005h,006h	; 4fc7
	defb 004h,090h,000h,000h,002h,006h	; 4fcd
	defb 028h,0b0h,000h,000h,002h,007h	; 4fd3
	defb 030h,0b0h,003h,000h,004h,007h	; 4fd9
	defb 03ch,090h,003h,001h,002h,007h	; 4fdf
	defb 028h,070h,000h,000h,002h,005h	; 4fe5
	defb 010h,070h,000h,000h,002h,005h	; 4feb
	defb 005h	; 4ff1
	defb 026h,0a0h,010h,007h	; 4ff2
	defb 028h,0a0h,011h,007h	; 4ff6
	defb 03ah,088h,006h,007h	; 4ffa
	defb 03ah,058h,006h,007h	; 4ffe
	defb 01eh,080h,00dh,005h	; 5002
	defb 001h	; 5006
	defb 00ch,0ffh,000h,012h,080h,010h,014h,020h	; 5007  ....... 
	defb 000h	; 500f
	defb 003h	; 5010
	defb 001h,028h,098h,080h	; 5011
	defb 002h,036h,088h,00ch	; 5015
	defb 002h,036h,058h,000h	; 5019
	defb 000h	; 501d
	defb 000h	; 501e
	defb 000h	; 501f
	defb 000h	; 5020
	defb 001h	; 5021
	defb 02ch,078h,006h,00eh,001h,046h	; 5022

; ----------------------------------------------------------------------
; DATOS pantalla_01_05: Columna 1, fila 5: 2 enemigos, 1 caen, 1 dardos, 1
;   rayos, 1 objetos
;   0x5028..0x50b3  (139 bytes)
DATA_pantalla_01_05:
	defb 001h,005h,08bh	; 5028
	defb 00ah	; 502b
	defb 010h,0b0h,003h,001h,004h,005h	; 502c
	defb 014h,0b0h,000h,000h,003h,005h	; 5032
	defb 020h,0b0h,002h,001h,002h,006h	; 5038
	defb 028h,0b0h,000h,000h,005h,005h	; 503e
	defb 03ch,0b0h,003h,001h,004h,004h	; 5044
	defb 038h,050h,000h,001h,002h,004h	; 504a
	defb 020h,040h,001h,000h,003h,005h	; 5050
	defb 01eh,040h,002h,001h,002h,006h	; 5056
	defb 024h,060h,001h,000h,002h,005h	; 505c
	defb 01ah,070h,002h,000h,004h,005h	; 5062
	defb 007h	; 5068
	defb 026h,0a0h,00ch,006h	; 5069
	defb 014h,098h,000h,007h	; 506d
	defb 014h,068h,01bh,007h	; 5071
	defb 028h,070h,00dh,006h	; 5075
	defb 030h,070h,027h,006h	; 5079
	defb 022h,090h,00eh,005h	; 507d
	defb 026h,068h,01ch,007h	; 5081
	defb 002h	; 5085
	defb 002h,001h,000h,026h,050h,01eh,034h,020h	; 5086  ...&P.4 
	defb 009h,001h,000h,02ch,080h,024h,030h,020h	; 508e  ...,.$0 
	defb 001h	; 5096
	defb 000h,038h,0a0h,004h,0a0h,060h,005h	; 5097
	defb 001h	; 509e
	defb 000h,016h,098h,034h	; 509f
	defb 000h	; 50a3
	defb 001h	; 50a4
	defb 000h,014h,016h,068h,026h	; 50a5
	defb 000h	; 50aa
	defb 000h	; 50ab
	defb 001h	; 50ac
	defb 02ch,070h,008h,000h,001h,046h	; 50ad

; ----------------------------------------------------------------------
; DATOS pantalla_05_07: Columna 5, fila 7: 3 enemigos, 1 fuegos, 1 objetos
;   0x50b3..0x5129  (118 bytes)
DATA_pantalla_05_07:
	defb 005h,007h,076h	; 50b3
	defb 007h	; 50b6
	defb 000h,0b0h,003h,001h,004h,006h	; 50b7
	defb 004h,040h,000h,000h,00fh,005h	; 50bd
	defb 004h,0b0h,000h,000h,003h,006h	; 50c3
	defb 010h,0b0h,002h,001h,002h,006h	; 50c9
	defb 01ah,0b0h,002h,001h,002h,006h	; 50cf
	defb 01ch,0b0h,001h,000h,004h,005h	; 50d5
	defb 03ch,0b0h,000h,001h,005h,005h	; 50db
	defb 007h	; 50e1
	defb 006h,088h,01fh,007h	; 50e2
	defb 014h,050h,01eh,006h	; 50e6
	defb 014h,060h,020h,005h	; 50ea
	defb 036h,0a0h,036h,007h	; 50ee
	defb 022h,090h,016h,004h	; 50f2
	defb 01ah,078h,00dh,007h	; 50f6
	defb 018h,0a0h,00ch,006h	; 50fa
	defb 003h	; 50fe
	defb 006h,001h,000h,018h,088h,012h,01eh,020h	; 50ff  ....... 
	defb 00eh,001h,000h,024h,048h,018h,03ch,010h	; 5107  ...$H.<.
	defb 004h,0ffh,000h,026h,0a0h,022h,02ch,020h	; 510f  ...&.", 
	defb 000h	; 5117
	defb 000h	; 5118
	defb 000h	; 5119
	defb 000h	; 511a
	defb 001h	; 511b
	defb 014h,000h,001h,014h,068h	; 511c
	defb 000h	; 5121
	defb 001h	; 5122
	defb 006h,098h,004h,000h,001h,046h	; 5123

; ----------------------------------------------------------------------
; DATOS pantalla_04_08: Columna 4, fila 8: 2 enemigos, 1 ascensores, 2 fuegos,
;   3 objetos
;   0x5129..0x51ae  (133 bytes)
DATA_pantalla_04_08:
	defb 004h,008h,085h	; 5129
	defb 009h	; 512c
	defb 000h,050h,003h,000h,00fh,005h	; 512d
	defb 000h,0b0h,001h,000h,006h,005h	; 5133
	defb 000h,0a0h,000h,001h,002h,004h	; 5139
	defb 010h,0a0h,002h,000h,006h,006h	; 513f
	defb 030h,0b0h,003h,000h,004h,004h	; 5145
	defb 03ch,090h,002h,000h,002h,006h	; 514b
	defb 03ch,088h,002h,000h,002h,006h	; 5151
	defb 03ch,080h,000h,001h,005h,005h	; 5157
	defb 010h,070h,003h,000h,003h,004h	; 515d
	defb 004h	; 5163
	defb 000h,060h,00dh,004h	; 5164
	defb 01ch,060h,00eh,005h	; 5168
	defb 034h,060h,013h,005h	; 516c
	defb 038h,070h,015h,004h	; 5170
	defb 002h	; 5174
	defb 00bh,002h,001h,01ch,080h,0a0h,070h,020h	; 5175  ......p 
	defb 007h,0ffh,000h,030h,058h,02eh,032h,008h	; 517d  ...0X.2.
	defb 000h	; 5185
	defb 000h	; 5186
	defb 001h	; 5187
	defb 000h,001h,024h,090h,020h,02ch	; 5188
	defb 000h	; 518e
	defb 002h	; 518f
	defb 014h,001h,001h,012h,080h	; 5190
	defb 014h,001h,001h,016h,080h	; 5195
	defb 000h	; 519a
	defb 003h	; 519b
	defb 008h,0a0h,01ch,000h,001h,046h	; 519c
	defb 020h,060h,004h,000h,001h,045h	; 51a2
	defb 02ch,0a0h,01eh,007h,001h,044h	; 51a8

; ----------------------------------------------------------------------
; DATOS pantalla_01_04: Columna 1, fila 4: 1 enemigos, 1 objetos
;   0x51ae..0x51e9  (59 bytes)
DATA_pantalla_01_04:
	defb 001h,004h,03bh	; 51ae
	defb 004h	; 51b1
	defb 010h,038h,007h,003h,00bh,007h	; 51b2
	defb 03ch,038h,008h,002h,00bh,007h	; 51b8
	defb 02ah,038h,002h,000h,00ah,006h	; 51be
	defb 014h,038h,002h,000h,007h,005h	; 51c4
	defb 002h	; 51ca
	defb 026h,090h,01dh,007h	; 51cb
	defb 02ch,058h,00dh,006h	; 51cf
	defb 001h	; 51d3
	defb 00ah,000h,000h,028h,0b0h,000h,000h,080h	; 51d4  ...(....
	defb 000h	; 51dc
	defb 000h	; 51dd
	defb 000h	; 51de
	defb 000h	; 51df
	defb 000h	; 51e0
	defb 000h	; 51e1
	defb 001h	; 51e2
	defb 026h,080h,020h,002h,001h,046h	; 51e3

; ----------------------------------------------------------------------
; DATOS pantalla_02_06: Columna 2, fila 6: 2 enemigos, 1 rayos
;   0x51e9..0x524f  (102 bytes)
DATA_pantalla_02_06:
	defb 002h,006h,066h	; 51e9
	defb 006h	; 51ec
	defb 000h,040h,001h,000h,008h,005h	; 51ed
	defb 000h,050h,001h,000h,008h,006h	; 51f3
	defb 000h,060h,000h,000h,002h,005h	; 51f9
	defb 000h,0b0h,000h,001h,003h,005h	; 51ff
	defb 004h,0b0h,002h,000h,01ch,006h	; 5205
	defb 03ch,0b0h,000h,001h,004h,004h	; 520b
	defb 008h	; 5211
	defb 020h,0a8h,008h,007h	; 5212
	defb 020h,058h,009h,007h	; 5216
	defb 008h,088h,038h,006h	; 521a
	defb 00ah,0a8h,039h,006h	; 521e
	defb 016h,088h,03ah,006h	; 5222
	defb 028h,088h,038h,006h	; 5226
	defb 02ah,0a8h,039h,006h	; 522a
	defb 036h,088h,03ah,006h	; 522e
	defb 002h	; 5232
	defb 00ch,0ffh,000h,012h,060h,008h,01ch,020h	; 5233  ....`.. 
	defb 010h,001h,000h,02ah,060h,022h,03ah,030h	; 523b  ...*`":0
	defb 000h	; 5243
	defb 000h	; 5244
	defb 000h	; 5245
	defb 001h	; 5246
	defb 001h,014h,020h,0a0h,058h	; 5247
	defb 000h	; 524c
	defb 000h	; 524d
	defb 000h	; 524e

; ----------------------------------------------------------------------
; DATOS pantalla_02_09: Columna 2, fila 9: 3 enemigos, 1 ascensores, 1 rayos,
;   1 objetos
;   0x524f..0x52cf  (128 bytes)
DATA_pantalla_02_09:
	defb 002h,009h,080h	; 524f
	defb 009h	; 5252
	defb 000h,0b0h,003h,001h,004h,007h	; 5253
	defb 004h,0b0h,000h,000h,00eh,007h	; 5259
	defb 03ch,0b0h,000h,001h,002h,007h	; 525f
	defb 03ch,090h,002h,000h,002h,006h	; 5265
	defb 004h,040h,000h,000h,008h,007h	; 526b
	defb 024h,038h,002h,000h,004h,006h	; 5271
	defb 02ch,040h,000h,000h,005h,007h	; 5277
	defb 038h,050h,000h,000h,002h,007h	; 527d
	defb 03ch,068h,002h,000h,002h,006h	; 5283
	defb 005h	; 5289
	defb 03ch,060h,00eh,007h	; 528a
	defb 004h,060h,027h,007h	; 528e
	defb 004h,068h,01bh,006h	; 5292
	defb 03ah,068h,01ch,006h	; 5296
	defb 03ah,090h,006h,007h	; 529a
	defb 003h	; 529e
	defb 005h,0feh,000h,014h,088h,004h,03ah,030h	; 529f  ......:0
	defb 002h,001h,000h,008h,050h,004h,010h,020h	; 52a7  ....P.. 
	defb 007h,001h,000h,01ah,048h,014h,022h,008h	; 52af  ....H.".
	defb 000h	; 52b7
	defb 000h	; 52b8
	defb 001h	; 52b9
	defb 000h,001h,00eh,078h,004h,01eh	; 52ba
	defb 001h	; 52c0
	defb 000h,00ah,006h,068h,03ah	; 52c1
	defb 000h	; 52c6
	defb 000h	; 52c7
	defb 001h	; 52c8
	defb 004h,0a0h,022h,010h,001h,045h	; 52c9

; ----------------------------------------------------------------------
; DATOS pantalla_02_10: Columna 2, fila 10: 1 enemigos, 1 caen, 2 dardos, 2
;   ascensores, 2 rayos
;   0x52cf..0x536d  (158 bytes)
DATA_pantalla_02_10:
	defb 002h,00ah,09eh	; 52cf
	defb 00ch	; 52d2
	defb 004h,0b0h,004h,000h,008h,006h	; 52d3
	defb 000h,0b0h,005h,001h,007h,006h	; 52d9
	defb 000h,040h,006h,000h,008h,006h	; 52df
	defb 028h,040h,006h,000h,006h,006h	; 52e5
	defb 03ch,060h,005h,001h,002h,006h	; 52eb
	defb 02ch,0b0h,004h,000h,004h,006h	; 52f1
	defb 03ch,0b0h,005h,001h,002h,006h	; 52f7
	defb 00eh,080h,002h,001h,004h,004h	; 52fd
	defb 010h,088h,002h,000h,00dh,005h	; 5303
	defb 02ah,090h,00bh,003h,002h,006h	; 5309
	defb 014h,048h,002h,003h,006h,004h	; 530f
	defb 032h,048h,002h,002h,006h,004h	; 5315
	defb 007h	; 531b
	defb 004h,048h,01bh,007h	; 531c
	defb 012h,048h,01ch,007h	; 5320
	defb 020h,070h,01bh,007h	; 5324
	defb 026h,070h,01ch,007h	; 5328
	defb 004h,0a0h,000h,006h	; 532c
	defb 004h,090h,000h,007h	; 5330
	defb 03ch,090h,03bh,006h	; 5334
	defb 001h	; 5338
	defb 011h,002h,000h,018h,080h,010h,02eh,030h	; 5339  .......0
	defb 001h	; 5341
	defb 000h,034h,0a0h,002h,0a0h,050h,005h	; 5342
	defb 002h	; 5349
	defb 000h,006h,0a0h,028h	; 534a
	defb 000h,006h,090h,026h	; 534e
	defb 002h	; 5352
	defb 001h,002h,00ah,078h,088h,058h	; 5353
	defb 001h,0feh,022h,060h,068h,040h	; 5359
	defb 002h	; 535f
	defb 000h,014h,006h,048h,012h	; 5360
	defb 000h,00ah,022h,070h,026h	; 5365
	defb 000h	; 536a
	defb 000h	; 536b
	defb 000h	; 536c

; ----------------------------------------------------------------------
; DATOS pantalla_03_10: Columna 3, fila 10: 1 dardos, 1 ascensores, 1 rayos, 3
;   objetos
;   0x536d..0x53e3  (118 bytes)
DATA_pantalla_03_10:
	defb 003h,00ah,076h	; 536d
	defb 008h	; 5370
	defb 000h,040h,006h,000h,010h,005h	; 5371
	defb 000h,0b0h,005h,001h,002h,005h	; 5377
	defb 000h,060h,005h,001h,002h,005h	; 537d
	defb 004h,0b0h,004h,000h,00eh,005h	; 5383
	defb 03ch,0b0h,005h,001h,003h,005h	; 5389
	defb 01eh,070h,005h,001h,003h,006h	; 538f
	defb 022h,070h,004h,000h,004h,006h	; 5395
	defb 032h,070h,005h,001h,003h,006h	; 539b
	defb 006h	; 53a1
	defb 000h,090h,03ch,005h	; 53a2
	defb 03ch,080h,03dh,005h	; 53a6
	defb 03ch,050h,03eh,005h	; 53aa
	defb 004h,090h,01bh,007h	; 53ae
	defb 03ah,090h,01ch,007h	; 53b2
	defb 03ah,078h,006h,006h	; 53b6
	defb 000h	; 53ba
	defb 000h	; 53bb
	defb 001h	; 53bc
	defb 002h,036h,078h,000h	; 53bd
	defb 001h	; 53c1
	defb 001h,0feh,01ah,060h,070h,050h	; 53c2
	defb 001h	; 53c8
	defb 000h,014h,006h,090h,03ah	; 53c9
	defb 000h	; 53ce
	defb 000h	; 53cf
	defb 003h	; 53d0
	defb 004h,050h,004h,000h,001h,046h	; 53d1
	defb 00eh,050h,008h,000h,001h,045h	; 53d7
	defb 016h,050h,024h,000h,001h,044h	; 53dd

; ----------------------------------------------------------------------
; DATOS pantalla_02_11: Columna 2, fila 11: 6 objetos
;   0x53e3..0x5460  (125 bytes)
DATA_pantalla_02_11:
	defb 002h,00bh,07dh	; 53e3
	defb 00ch	; 53e6
	defb 000h,040h,006h,000h,004h,004h	; 53e7
	defb 000h,0b0h,005h,001h,007h,004h	; 53ed
	defb 004h,0b0h,004h,000h,007h,004h	; 53f3
	defb 028h,0b0h,004h,000h,005h,005h	; 53f9
	defb 03ch,0b0h,005h,001h,007h,005h	; 53ff
	defb 01ch,040h,006h,000h,009h,005h	; 5405
	defb 01ah,048h,002h,003h,004h,006h	; 540b
	defb 022h,060h,002h,000h,008h,007h	; 5411
	defb 038h,070h,002h,003h,002h,006h	; 5417
	defb 02ch,088h,002h,000h,004h,006h	; 541d
	defb 01ch,088h,002h,000h,003h,004h	; 5423
	defb 006h,088h,002h,000h,005h,005h	; 5429
	defb 001h	; 542f
	defb 022h,090h,003h,006h	; 5430
	defb 000h	; 5434
	defb 000h	; 5435
	defb 000h	; 5436
	defb 000h	; 5437
	defb 000h	; 5438
	defb 000h	; 5439
	defb 000h	; 543a
	defb 006h	; 543b
	defb 004h,060h,008h,000h,001h,046h	; 543c
	defb 004h,0a0h,024h,000h,001h,045h	; 5442
	defb 022h,0a0h,00eh,000h,001h,044h	; 5448
	defb 01eh,050h,004h,000h,001h,043h	; 544e
	defb 016h,0a0h,006h,00eh,001h,042h	; 5454
	defb 018h,0a0h,006h,00eh,001h,046h	; 545a

; ----------------------------------------------------------------------
; DATOS pantalla_03_11: Columna 3, fila 11: 4 dardos, 2 ascensores, 1 objetos
;   0x5460..0x54c3  (99 bytes)
DATA_pantalla_03_11:
	defb 003h,00bh,063h	; 5460
	defb 006h	; 5463
	defb 000h,0b0h,005h,000h,010h,006h	; 5464
	defb 004h,0a0h,004h,000h,00fh,005h	; 546a
	defb 000h,0a0h,005h,001h,006h,006h	; 5470
	defb 000h,040h,006h,000h,010h,006h	; 5476
	defb 03ch,070h,005h,001h,003h,006h	; 547c
	defb 00eh,060h,002h,000h,017h,006h	; 5482
	defb 004h	; 5488
	defb 004h,090h,000h,007h	; 5489
	defb 004h,080h,000h,007h	; 548d
	defb 004h,078h,000h,007h	; 5491
	defb 004h,048h,000h,007h	; 5495
	defb 000h	; 5499
	defb 000h	; 549a
	defb 004h	; 549b
	defb 000h,006h,090h,03ch	; 549c
	defb 000h,006h,080h,03ch	; 54a0
	defb 000h,006h,078h,03ch	; 54a4
	defb 000h,006h,048h,038h	; 54a8
	defb 002h	; 54ac
	defb 000h,0ffh,018h,070h,00eh,020h	; 54ad
	defb 000h,001h,02eh,070h,024h,038h	; 54b3
	defb 000h	; 54b9
	defb 000h	; 54ba
	defb 000h	; 54bb
	defb 001h	; 54bc
	defb 038h,058h,026h,014h,001h,046h	; 54bd

; ----------------------------------------------------------------------
; DATOS pantalla_02_12: Columna 2, fila 12: 1 enemigos, 2 ascensores, 2 rayos,
;   4 objetos
;   0x54c3..0x5552  (143 bytes)
DATA_pantalla_02_12:
	defb 002h,00ch,08fh	; 54c3
	defb 00ah	; 54c6
	defb 000h,040h,006h,000h,010h,007h	; 54c7
	defb 000h,0b0h,005h,001h,007h,007h	; 54cd
	defb 004h,0b0h,004h,000h,003h,007h	; 54d3
	defb 01ch,0b0h,004h,000h,009h,007h	; 54d9
	defb 03ch,080h,005h,001h,004h,007h	; 54df
	defb 00ch,090h,002h,000h,006h,006h	; 54e5
	defb 018h,0a0h,002h,001h,002h,006h	; 54eb
	defb 004h,070h,002h,000h,00ch,006h	; 54f1
	defb 020h,090h,002h,001h,00ah,005h	; 54f7
	defb 022h,090h,002h,000h,005h,004h	; 54fd
	defb 004h	; 5503
	defb 024h,088h,008h,006h	; 5504
	defb 024h,048h,009h,006h	; 5508
	defb 02ah,048h,009h,006h	; 550c
	defb 02ah,088h,008h,006h	; 5510
	defb 001h	; 5514
	defb 012h,002h,001h,032h,068h,088h,050h,020h	; 5515  ...2h.P 
	defb 000h	; 551d
	defb 000h	; 551e
	defb 002h	; 551f
	defb 001h,0feh,01ch,070h,090h,050h	; 5520
	defb 001h,002h,038h,060h,090h,050h	; 5526
	defb 002h	; 552c
	defb 001h,014h,024h,080h,048h	; 552d
	defb 001h,00ah,02ah,080h,048h	; 5532
	defb 000h	; 5537
	defb 000h	; 5538
	defb 004h	; 5539
	defb 026h,070h,024h,000h,001h,046h	; 553a
	defb 026h,048h,006h,00eh,001h,045h	; 5540
	defb 028h,048h,006h,00eh,001h,044h	; 5546
	defb 004h,068h,01ch,000h,001h,043h	; 554c

; ----------------------------------------------------------------------
; DATOS pantalla_03_12: Columna 3, fila 12: 7 dardos, 1 ascensores, 1 rayos
;   0x5552..0x55c8  (118 bytes)
DATA_pantalla_03_12:
	defb 003h,00ch,076h	; 5552
	defb 005h	; 5555
	defb 000h,0b0h,004h,000h,00fh,007h	; 5556
	defb 03ch,0b0h,005h,001h,007h,007h	; 555c
	defb 034h,040h,006h,000h,003h,007h	; 5562
	defb 000h,040h,006h,000h,00bh,007h	; 5568
	defb 000h,080h,005h,001h,004h,007h	; 556e
	defb 009h	; 5574
	defb 010h,0a0h,011h,005h	; 5575
	defb 018h,0a0h,008h,006h	; 5579
	defb 018h,048h,009h,006h	; 557d
	defb 022h,0a0h,011h,005h	; 5581
	defb 03ah,090h,006h,006h	; 5585
	defb 03ah,080h,006h,007h	; 5589
	defb 03ah,070h,006h,006h	; 558d
	defb 03ah,060h,006h,006h	; 5591
	defb 03ah,050h,006h,007h	; 5595
	defb 000h	; 5599
	defb 000h	; 559a
	defb 007h	; 559b
	defb 001h,010h,098h,050h	; 559c
	defb 001h,022h,098h,050h	; 55a0
	defb 002h,036h,050h,004h	; 55a4
	defb 002h,036h,060h,004h	; 55a8
	defb 002h,036h,070h,004h	; 55ac
	defb 002h,036h,080h,004h	; 55b0
	defb 002h,036h,090h,000h	; 55b4
	defb 001h	; 55b8
	defb 001h,0feh,004h,070h,080h,050h	; 55b9
	defb 001h	; 55bf
	defb 001h,014h,018h,098h,048h	; 55c0
	defb 000h	; 55c5
	defb 000h	; 55c6
	defb 000h	; 55c7

; ----------------------------------------------------------------------
; DATOS pantalla_04_10: Columna 4, fila 10: 3 enemigos
;   0x55c8..0x5629  (97 bytes)
DATA_pantalla_04_10:
	defb 004h,00ah,061h	; 55c8
	defb 008h	; 55cb
	defb 000h,040h,006h,000h,010h,003h	; 55cc
	defb 004h,0b0h,004h,000h,00eh,003h	; 55d2
	defb 000h,0b0h,005h,001h,003h,003h	; 55d8
	defb 03ch,0b0h,005h,001h,002h,003h	; 55de
	defb 03ch,060h,005h,001h,002h,003h	; 55e4
	defb 008h,060h,006h,000h,006h,004h	; 55ea
	defb 020h,070h,005h,003h,003h,004h	; 55f0
	defb 02ah,070h,006h,000h,002h,003h	; 55f6
	defb 003h	; 55fc
	defb 000h,080h,03fh,003h	; 55fd
	defb 000h,050h,040h,003h	; 5601
	defb 03ch,090h,03bh,003h	; 5605
	defb 003h	; 5609
	defb 013h,001h,000h,010h,070h,008h,01ch,020h	; 560a  ....p.. 
	defb 005h,002h,000h,01ch,0a0h,004h,036h,030h	; 5612  ......60
	defb 00dh,001h,000h,02ch,080h,02ah,02eh,020h	; 561a  ...,.*. 
	defb 000h	; 5622
	defb 000h	; 5623
	defb 000h	; 5624
	defb 000h	; 5625
	defb 000h	; 5626
	defb 000h	; 5627
	defb 000h	; 5628

; ----------------------------------------------------------------------
; DATOS pantalla_05_10: Columna 5, fila 10: 3 enemigos, 2 dardos, 1 objetos
;   0x5629..0x569c  (115 bytes)
DATA_pantalla_05_10:
	defb 005h,00ah,073h	; 5629
	defb 008h	; 562c
	defb 000h,0b0h,005h,001h,002h,006h	; 562d
	defb 004h,0b0h,004h,000h,00fh,006h	; 5633
	defb 000h,060h,005h,001h,002h,006h	; 5639
	defb 004h,060h,006h,000h,005h,006h	; 563f
	defb 00ch,040h,006h,000h,00dh,005h	; 5645
	defb 03ch,080h,005h,001h,004h,005h	; 564b
	defb 034h,080h,006h,000h,002h,005h	; 5651
	defb 01ah,078h,006h,000h,005h,004h	; 5657
	defb 004h	; 565d
	defb 000h,090h,03dh,006h	; 565e
	defb 000h,040h,041h,006h	; 5662
	defb 004h,090h,000h,007h	; 5666
	defb 03ah,068h,006h,007h	; 566a
	defb 003h	; 566e
	defb 014h,001h,000h,02eh,050h,024h,038h,020h	; 566f  ....P$8 
	defb 015h,001h,000h,014h,050h,00ch,020h,020h	; 5677  ....P.  
	defb 016h,001h,000h,020h,088h,01ah,02ah,020h	; 567f  ... ..* 
	defb 000h	; 5687
	defb 002h	; 5688
	defb 000h,006h,090h,03ch	; 5689
	defb 002h,036h,068h,000h	; 568d
	defb 000h	; 5691
	defb 000h	; 5692
	defb 000h	; 5693
	defb 000h	; 5694
	defb 001h	; 5695
	defb 032h,060h,028h,00eh,001h,007h	; 5696

; ----------------------------------------------------------------------
; DATOS pantalla_04_11: Columna 4, fila 11: 1 enemigos, 1 caen, 6 dardos, 2
;   rayos
;   0x569c..0x5740  (164 bytes)
DATA_pantalla_04_11:
	defb 004h,00bh,0a4h	; 569c
	defb 007h	; 569f
	defb 000h,040h,006h,000h,010h,002h	; 56a0
	defb 000h,070h,005h,001h,003h,002h	; 56a6
	defb 004h,0b0h,004h,000h,00eh,003h	; 56ac
	defb 03ch,0b0h,005h,001h,002h,003h	; 56b2
	defb 03ch,060h,005h,001h,002h,003h	; 56b8
	defb 00ah,050h,005h,003h,005h,004h	; 56be
	defb 036h,050h,005h,002h,005h,004h	; 56c4
	defb 00fh	; 56ca
	defb 03ch,090h,042h,003h	; 56cb
	defb 02ah,090h,043h,004h	; 56cf
	defb 016h,090h,044h,004h	; 56d3
	defb 000h,0b0h,045h,003h	; 56d7
	defb 000h,0a0h,046h,003h	; 56db
	defb 004h,0a0h,008h,005h	; 56df
	defb 004h,048h,009h,005h	; 56e3
	defb 00eh,048h,000h,007h	; 56e7
	defb 00eh,050h,000h,006h	; 56eb
	defb 010h,058h,000h,005h	; 56ef
	defb 010h,060h,000h,004h	; 56f3
	defb 012h,068h,000h,003h	; 56f7
	defb 012h,070h,000h,002h	; 56fb
	defb 03ah,0a0h,008h,007h	; 56ff
	defb 03ah,048h,009h,007h	; 5703
	defb 001h	; 5707
	defb 00ch,001h,000h,020h,090h,01ah,026h,020h	; 5708  ... ..& 
	defb 001h	; 5710
	defb 000h,008h,0a0h,000h,0a0h,060h,045h	; 5711
	defb 006h	; 5718
	defb 000h,014h,070h,02eh	; 5719
	defb 000h,014h,068h,02eh	; 571d
	defb 000h,012h,060h,030h	; 5721
	defb 000h,012h,058h,030h	; 5725
	defb 000h,010h,050h,032h	; 5729
	defb 000h,010h,048h,032h	; 572d
	defb 000h	; 5731
	defb 002h	; 5732
	defb 001h,014h,03ah,098h,048h	; 5733
	defb 001h,00ah,004h,098h,048h	; 5738
	defb 000h	; 573d
	defb 000h	; 573e
	defb 000h	; 573f

; ----------------------------------------------------------------------
; DATOS pantalla_05_11: Columna 5, fila 11: 1 enemigos, 3 caen, 2 fuegos, 1
;   objetos
;   0x5740..0x57a4  (100 bytes)
DATA_pantalla_05_11:
	defb 005h,00bh,064h	; 5740
	defb 007h	; 5743
	defb 000h,0b0h,005h,001h,002h,007h	; 5744
	defb 000h,090h,006h,000h,00dh,007h	; 574a
	defb 00ch,0b0h,004h,000h,00ch,006h	; 5750
	defb 03ch,0b0h,005h,001h,007h,006h	; 5756
	defb 01ch,070h,006h,000h,008h,006h	; 575c
	defb 000h,040h,006h,000h,010h,006h	; 5762
	defb 000h,060h,005h,001h,002h,006h	; 5768
	defb 000h	; 576e
	defb 001h	; 576f
	defb 017h,0ffh,000h,014h,050h,012h,032h,020h	; 5770  ....P.2 
	defb 003h	; 5778
	defb 000h,038h,0a0h,006h,0a0h,080h,006h	; 5779
	defb 000h,00eh,080h,006h,080h,050h,005h	; 5780
	defb 000h,004h,080h,006h,080h,050h,006h	; 5787
	defb 000h	; 578e
	defb 000h	; 578f
	defb 000h	; 5790
	defb 002h	; 5791
	defb 014h,001h,001h,020h,0a0h	; 5792
	defb 014h,001h,001h,026h,080h	; 5797
	defb 000h	; 579c
	defb 001h	; 579d
	defb 036h,050h,004h,000h,001h,046h	; 579e

; ----------------------------------------------------------------------
; DATOS pantalla_04_12: Columna 4, fila 12: 4 dardos, 2 objetos
;   0x57a4..0x57f1  (77 bytes)
DATA_pantalla_04_12:
	defb 004h,00ch,04dh	; 57a4
	defb 004h	; 57a7
	defb 004h,0b0h,004h,000h,00fh,005h	; 57a8
	defb 000h,0b0h,005h,001h,004h,005h	; 57ae
	defb 000h,070h,006h,000h,005h,006h	; 57b4
	defb 014h,080h,006h,000h,00bh,006h	; 57ba
	defb 003h	; 57c0
	defb 010h,080h,03eh,006h	; 57c1
	defb 004h,088h,000h,007h	; 57c5
	defb 004h,090h,000h,007h	; 57c9
	defb 000h	; 57cd
	defb 000h	; 57ce
	defb 004h	; 57cf
	defb 000h,004h,0a0h,03ch	; 57d0
	defb 000h,004h,098h,03ch	; 57d4
	defb 000h,006h,090h,03ch	; 57d8
	defb 000h,006h,088h,03ch	; 57dc
	defb 000h	; 57e0
	defb 000h	; 57e1
	defb 000h	; 57e2
	defb 000h	; 57e3
	defb 002h	; 57e4
	defb 004h,080h,004h,000h,001h,046h	; 57e5
	defb 00ah,080h,004h,000h,001h,045h	; 57eb

; ----------------------------------------------------------------------
; DATOS pantalla_05_12: Columna 5, fila 12: 5 enemigos
;   0x57f1..0x5832  (65 bytes)
DATA_pantalla_05_12:
	defb 005h,00ch,041h	; 57f1
	defb 002h	; 57f4
	defb 000h,0b0h,004h,000h,010h,002h	; 57f5
	defb 000h,080h,006h,000h,010h,002h	; 57fb
	defb 000h	; 5801
	defb 005h	; 5802
	defb 005h,002h,000h,010h,0a0h,002h,03ah,030h	; 5803  ......:0
	defb 007h,001h,000h,006h,088h,002h,00eh,008h	; 580b  ........
	defb 007h,0ffh,000h,016h,088h,010h,020h,008h	; 5813  ...... .
	defb 007h,001h,000h,028h,088h,022h,02eh,008h	; 581b  ...(."..
	defb 007h,0ffh,000h,034h,088h,030h,03eh,008h	; 5823  ...4.0>.
	defb 000h	; 582b
	defb 000h	; 582c
	defb 000h	; 582d
	defb 000h	; 582e
	defb 000h	; 582f
	defb 000h	; 5830
	defb 000h	; 5831

; ----------------------------------------------------------------------
; DATOS pantalla_06_10: Columna 6, fila 10: 3 enemigos, 1 objetos
;   0x5832..0x5887  (85 bytes)
DATA_pantalla_06_10:
	defb 006h,00ah,055h	; 5832
	defb 007h	; 5835
	defb 000h,0b0h,004h,000h,00fh,001h	; 5836
	defb 03ch,0b0h,005h,001h,007h,001h	; 583c
	defb 030h,040h,006h,000h,004h,001h	; 5842
	defb 000h,040h,006h,000h,009h,002h	; 5848
	defb 000h,080h,005h,001h,004h,002h	; 584e
	defb 004h,080h,006h,000h,00ch,003h	; 5854
	defb 00ch,060h,006h,000h,00ch,003h	; 585a
	defb 000h	; 5860
	defb 003h	; 5861
	defb 013h,001h,000h,00ch,090h,002h,030h,020h	; 5862  ......0 
	defb 016h,001h,000h,01eh,070h,00ch,038h,020h	; 586a  ....p.8 
	defb 014h,0ffh,000h,00ch,050h,004h,020h,020h	; 5872  ....P.  
	defb 000h	; 587a
	defb 000h	; 587b
	defb 000h	; 587c
	defb 000h	; 587d
	defb 000h	; 587e
	defb 000h	; 587f
	defb 001h	; 5880
	defb 034h,050h,004h,000h,001h,046h	; 5881

; ----------------------------------------------------------------------
; DATOS pantalla_06_11: Columna 6, fila 11: 2 enemigos, 5 dardos
;   0x5887..0x58f6  (111 bytes)
DATA_pantalla_06_11:
	defb 006h,00bh,06fh	; 5887
	defb 007h	; 588a
	defb 000h,040h,006h,000h,003h,004h	; 588b
	defb 014h,040h,006h,000h,00bh,005h	; 5891
	defb 000h,0b0h,005h,001h,007h,004h	; 5897
	defb 004h,0b0h,004h,000h,008h,004h	; 589d
	defb 030h,0b0h,004h,000h,004h,005h	; 58a3
	defb 014h,058h,002h,003h,008h,006h	; 58a9
	defb 024h,090h,002h,000h,007h,006h	; 58af
	defb 005h	; 58b5
	defb 004h,098h,000h,003h	; 58b6
	defb 004h,078h,000h,004h	; 58ba
	defb 004h,048h,000h,006h	; 58be
	defb 00ah,0a0h,011h,006h	; 58c2
	defb 034h,0a0h,011h,004h	; 58c6
	defb 002h	; 58ca
	defb 005h,0feh,000h,020h,068h,01ah,03ah,030h	; 58cb  ... h.:0
	defb 017h,001h,000h,020h,050h,014h,03ch,020h	; 58d3  ... P.< 
	defb 000h	; 58db
	defb 005h	; 58dc
	defb 001h,034h,098h,050h	; 58dd
	defb 000h,006h,048h,03ch	; 58e1
	defb 000h,006h,078h,018h	; 58e5
	defb 001h,00ah,098h,050h	; 58e9
	defb 000h,006h,098h,03ch	; 58ed
	defb 000h	; 58f1
	defb 000h	; 58f2
	defb 000h	; 58f3
	defb 000h	; 58f4
	defb 000h	; 58f5

; ----------------------------------------------------------------------
; DATOS pantalla_06_12: Columna 6, fila 12: 3 enemigos, 2 dardos, 1 objetos
;   0x58f6..0x5961  (107 bytes)
DATA_pantalla_06_12:
	defb 006h,00ch,06bh	; 58f6
	defb 008h	; 58f9
	defb 000h,040h,006h,000h,010h,007h	; 58fa
	defb 000h,080h,005h,001h,004h,007h	; 5900
	defb 000h,0b0h,004h,000h,003h,006h	; 5906
	defb 014h,0b0h,004h,000h,00ah,006h	; 590c
	defb 03ch,0b0h,005h,001h,007h,007h	; 5912
	defb 00ah,090h,006h,000h,005h,005h	; 5918
	defb 006h,068h,00ch,000h,003h,006h	; 591e
	defb 022h,078h,00bh,000h,005h,006h	; 5924
	defb 002h	; 592a
	defb 004h,050h,000h,007h	; 592b
	defb 004h,048h,000h,006h	; 592f
	defb 003h	; 5933
	defb 002h,001h,000h,010h,0a0h,00ah,01ah,020h	; 5934  ....... 
	defb 006h,0ffh,000h,010h,078h,006h,01ah,020h	; 593c  ....x.. 
	defb 00dh,001h,000h,028h,088h,022h,032h,020h	; 5944  ...(."2 
	defb 000h	; 594c
	defb 002h	; 594d
	defb 000h,006h,050h,038h	; 594e
	defb 000h,006h,048h,038h	; 5952
	defb 000h	; 5956
	defb 000h	; 5957
	defb 000h	; 5958
	defb 000h	; 5959
	defb 001h	; 595a
	defb 038h,050h,00eh,000h,001h,046h	; 595b

; ----------------------------------------------------------------------
; DATOS pantalla_07_10: Columna 7, fila 10: 3 caen, 3 dardos, 5 objetos
;   0x5961..0x59df  (126 bytes)
DATA_pantalla_07_10:
	defb 007h,00ah,07eh	; 5961
	defb 005h	; 5964
	defb 000h,040h,006h,000h,009h,005h	; 5965
	defb 000h,0b0h,005h,001h,007h,006h	; 596b
	defb 004h,0b0h,005h,000h,00eh,006h	; 5971
	defb 03ch,0b0h,005h,001h,007h,005h	; 5977
	defb 02ch,040h,006h,000h,005h,006h	; 597d
	defb 005h	; 5983
	defb 03ah,048h,006h,007h	; 5984
	defb 03ah,0a0h,006h,007h	; 5988
	defb 004h,048h,000h,007h	; 598c
	defb 004h,058h,03fh,005h	; 5990
	defb 014h,088h,03fh,007h	; 5994
	defb 000h	; 5998
	defb 003h	; 5999
	defb 000h,030h,0a0h,008h,0a0h,078h,006h	; 599a
	defb 000h,00ch,0a0h,00ah,0a0h,078h,007h	; 59a1
	defb 000h,010h,0a0h,00ch,0a0h,088h,006h	; 59a8
	defb 003h	; 59af
	defb 000h,006h,048h,036h	; 59b0
	defb 002h,036h,048h,006h	; 59b4
	defb 002h,036h,0a0h,004h	; 59b8
	defb 000h	; 59bc
	defb 000h	; 59bd
	defb 000h	; 59be
	defb 000h	; 59bf
	defb 005h	; 59c0
	defb 01ah,0a0h,01ch,000h,001h,046h	; 59c1
	defb 01eh,0a0h,01ch,000h,001h,045h	; 59c7
	defb 022h,0a0h,01ch,000h,001h,044h	; 59cd
	defb 026h,0a0h,01ch,000h,001h,043h	; 59d3
	defb 02ah,0a0h,01ch,000h,001h,042h	; 59d9

; ----------------------------------------------------------------------
; DATOS pantalla_07_11: Columna 7, fila 11: 2 enemigos, 3 dardos, 1 ascensores
;   0x59df..0x5a4e  (111 bytes)
DATA_pantalla_07_11:
	defb 007h,00bh,06fh	; 59df
	defb 008h	; 59e2
	defb 000h,040h,006h,000h,002h,005h	; 59e3
	defb 010h,040h,006h,000h,00ch,006h	; 59e9
	defb 000h,0b0h,004h,000h,009h,006h	; 59ef
	defb 02ch,0b0h,004h,000h,004h,006h	; 59f5
	defb 03ch,0b0h,005h,001h,007h,005h	; 59fb
	defb 02ch,078h,006h,000h,003h,005h	; 5a01
	defb 018h,060h,006h,000h,002h,006h	; 5a07
	defb 006h,088h,006h,000h,004h,005h	; 5a0d
	defb 004h	; 5a13
	defb 03ah,0a0h,006h,007h	; 5a14
	defb 03ah,080h,006h,006h	; 5a18
	defb 03ah,068h,006h,004h	; 5a1c
	defb 03ah,048h,006h,005h	; 5a20
	defb 002h	; 5a24
	defb 011h,001h,000h,016h,050h,010h,01eh,030h	; 5a25  ....P..0
	defb 006h,0ffh,000h,00ch,098h,006h,012h,020h	; 5a2d  ....... 
	defb 000h	; 5a35
	defb 003h	; 5a36
	defb 002h,036h,0a0h,002h	; 5a37
	defb 002h,036h,068h,002h	; 5a3b
	defb 002h,036h,048h,004h	; 5a3f
	defb 001h	; 5a43
	defb 001h,0feh,024h,060h,098h,050h	; 5a44
	defb 000h	; 5a4a
	defb 000h	; 5a4b
	defb 000h	; 5a4c
	defb 000h	; 5a4d

; ----------------------------------------------------------------------
; DATOS pantalla_07_12: Columna 7, fila 12: 4 caen, 3 ascensores, 2 objetos
;   0x5a4e..0x5ab1  (99 bytes)
DATA_pantalla_07_12:
	defb 007h,00ch,063h	; 5a4e
	defb 004h	; 5a51
	defb 000h,040h,006h,000h,010h,005h	; 5a52
	defb 000h,0b0h,005h,001h,007h,003h	; 5a58
	defb 010h,0b0h,004h,000h,00bh,006h	; 5a5e
	defb 03ch,0b0h,005h,001h,007h,005h	; 5a64
	defb 001h	; 5a6a
	defb 004h,0b0h,03fh,005h	; 5a6b
	defb 000h	; 5a6f
	defb 004h	; 5a70
	defb 000h,010h,0a0h,006h,0a0h,050h,004h	; 5a71
	defb 000h,014h,0a0h,006h,0a0h,050h,005h	; 5a78
	defb 000h,018h,0a0h,006h,0a0h,050h,006h	; 5a7f
	defb 000h,01ch,0a0h,006h,0a0h,050h,007h	; 5a86
	defb 000h	; 5a8d
	defb 003h	; 5a8e
	defb 001h,0feh,00ah,068h,098h,050h	; 5a8f
	defb 001h,0feh,02ah,060h,088h,050h	; 5a95
	defb 000h,002h,030h,088h,02eh,038h	; 5a9b
	defb 000h	; 5aa1
	defb 000h	; 5aa2
	defb 000h	; 5aa3
	defb 002h	; 5aa4
	defb 032h,050h,004h,000h,001h,046h	; 5aa5
	defb 038h,0a0h,02ah,004h,001h,045h	; 5aab

; ----------------------------------------------------------------------
; DATOS pantalla_02_13: Columna 2, fila 13: 1 ascensores, 6 objetos
;   0x5ab1..0x5b1c  (107 bytes)
DATA_pantalla_02_13:
	defb 002h,00dh,06bh	; 5ab1
	defb 008h	; 5ab4
	defb 000h,040h,006h,000h,00dh,007h	; 5ab5
	defb 000h,0b0h,005h,001h,007h,006h	; 5abb
	defb 004h,0b0h,004h,000h,00eh,007h	; 5ac1
	defb 03ch,0b0h,005h,001h,007h,006h	; 5ac7
	defb 004h,090h,006h,000h,003h,006h	; 5acd
	defb 010h,080h,006h,000h,003h,005h	; 5ad3
	defb 01ch,070h,006h,000h,003h,004h	; 5ad9
	defb 028h,060h,006h,000h,003h,003h	; 5adf
	defb 001h	; 5ae5
	defb 03ch,040h,047h,006h	; 5ae6
	defb 000h	; 5aea
	defb 000h	; 5aeb
	defb 000h	; 5aec
	defb 001h	; 5aed
	defb 001h,002h,038h,078h,0a0h,040h	; 5aee
	defb 000h	; 5af4
	defb 000h	; 5af5
	defb 000h	; 5af6
	defb 006h	; 5af7
	defb 004h,050h,004h,000h,001h,046h	; 5af8
	defb 00ch,050h,008h,000h,001h,045h	; 5afe
	defb 012h,050h,00eh,000h,001h,044h	; 5b04
	defb 01ch,060h,01ch,000h,001h,043h	; 5b0a
	defb 020h,050h,024h,000h,001h,042h	; 5b10
	defb 004h,0a0h,02ch,00dh,001h,041h	; 5b16

; ----------------------------------------------------------------------
; DATOS pantalla_02_14: Columna 2, fila 14: 10 caen, 1 objetos
;   0x5b1c..0x5ba9  (141 bytes)
DATA_pantalla_02_14:
	defb 002h,00eh,08dh	; 5b1c
	defb 006h	; 5b1f
	defb 000h,040h,006h,000h,005h,004h	; 5b20
	defb 000h,0b0h,005h,001h,007h,004h	; 5b26
	defb 004h,0b0h,004h,000h,00ch,004h	; 5b2c
	defb 03ch,0b0h,005h,001h,007h,005h	; 5b32
	defb 01ch,040h,006h,000h,009h,005h	; 5b38
	defb 01ah,060h,002h,000h,009h,006h	; 5b3e
	defb 004h	; 5b44
	defb 01ch,058h,036h,007h	; 5b45
	defb 022h,058h,007h,007h	; 5b49
	defb 038h,0a0h,047h,006h	; 5b4d
	defb 034h,080h,005h,005h	; 5b51
	defb 000h	; 5b55
	defb 00ah	; 5b56
	defb 000h,004h,0a0h,002h,0a0h,050h,007h	; 5b57
	defb 000h,008h,0a0h,002h,0a0h,058h,007h	; 5b5e
	defb 000h,00ch,0a0h,002h,0a0h,050h,006h	; 5b65
	defb 000h,010h,0a0h,002h,0a0h,068h,006h	; 5b6c
	defb 000h,01ah,0a0h,002h,0a0h,080h,006h	; 5b73
	defb 000h,01eh,0a0h,002h,0a0h,070h,007h	; 5b7a
	defb 000h,022h,0a0h,002h,0a0h,070h,007h	; 5b81
	defb 000h,026h,0a0h,002h,0a0h,080h,006h	; 5b88
	defb 000h,02ch,0a0h,002h,0a0h,070h,007h	; 5b8f
	defb 000h,030h,0a0h,002h,0a0h,080h,006h	; 5b96
	defb 000h	; 5b9d
	defb 000h	; 5b9e
	defb 000h	; 5b9f
	defb 000h	; 5ba0
	defb 000h	; 5ba1
	defb 001h	; 5ba2
	defb 030h,050h,024h,000h,001h,046h	; 5ba3

; ----------------------------------------------------------------------
; DATOS pantalla_02_15: Columna 2, fila 15: 2 enemigos, 2 caen, 3 rayos, 1
;   objetos
;   0x5ba9..0x5c3b  (146 bytes)
DATA_pantalla_02_15:
	defb 002h,00fh,092h	; 5ba9
	defb 009h	; 5bac
	defb 000h,040h,006h,000h,010h,002h	; 5bad
	defb 000h,0b0h,005h,001h,007h,003h	; 5bb3
	defb 004h,0b0h,004h,000h,004h,003h	; 5bb9
	defb 01ch,0b0h,004h,000h,009h,007h	; 5bbf
	defb 03ch,080h,005h,001h,004h,006h	; 5bc5
	defb 024h,080h,006h,000h,006h,006h	; 5bcb
	defb 014h,070h,006h,000h,004h,006h	; 5bd1
	defb 00ch,060h,006h,000h,002h,006h	; 5bd7
	defb 036h,048h,002h,000h,003h,005h	; 5bdd
	defb 007h	; 5be3
	defb 020h,078h,009h,007h	; 5be4
	defb 01eh,078h,009h,006h	; 5be8
	defb 01ch,078h,009h,007h	; 5bec
	defb 01ch,0a0h,008h,046h	; 5bf0
	defb 01eh,0a0h,008h,046h	; 5bf4
	defb 020h,0a0h,008h,007h	; 5bf8
	defb 004h,088h,000h,007h	; 5bfc
	defb 002h	; 5c00
	defb 005h,0feh,000h,028h,098h,024h,03ah,030h	; 5c01  ...(.$:0
	defb 002h,001h,000h,014h,050h,004h,032h,020h	; 5c09  ....P.2 
	defb 002h	; 5c11
	defb 000h,014h,0a0h,002h,0a0h,080h,006h	; 5c12
	defb 000h,018h,0a0h,002h,0a0h,090h,006h	; 5c19
	defb 000h	; 5c20
	defb 000h	; 5c21
	defb 003h	; 5c22
	defb 001h,00ah,020h,098h,078h	; 5c23
	defb 001h,014h,01eh,098h,078h	; 5c28
	defb 001h,01eh,01ch,098h,078h	; 5c2d
	defb 000h	; 5c32
	defb 000h	; 5c33
	defb 001h	; 5c34
	defb 036h,058h,004h,000h,001h,046h	; 5c35

; ----------------------------------------------------------------------
; DATOS pantalla_03_13: Columna 3, fila 13: 2 enemigos, 2 dardos, 1
;   ascensores, 1 objetos
;   0x5c3b..0x5cae  (115 bytes)
DATA_pantalla_03_13:
	defb 003h,00dh,073h	; 5c3b
	defb 009h	; 5c3e
	defb 000h,0b0h,005h,001h,007h,006h	; 5c3f
	defb 004h,0b0h,004h,000h,00ah,006h	; 5c45
	defb 034h,0b0h,004h,000h,002h,006h	; 5c4b
	defb 03ch,0b0h,005h,001h,007h,006h	; 5c51
	defb 00ch,040h,006h,000h,00dh,006h	; 5c57
	defb 028h,068h,006h,000h,005h,006h	; 5c5d
	defb 014h,078h,006h,000h,003h,005h	; 5c63
	defb 020h,090h,006h,000h,003h,005h	; 5c69
	defb 02ch,090h,002h,000h,005h,006h	; 5c6f
	defb 003h	; 5c75
	defb 004h,0a0h,007h,007h	; 5c76
	defb 000h,040h,041h,006h	; 5c7a
	defb 03ah,058h,006h,007h	; 5c7e
	defb 002h	; 5c82
	defb 00dh,001h,000h,01eh,050h,00ch,038h,020h	; 5c83  ....P.8 
	defb 016h,001h,000h,018h,088h,014h,01ch,020h	; 5c8b  ....... 
	defb 000h	; 5c93
	defb 002h	; 5c94
	defb 000h,020h,078h,038h	; 5c95
	defb 002h,036h,058h,004h	; 5c99
	defb 001h	; 5c9d
	defb 001h,0feh,010h,080h,090h,060h	; 5c9e
	defb 000h	; 5ca4
	defb 000h	; 5ca5
	defb 000h	; 5ca6
	defb 001h	; 5ca7
	defb 038h,0a0h,00eh,000h,001h,046h	; 5ca8

; ----------------------------------------------------------------------
; DATOS pantalla_03_14: Columna 3, fila 14: 2 enemigos, 1 dardos, 1
;   ascensores, 1 rayos
;   0x5cae..0x5d24  (118 bytes)
DATA_pantalla_03_14:
	defb 003h,00eh,076h	; 5cae
	defb 009h	; 5cb1
	defb 000h,040h,006h,000h,003h,006h	; 5cb2
	defb 000h,0b0h,005h,001h,007h,005h	; 5cb8
	defb 004h,090h,002h,000h,004h,006h	; 5cbe
	defb 00ch,090h,002h,001h,003h,006h	; 5cc4
	defb 00eh,080h,002h,000h,00dh,006h	; 5cca
	defb 030h,080h,002h,000h,006h,006h	; 5cd0
	defb 00ch,0b0h,004h,000h,00dh,006h	; 5cd6
	defb 03ch,0b0h,005h,001h,005h,006h	; 5cdc
	defb 014h,040h,006h,000h,00bh,005h	; 5ce2
	defb 005h	; 5ce8
	defb 004h,048h,000h,004h	; 5ce9
	defb 004h,088h,007h,007h	; 5ced
	defb 028h,080h,01bh,006h	; 5cf1
	defb 02eh,080h,01ch,007h	; 5cf5
	defb 03ah,098h,006h,007h	; 5cf9
	defb 002h	; 5cfd
	defb 011h,002h,000h,020h,090h,00eh,036h,030h	; 5cfe  ... ..60
	defb 005h,0feh,000h,01ah,058h,014h,022h,030h	; 5d06  ....X."0
	defb 000h	; 5d0e
	defb 001h	; 5d0f
	defb 002h,036h,098h,004h	; 5d10
	defb 001h	; 5d14
	defb 001h,0feh,02ah,060h,078h,050h	; 5d15
	defb 001h	; 5d1b
	defb 000h,00ah,02ah,080h,02eh	; 5d1c
	defb 000h	; 5d21
	defb 000h	; 5d22
	defb 000h	; 5d23

; ----------------------------------------------------------------------
; DATOS pantalla_03_15: Columna 3, fila 15: 3 enemigos, 1 caen
;   0x5d24..0x5d80  (92 bytes)
DATA_pantalla_03_15:
	defb 003h,00fh,05ch	; 5d24
	defb 008h	; 5d27
	defb 000h,040h,006h,000h,010h,003h	; 5d28
	defb 004h,048h,002h,000h,01ch,006h	; 5d2e
	defb 000h,080h,005h,001h,004h,003h	; 5d34
	defb 000h,0b0h,004h,000h,003h,004h	; 5d3a
	defb 014h,0b0h,004h,000h,00ah,003h	; 5d40
	defb 03ch,0b0h,005h,001h,007h,003h	; 5d46
	defb 014h,080h,002h,002h,005h,006h	; 5d4c
	defb 016h,080h,002h,000h,00ch,005h	; 5d52
	defb 000h	; 5d58
	defb 003h	; 5d59
	defb 015h,0ffh,000h,01ch,090h,014h,02ah,020h	; 5d5a  ......* 
	defb 013h,001h,000h,00ch,068h,004h,016h,020h	; 5d62  ....h.. 
	defb 00dh,001h,000h,022h,058h,018h,02ah,020h	; 5d6a  ..."X.* 
	defb 001h	; 5d72
	defb 000h,02eh,0a0h,002h,0a0h,060h,007h	; 5d73
	defb 000h	; 5d7a
	defb 000h	; 5d7b
	defb 000h	; 5d7c
	defb 000h	; 5d7d
	defb 000h	; 5d7e
	defb 000h	; 5d7f

; ----------------------------------------------------------------------
; DATOS pantalla_04_13: Columna 4, fila 13: 4 caen, 1 dardos, 1 ascensores, 4
;   objetos
;   0x5d80..0x5ded  (109 bytes)
DATA_pantalla_04_13:
	defb 004h,00dh,06dh	; 5d80
	defb 005h	; 5d83
	defb 000h,040h,006h,000h,010h,006h	; 5d84
	defb 000h,0b0h,005h,001h,007h,005h	; 5d8a
	defb 004h,0b0h,004h,000h,00fh,006h	; 5d90
	defb 008h,048h,002h,003h,006h,004h	; 5d96
	defb 034h,048h,002h,002h,006h,004h	; 5d9c
	defb 001h	; 5da2
	defb 004h,098h,000h,007h	; 5da3
	defb 000h	; 5da7
	defb 004h	; 5da8
	defb 000h,016h,0a0h,00eh,0a0h,078h,005h	; 5da9
	defb 000h,02eh,0a0h,00eh,0a0h,068h,005h	; 5db0
	defb 000h,032h,0a0h,010h,0a0h,058h,006h	; 5db7
	defb 000h,038h,0a0h,012h,0a0h,048h,005h	; 5dbe
	defb 001h	; 5dc5
	defb 000h,006h,098h,03ch	; 5dc6
	defb 001h	; 5dca
	defb 000h,001h,01ch,070h,014h,026h	; 5dcb
	defb 000h	; 5dd1
	defb 000h	; 5dd2
	defb 000h	; 5dd3
	defb 004h	; 5dd4
	defb 014h,0a0h,01ch,000h,001h,046h	; 5dd5
	defb 018h,0a0h,01ch,000h,001h,045h	; 5ddb
	defb 01ch,0a0h,01ch,000h,001h,044h	; 5de1
	defb 020h,0a0h,01ch,000h,001h,043h	; 5de7

; ----------------------------------------------------------------------
; DATOS pantalla_04_14: Columna 4, fila 14: 2 enemigos, 1 dardos, 1 rayos
;   0x5ded..0x5e53  (102 bytes)
DATA_pantalla_04_14:
	defb 004h,00eh,066h	; 5ded
	defb 008h	; 5df0
	defb 000h,040h,006h,000h,002h,004h	; 5df1
	defb 000h,0b0h,005h,001h,004h,006h	; 5df7
	defb 004h,0b0h,004h,000h,00eh,005h	; 5dfd
	defb 03ch,0b0h,005h,001h,007h,005h	; 5e03
	defb 010h,040h,006h,000h,00ch,005h	; 5e09
	defb 006h,048h,002h,003h,007h,006h	; 5e0f
	defb 014h,078h,002h,000h,00bh,006h	; 5e15
	defb 032h,058h,002h,002h,005h,003h	; 5e1b
	defb 004h	; 5e21
	defb 000h,070h,03bh,006h	; 5e22
	defb 012h,070h,01bh,006h	; 5e26
	defb 02ah,070h,01ch,006h	; 5e2a
	defb 03ah,080h,006h,007h	; 5e2e
	defb 002h	; 5e32
	defb 00dh,0ffh,000h,024h,050h,010h,038h,020h	; 5e33  ...$P.8 
	defb 005h,002h,000h,022h,090h,004h,036h,030h	; 5e3b  ..."..60
	defb 000h	; 5e43
	defb 001h	; 5e44
	defb 002h,036h,080h,004h	; 5e45
	defb 000h	; 5e49
	defb 001h	; 5e4a
	defb 000h,00ah,014h,070h,02ah	; 5e4b
	defb 000h	; 5e50
	defb 000h	; 5e51
	defb 000h	; 5e52

; ----------------------------------------------------------------------
; DATOS pantalla_04_15: Columna 4, fila 15: 2 enemigos, 8 caen, 1 ascensores,
;   1 objetos
;   0x5e53..0x5ee6  (147 bytes)
DATA_pantalla_04_15:
	defb 004h,00fh,093h	; 5e53
	defb 007h	; 5e56
	defb 000h,040h,006h,000h,010h,007h	; 5e57
	defb 000h,0b0h,005h,001h,007h,007h	; 5e5d
	defb 010h,0b0h,004h,000h,00ch,006h	; 5e63
	defb 03ch,080h,005h,001h,004h,006h	; 5e69
	defb 008h,088h,002h,003h,004h,005h	; 5e6f
	defb 012h,080h,006h,000h,004h,005h	; 5e75
	defb 022h,070h,006h,000h,002h,005h	; 5e7b
	defb 002h	; 5e81
	defb 03ch,0a0h,003h,007h	; 5e82
	defb 004h,0b0h,03fh,006h	; 5e86
	defb 002h	; 5e8a
	defb 017h,001h,000h,012h,050h,008h,028h,020h	; 5e8b  ....P.( 
	defb 003h,001h,000h,014h,060h,008h,028h,020h	; 5e93  ....`.( 
	defb 008h	; 5e9b
	defb 000h,02ch,0a0h,00eh,0a0h,048h,005h	; 5e9c
	defb 000h,02eh,0a0h,010h,0a0h,050h,006h	; 5ea3
	defb 000h,030h,0a0h,012h,0a0h,058h,004h	; 5eaa
	defb 000h,032h,0a0h,010h,0a0h,060h,005h	; 5eb1
	defb 000h,034h,0a0h,010h,0a0h,068h,005h	; 5eb8
	defb 000h,036h,0a0h,012h,0a0h,070h,003h	; 5ebf
	defb 000h,038h,0a0h,00eh,0a0h,078h,006h	; 5ec6
	defb 000h,03ah,0a0h,010h,0a0h,080h,005h	; 5ecd
	defb 000h	; 5ed4
	defb 001h	; 5ed5
	defb 001h,0feh,004h,080h,090h,050h	; 5ed6
	defb 000h	; 5edc
	defb 000h	; 5edd
	defb 000h	; 5ede
	defb 001h	; 5edf
	defb 012h,090h,024h,000h,001h,046h	; 5ee0

; ----------------------------------------------------------------------
; DATOS pantalla_05_13: Columna 5, fila 13: 2 dardos, 1 ascensores, 1 rayos, 5
;   objetos
;   0x5ee6..0x5f68  (130 bytes)
DATA_pantalla_05_13:
	defb 005h,00dh,082h	; 5ee6
	defb 006h	; 5ee9
	defb 000h,0b0h,004h,000h,00fh,007h	; 5eea
	defb 03ch,0b0h,005h,001h,007h,006h	; 5ef0
	defb 00ch,040h,006h,000h,00dh,006h	; 5ef6
	defb 00eh,060h,006h,000h,004h,006h	; 5efc
	defb 016h,048h,002h,000h,004h,005h	; 5f02
	defb 01ah,080h,005h,001h,002h,006h	; 5f08
	defb 008h	; 5f0e
	defb 000h,040h,047h,006h	; 5f0f
	defb 036h,048h,009h,007h	; 5f13
	defb 036h,0a0h,008h,007h	; 5f17
	defb 03ah,098h,006h,006h	; 5f1b
	defb 03ah,088h,006h,006h	; 5f1f
	defb 03ah,078h,006h,007h	; 5f23
	defb 03ah,068h,006h,007h	; 5f27
	defb 03ah,058h,006h,006h	; 5f2b
	defb 000h	; 5f2f
	defb 000h	; 5f30
	defb 002h	; 5f31
	defb 002h,036h,088h,01eh	; 5f32
	defb 002h,036h,098h,000h	; 5f36
	defb 001h	; 5f3a
	defb 001h,002h,01eh,070h,090h,050h	; 5f3b
	defb 001h	; 5f41
	defb 001h,00ah,036h,098h,048h	; 5f42
	defb 000h	; 5f47
	defb 000h	; 5f48
	defb 005h	; 5f49
	defb 026h,0a0h,01ch,000h,001h,046h	; 5f4a
	defb 030h,0a0h,01ch,000h,001h,045h	; 5f50
	defb 028h,070h,024h,000h,001h,044h	; 5f56
	defb 026h,050h,00eh,000h,001h,043h	; 5f5c
	defb 02ch,050h,004h,000h,001h,042h	; 5f62

; ----------------------------------------------------------------------
; DATOS pantalla_05_14: Columna 5, fila 14: 1 enemigos, 2 caen, 2 dardos
;   0x5f68..0x5fbf  (87 bytes)
DATA_pantalla_05_14:
	defb 005h,00eh,057h	; 5f68
	defb 006h	; 5f6b
	defb 000h,0b0h,00dh,001h,004h,006h	; 5f6c
	defb 004h,090h,00bh,000h,003h,005h	; 5f72
	defb 010h,080h,00bh,000h,006h,006h	; 5f78
	defb 00ch,0b0h,00bh,000h,00dh,007h	; 5f7e
	defb 00ch,040h,00ch,000h,006h,005h	; 5f84
	defb 03ch,050h,00bh,001h,002h,006h	; 5f8a
	defb 002h	; 5f90
	defb 030h,0a0h,011h,007h	; 5f91
	defb 032h,0a0h,011h,006h	; 5f95
	defb 001h	; 5f99
	defb 00ch,001h,000h,01ah,050h,004h,024h,020h	; 5f9a  ....P.$ 
	defb 002h	; 5fa2
	defb 000h,028h,0a0h,006h,0a0h,050h,007h	; 5fa3
	defb 000h,02ch,0a0h,006h,0a0h,060h,006h	; 5faa
	defb 002h	; 5fb1
	defb 001h,030h,098h,050h	; 5fb2
	defb 001h,032h,098h,050h	; 5fb6
	defb 000h	; 5fba
	defb 000h	; 5fbb
	defb 000h	; 5fbc
	defb 000h	; 5fbd
	defb 000h	; 5fbe

; ----------------------------------------------------------------------
; DATOS pantalla_05_15: Columna 5, fila 15: 1 enemigos, 3 ascensores, 1
;   objetos
;   0x5fbf..0x601c  (93 bytes)
DATA_pantalla_05_15:
	defb 005h,00fh,05dh	; 5fbf
	defb 008h	; 5fc2
	defb 000h,040h,00ch,000h,008h,007h	; 5fc3
	defb 000h,080h,00dh,001h,002h,007h	; 5fc9
	defb 000h,0b0h,00bh,001h,002h,007h	; 5fcf
	defb 00ch,0b0h,00ch,000h,006h,007h	; 5fd5
	defb 03ch,0b0h,00bh,001h,007h,006h	; 5fdb
	defb 004h,098h,002h,000h,002h,006h	; 5fe1
	defb 00eh,078h,002h,002h,004h,006h	; 5fe7
	defb 010h,078h,002h,000h,014h,005h	; 5fed
	defb 000h	; 5ff3
	defb 001h	; 5ff4
	defb 014h,001h,000h,010h,050h,004h,038h,020h	; 5ff5  ....P.8 
	defb 000h	; 5ffd
	defb 000h	; 5ffe
	defb 003h	; 5fff
	defb 000h,0ffh,00eh,060h,004h,01ah	; 6000
	defb 000h,001h,028h,060h,020h,034h	; 6006
	defb 001h,0feh,038h,078h,090h,058h	; 600c
	defb 000h	; 6012
	defb 000h	; 6013
	defb 000h	; 6014
	defb 001h	; 6015
	defb 038h,0a0h,008h,000h,001h,046h	; 6016

; ----------------------------------------------------------------------
; DATOS pantalla_06_13: Columna 6, fila 13: 1 enemigos, 7 caen, 3 dardos
;   0x601c..0x60a4  (136 bytes)
DATA_pantalla_06_13:
	defb 006h,00dh,088h	; 601c
	defb 007h	; 601f
	defb 000h,040h,006h,000h,002h,006h	; 6020
	defb 000h,0b0h,005h,001h,007h,006h	; 6026
	defb 004h,0b0h,004h,000h,00fh,006h	; 602c
	defb 03ch,090h,005h,001h,005h,005h	; 6032
	defb 010h,040h,006h,000h,00ch,005h	; 6038
	defb 008h,060h,002h,001h,004h,005h	; 603e
	defb 004h,068h,002h,000h,003h,005h	; 6044
	defb 003h	; 604a
	defb 010h,0a0h,011h,007h	; 604b
	defb 014h,0a0h,011h,007h	; 604f
	defb 018h,0a0h,011h,007h	; 6053
	defb 001h	; 6057
	defb 005h,002h,001h,01ah,078h,0a0h,050h,030h	; 6058  ....x.P0
	defb 007h	; 6060
	defb 000h,020h,0a0h,002h,0a0h,050h,006h	; 6061
	defb 000h,024h,0a0h,002h,0a0h,058h,006h	; 6068
	defb 000h,028h,0a0h,002h,0a0h,060h,005h	; 606f
	defb 000h,02ch,0a0h,002h,0a0h,068h,005h	; 6076
	defb 000h,030h,0a0h,002h,0a0h,070h,004h	; 607d
	defb 000h,034h,0a0h,002h,0a0h,078h,004h	; 6084
	defb 000h,038h,0a0h,002h,0a0h,080h,003h	; 608b
	defb 003h	; 6092
	defb 001h,018h,098h,050h	; 6093
	defb 001h,014h,098h,050h	; 6097
	defb 001h,010h,098h,050h	; 609b
	defb 000h	; 609f
	defb 000h	; 60a0
	defb 000h	; 60a1
	defb 000h	; 60a2
	defb 000h	; 60a3

; ----------------------------------------------------------------------
; DATOS pantalla_07_13: Columna 7, fila 13: 4 dardos, 2 objetos
;   0x60a4..0x6101  (93 bytes)
DATA_pantalla_07_13:
	defb 007h,00dh,05dh	; 60a4
	defb 006h	; 60a7
	defb 000h,040h,006h,000h,010h,007h	; 60a8
	defb 000h,0b0h,004h,000h,010h,006h	; 60ae
	defb 000h,090h,005h,001h,005h,006h	; 60b4
	defb 004h,088h,006h,000h,00bh,004h	; 60ba
	defb 00ah,060h,006h,000h,00ch,003h	; 60c0
	defb 03ch,090h,005h,001h,005h,003h	; 60c6
	defb 004h	; 60cc
	defb 03ah,090h,006h,007h	; 60cd
	defb 03ah,078h,006h,005h	; 60d1
	defb 03ah,068h,006h,003h	; 60d5
	defb 004h,090h,000h,005h	; 60d9
	defb 000h	; 60dd
	defb 000h	; 60de
	defb 004h	; 60df
	defb 000h,006h,090h,036h	; 60e0
	defb 002h,036h,090h,006h	; 60e4
	defb 002h,036h,078h,004h	; 60e8
	defb 002h,036h,068h,004h	; 60ec
	defb 000h	; 60f0
	defb 000h	; 60f1
	defb 000h	; 60f2
	defb 000h	; 60f3
	defb 002h	; 60f4
	defb 028h,050h,00eh,000h,001h,046h	; 60f5
	defb 030h,050h,004h,000h,001h,046h	; 60fb

; ----------------------------------------------------------------------
; DATOS pantalla_06_14: Columna 6, fila 14: 2 enemigos, 1 ascensores, 2
;   objetos
;   0x6101..0x617c  (123 bytes)
DATA_pantalla_06_14:
	defb 006h,00eh,07bh	; 6101
	defb 00ch	; 6104
	defb 000h,040h,006h,000h,00bh,007h	; 6105
	defb 004h,070h,002h,001h,004h,005h	; 610b
	defb 006h,090h,002h,001h,004h,006h	; 6111
	defb 008h,090h,002h,000h,003h,004h	; 6117
	defb 016h,070h,002h,002h,005h,003h	; 611d
	defb 018h,070h,006h,000h,004h,005h	; 6123
	defb 028h,090h,006h,000h,004h,005h	; 6129
	defb 000h,0b0h,004h,000h,002h,007h	; 612f
	defb 010h,0b0h,004h,000h,00bh,005h	; 6135
	defb 03ch,0b0h,005h,001h,007h,005h	; 613b
	defb 038h,040h,006h,000h,002h,005h	; 6141
	defb 00ah,060h,006h,000h,002h,007h	; 6147
	defb 001h	; 614d
	defb 000h,050h,045h,007h	; 614e
	defb 002h	; 6152
	defb 00dh,001h,000h,016h,050h,004h,028h,020h	; 6153  ....P.( 
	defb 014h,001h,000h,01eh,080h,016h,024h,020h	; 615b  ......$ 
	defb 000h	; 6163
	defb 000h	; 6164
	defb 001h	; 6165
	defb 001h,002h,038h,080h,090h,050h	; 6166
	defb 000h	; 616c
	defb 000h	; 616d
	defb 000h	; 616e
	defb 002h	; 616f
	defb 032h,0a0h,004h,000h,001h,046h	; 6170
	defb 00ah,070h,008h,000h,001h,046h	; 6176

; ----------------------------------------------------------------------
; DATOS pantalla_07_14: Columna 7, fila 14: 3 dardos, 1 ascensores, 2 rayos, 1
;   objetos
;   0x617c..0x61f1  (117 bytes)
DATA_pantalla_07_14:
	defb 007h,00eh,075h	; 617c
	defb 007h	; 617f
	defb 000h,040h,006h,000h,003h,004h	; 6180
	defb 000h,0b0h,005h,001h,007h,004h	; 6186
	defb 004h,0b0h,004h,000h,00eh,006h	; 618c
	defb 03ch,0b0h,005h,001h,007h,005h	; 6192
	defb 014h,040h,006h,000h,00bh,006h	; 6198
	defb 01ah,080h,002h,000h,002h,006h	; 619e
	defb 01eh,080h,002h,003h,003h,007h	; 61a4
	defb 007h	; 61aa
	defb 004h,048h,01bh,087h	; 61ab
	defb 004h,078h,01bh,007h	; 61af
	defb 03ah,078h,01ch,007h	; 61b3
	defb 03ah,048h,01ch,007h	; 61b7
	defb 038h,0a0h,011h,007h	; 61bb
	defb 024h,0a0h,011h,007h	; 61bf
	defb 012h,0a0h,011h,007h	; 61c3
	defb 000h	; 61c7
	defb 000h	; 61c8
	defb 003h	; 61c9
	defb 001h,012h,098h,040h	; 61ca
	defb 001h,024h,098h,050h	; 61ce
	defb 001h,038h,098h,050h	; 61d2
	defb 001h	; 61d6
	defb 000h,001h,01ah,060h,004h,030h	; 61d7
	defb 002h	; 61dd
	defb 000h,00ah,006h,078h,03ah	; 61de
	defb 000h,014h,006h,048h,03ah	; 61e3
	defb 000h	; 61e8
	defb 000h	; 61e9
	defb 001h	; 61ea
	defb 004h,0a0h,02eh,00ch,001h,046h	; 61eb

; ----------------------------------------------------------------------
; DATOS pantalla_06_15: Columna 6, fila 15: 1 enemigos, 1 caen, 2 ascensores
;   0x61f1..0x624b  (90 bytes)
DATA_pantalla_06_15:
	defb 006h,00fh,05ah	; 61f1
	defb 005h	; 61f4
	defb 000h,040h,006h,000h,010h,002h	; 61f5
	defb 000h,0b0h,005h,001h,007h,002h	; 61fb
	defb 004h,0b0h,004h,000h,00ah,002h	; 6201
	defb 03ch,080h,005h,001h,004h,002h	; 6207
	defb 028h,068h,002h,003h,008h,006h	; 620d
	defb 005h	; 6213
	defb 038h,0b0h,03bh,002h	; 6214
	defb 03ch,0b0h,03eh,007h	; 6218
	defb 03ch,0a0h,047h,006h	; 621c
	defb 038h,070h,047h,006h	; 6220
	defb 030h,050h,048h,005h	; 6224
	defb 001h	; 6228
	defb 005h,002h,000h,018h,080h,004h,026h,030h	; 6229  ......&0
	defb 001h	; 6231
	defb 000h,004h,070h,006h,070h,050h,047h	; 6232
	defb 000h	; 6239
	defb 002h	; 623a
	defb 000h,001h,00ch,070h,008h,014h	; 623b
	defb 000h,001h,01eh,070h,018h,024h	; 6241
	defb 000h	; 6247
	defb 000h	; 6248
	defb 000h	; 6249
	defb 000h	; 624a

; ----------------------------------------------------------------------
; DATOS pantalla_07_15: Columna 7, fila 15: 2 caen, 1 ascensores
;   0x624b..0x629c  (81 bytes)
DATA_pantalla_07_15:
	defb 007h,00fh,051h	; 624b
	defb 008h	; 624e
	defb 000h,040h,006h,000h,010h,007h	; 624f
	defb 000h,0b0h,005h,001h,002h,007h	; 6255
	defb 004h,0b0h,004h,000h,002h,006h	; 625b
	defb 014h,0b0h,004h,000h,00ah,005h	; 6261
	defb 03ch,0b0h,005h,001h,007h,004h	; 6267
	defb 000h,080h,005h,001h,004h,006h	; 626d
	defb 012h,088h,002h,002h,003h,005h	; 6273
	defb 010h,048h,002h,002h,007h,004h	; 6279
	defb 000h	; 627f
	defb 000h	; 6280
	defb 002h	; 6281
	defb 000h,014h,0a0h,006h,0a0h,050h,007h	; 6282
	defb 000h,018h,0a0h,006h,0a0h,060h,007h	; 6289
	defb 000h	; 6290
	defb 001h	; 6291
	defb 000h,001h,022h,070h,01ah,038h	; 6292
	defb 000h	; 6298
	defb 000h	; 6299
	defb 000h	; 629a
	defb 000h	; 629b

; ----------------------------------------------------------------------
; DATOS pantalla_08_13: Columna 8, fila 13: 2 enemigos, 2 dardos, 1 objetos
;   0x629c..0x62f3  (87 bytes)
DATA_pantalla_08_13:
	defb 008h,00dh,057h	; 629c
	defb 006h	; 629f
	defb 000h,040h,006h,000h,010h,006h	; 62a0
	defb 000h,0b0h,004h,000h,010h,007h	; 62a6
	defb 000h,090h,005h,001h,005h,006h	; 62ac
	defb 00ah,068h,006h,000h,007h,005h	; 62b2
	defb 022h,088h,006h,000h,004h,005h	; 62b8
	defb 03ch,0a0h,00bh,001h,006h,007h	; 62be
	defb 002h	; 62c4
	defb 004h,070h,000h,007h	; 62c5
	defb 004h,048h,000h,007h	; 62c9
	defb 002h	; 62cd
	defb 013h,001h,000h,016h,078h,00ah,022h,020h	; 62ce  ....x." 
	defb 013h,001h,000h,028h,098h,022h,02eh,020h	; 62d6  ...(.". 
	defb 000h	; 62de
	defb 002h	; 62df
	defb 000h,006h,070h,02ch	; 62e0
	defb 000h,006h,048h,038h	; 62e4
	defb 000h	; 62e8
	defb 000h	; 62e9
	defb 000h	; 62ea
	defb 000h	; 62eb
	defb 001h	; 62ec
	defb 014h,090h,030h,008h,001h,046h	; 62ed

; ----------------------------------------------------------------------
; DATOS pantalla_09_13: Columna 9, fila 13: 3 ascensores
;   0x62f3..0x6318  (37 bytes)
DATA_pantalla_09_13:
	defb 009h,00dh,025h	; 62f3
	defb 001h	; 62f6
	defb 000h,040h,006h,000h,010h,005h	; 62f7
	defb 000h	; 62fd
	defb 000h	; 62fe
	defb 000h	; 62ff
	defb 000h	; 6300
	defb 003h	; 6301
	defb 000h,0ffh,008h,060h,004h,014h	; 6302
	defb 000h,0ffh,01eh,070h,01ah,02ch	; 6308
	defb 000h,0ffh,032h,080h,02eh,038h	; 630e
	defb 000h	; 6314
	defb 000h	; 6315
	defb 000h	; 6316
	defb 000h	; 6317

; ----------------------------------------------------------------------
; DATOS pantalla_10_13: Columna 10, fila 13: 1 enemigos, 3 ascensores
;   0x6318..0x6345  (45 bytes)
DATA_pantalla_10_13:
	defb 00ah,00dh,02dh	; 6318
	defb 001h	; 631b
	defb 000h,040h,006h,000h,010h,007h	; 631c
	defb 000h	; 6322
	defb 001h	; 6323
	defb 005h,002h,000h,00ah,090h,002h,038h,030h	; 6324  ......80
	defb 000h	; 632c
	defb 000h	; 632d
	defb 003h	; 632e
	defb 000h,0ffh,008h,080h,004h,010h	; 632f
	defb 000h,001h,01ah,078h,014h,026h	; 6335
	defb 000h,001h,030h,080h,02ah,038h	; 633b
	defb 000h	; 6341
	defb 000h	; 6342
	defb 000h	; 6343
	defb 000h	; 6344

; ----------------------------------------------------------------------
; DATOS pantalla_11_13: Columna 11, fila 13: 2 enemigos, 2 ascensores
;   0x6345..0x6374  (47 bytes)
DATA_pantalla_11_13:
	defb 00bh,00dh,02fh	; 6345
	defb 001h	; 6348
	defb 000h,040h,006h,000h,010h,005h	; 6349
	defb 000h	; 634f
	defb 002h	; 6350
	defb 005h,001h,000h,004h,068h,002h,016h,030h	; 6351  ....h..0
	defb 005h,002h,000h,018h,080h,014h,03ah,030h	; 6359  ......:0
	defb 000h	; 6361
	defb 000h	; 6362
	defb 002h	; 6363
	defb 000h,001h,00ah,058h,004h,016h	; 6364
	defb 000h,001h,026h,070h,01ah,038h	; 636a
	defb 000h	; 6370
	defb 000h	; 6371
	defb 000h	; 6372
	defb 000h	; 6373

; ----------------------------------------------------------------------
; DATOS pantalla_12_13: Columna 12, fila 13: 1 dardos, 3 ascensores
;   0x6374..0x63a7  (51 bytes)
DATA_pantalla_12_13:
	defb 00ch,00dh,033h	; 6374
	defb 002h	; 6377
	defb 000h,040h,006h,000h,010h,002h	; 6378
	defb 03ch,0b0h,005h,001h,007h,002h	; 637e
	defb 001h	; 6384
	defb 03ah,098h,006h,007h	; 6385
	defb 000h	; 6389
	defb 000h	; 638a
	defb 001h	; 638b
	defb 002h,036h,098h,000h	; 638c
	defb 003h	; 6390
	defb 000h,001h,00ah,070h,004h,012h	; 6391
	defb 000h,001h,016h,080h,014h,01eh	; 6397
	defb 000h,001h,022h,090h,020h,02ah	; 639d
	defb 000h	; 63a3
	defb 000h	; 63a4
	defb 000h	; 63a5
	defb 000h	; 63a6

; ----------------------------------------------------------------------
; DATOS pantalla_09_10: Columna 9, fila 10: 5 ascensores
;   0x63a7..0x63e6  (63 bytes)
DATA_pantalla_09_10:
	defb 009h,00ah,03fh	; 63a7
	defb 002h	; 63aa
	defb 000h,0b0h,005h,001h,008h,004h	; 63ab
	defb 004h,0b0h,004h,000h,00fh,004h	; 63b1
	defb 002h	; 63b7
	defb 004h,098h,000h,007h	; 63b8
	defb 03ch,050h,047h,003h	; 63bc
	defb 000h	; 63c0
	defb 000h	; 63c1
	defb 000h	; 63c2
	defb 005h	; 63c3
	defb 000h,001h,028h,058h,020h,02ch	; 63c4
	defb 000h,001h,012h,060h,00ah,01ah	; 63ca
	defb 000h,001h,012h,080h,00ah,01ch	; 63d0
	defb 000h,0ffh,016h,090h,00ah,022h	; 63d6
	defb 000h,001h,02ah,090h,026h,03ah	; 63dc
	defb 000h	; 63e2
	defb 000h	; 63e3
	defb 000h	; 63e4
	defb 000h	; 63e5

; ----------------------------------------------------------------------
; DATOS pantalla_10_10: Columna 10, fila 10: 1 dardos
;   0x63e6..0x641b  (53 bytes)
DATA_pantalla_10_10:
	defb 00ah,00ah,035h	; 63e6
	defb 004h	; 63e9
	defb 000h,050h,006h,000h,003h,005h	; 63ea
	defb 000h,0b0h,004h,000h,010h,004h	; 63f0
	defb 004h,088h,006h,000h,00bh,006h	; 63f6
	defb 030h,078h,006h,000h,004h,006h	; 63fc
	defb 003h	; 6402
	defb 030h,088h,048h,006h	; 6403
	defb 010h,040h,044h,006h	; 6407
	defb 02eh,090h,006h,007h	; 640b
	defb 000h	; 640f
	defb 000h	; 6410
	defb 001h	; 6411
	defb 002h,02ah,090h,000h	; 6412
	defb 000h	; 6416
	defb 000h	; 6417
	defb 000h	; 6418
	defb 000h	; 6419
	defb 000h	; 641a

; ----------------------------------------------------------------------
; DATOS pantalla_09_11: Columna 9, fila 11: 2 enemigos
;   0x641b..0x6450  (53 bytes)
DATA_pantalla_09_11:
	defb 009h,00bh,035h	; 641b
	defb 004h	; 641e
	defb 000h,0b0h,005h,001h,007h,006h	; 641f
	defb 000h,040h,006h,000h,002h,006h	; 6425
	defb 00ch,060h,006h,000h,006h,006h	; 642b
	defb 02ch,080h,006h,000h,005h,006h	; 6431
	defb 000h	; 6437
	defb 002h	; 6438
	defb 005h,002h,000h,016h,070h,00ch,01eh,030h	; 6439  ....p..0
	defb 00ch,001h,000h,034h,090h,02ch,03ch,020h	; 6441  ...4.,< 
	defb 000h	; 6449
	defb 000h	; 644a
	defb 000h	; 644b
	defb 000h	; 644c
	defb 000h	; 644d
	defb 000h	; 644e
	defb 000h	; 644f

; ----------------------------------------------------------------------
; DATOS pantalla_10_11: Columna 10, fila 11: nada que se mueva
;   0x6450..0x646f  (31 bytes)
DATA_pantalla_10_11:
	defb 00ah,00bh,01fh	; 6450
	defb 001h	; 6453
	defb 000h,080h,006h,000h,002h,006h	; 6454
	defb 003h	; 645a
	defb 008h,090h,047h,006h	; 645b
	defb 00ch,0a0h,044h,007h	; 645f
	defb 010h,0b0h,046h,006h	; 6463
	defb 000h	; 6467
	defb 000h	; 6468
	defb 000h	; 6469
	defb 000h	; 646a
	defb 000h	; 646b
	defb 000h	; 646c
	defb 000h	; 646d
	defb 000h	; 646e

; ----------------------------------------------------------------------
; DATOS pantalla_09_12: Columna 9, fila 12: 2 ascensores
;   0x646f..0x649a  (43 bytes)
DATA_pantalla_09_12:
	defb 009h,00ch,02bh	; 646f
	defb 003h	; 6472
	defb 000h,0b0h,005h,001h,008h,004h	; 6473
	defb 00eh,098h,006h,000h,003h,004h	; 6479
	defb 034h,070h,006h,000h,002h,004h	; 647f
	defb 000h	; 6485
	defb 000h	; 6486
	defb 000h	; 6487
	defb 000h	; 6488
	defb 002h	; 6489
	defb 000h,001h,030h,088h,026h,038h	; 648a
	defb 000h,001h,01ch,098h,01ah,030h	; 6490
	defb 000h	; 6496
	defb 000h	; 6497
	defb 000h	; 6498
	defb 000h	; 6499

; ----------------------------------------------------------------------
; DATOS pantalla_10_12: Columna 10, fila 12: 1 enemigos, 1 ascensores
;   0x649a..0x64c1  (39 bytes)
DATA_pantalla_10_12:
	defb 00ah,00ch,027h	; 649a
	defb 002h	; 649d
	defb 00ch,088h,006h,000h,004h,006h	; 649e
	defb 01eh,068h,006h,000h,004h,005h	; 64a4
	defb 000h	; 64aa
	defb 001h	; 64ab
	defb 005h,002h,000h,014h,098h,006h,024h,030h	; 64ac  ......$0
	defb 000h	; 64b4
	defb 000h	; 64b5
	defb 001h	; 64b6
	defb 000h,001h,032h,060h,02eh,038h	; 64b7
	defb 000h	; 64bd
	defb 000h	; 64be
	defb 000h	; 64bf
	defb 000h	; 64c0

; ----------------------------------------------------------------------
; DATOS pantalla_11_10: Columna 11, fila 10: 1 enemigos
;   0x64c1..0x64f8  (55 bytes)
DATA_pantalla_11_10:
	defb 00bh,00ah,037h	; 64c1
	defb 005h	; 64c4
	defb 000h,0b0h,004h,000h,010h,006h	; 64c5
	defb 000h,078h,006h,000h,003h,004h	; 64cb
	defb 00ch,068h,006h,000h,007h,005h	; 64d1
	defb 028h,058h,006h,000h,003h,005h	; 64d7
	defb 034h,048h,006h,000h,002h,005h	; 64dd
	defb 001h	; 64e3
	defb 03ch,040h,003h,007h	; 64e4
	defb 001h	; 64e8
	defb 00dh,001h,000h,01ah,078h,00ch,024h,020h	; 64e9  ....x.$ 
	defb 000h	; 64f1
	defb 000h	; 64f2
	defb 000h	; 64f3
	defb 000h	; 64f4
	defb 000h	; 64f5
	defb 000h	; 64f6
	defb 000h	; 64f7

; ----------------------------------------------------------------------
; DATOS pantalla_12_10: Columna 12, fila 10: 1 objetos
;   0x64f8..0x6523  (43 bytes)
DATA_pantalla_12_10:
	defb 00ch,00ah,02bh	; 64f8
	defb 004h	; 64fb
	defb 000h,0b0h,004h,000h,00fh,004h	; 64fc
	defb 03ch,0b0h,005h,001h,007h,006h	; 6502
	defb 038h,040h,006h,000h,002h,005h	; 6508
	defb 000h,040h,00bh,000h,003h,007h	; 650e
	defb 000h	; 6514
	defb 000h	; 6515
	defb 000h	; 6516
	defb 000h	; 6517
	defb 000h	; 6518
	defb 000h	; 6519
	defb 000h	; 651a
	defb 000h	; 651b
	defb 001h	; 651c
	defb 038h,050h,032h,009h,001h,046h	; 651d

; ----------------------------------------------------------------------
; DATOS pantalla_11_11: Columna 11, fila 11: 3 objetos
;   0x6523..0x654e  (43 bytes)
DATA_pantalla_11_11:
	defb 00bh,00bh,02bh	; 6523
	defb 002h	; 6526
	defb 000h,058h,006h,000h,005h,006h	; 6527
	defb 014h,068h,006h,000h,00ah,005h	; 652d
	defb 000h	; 6533
	defb 000h	; 6534
	defb 000h	; 6535
	defb 000h	; 6536
	defb 000h	; 6537
	defb 000h	; 6538
	defb 000h	; 6539
	defb 000h	; 653a
	defb 003h	; 653b
	defb 01ch,078h,00eh,000h,001h,046h	; 653c
	defb 024h,078h,024h,000h,001h,045h	; 6542
	defb 02ch,078h,004h,000h,001h,044h	; 6548

; ----------------------------------------------------------------------
; DATOS pantalla_12_11: Columna 12, fila 11: 4 dardos, 2 rayos
;   0x654e..0x65b7  (105 bytes)
DATA_pantalla_12_11:
	defb 00ch,00bh,069h	; 654e
	defb 005h	; 6551
	defb 004h,068h,006h,000h,00eh,005h	; 6552
	defb 004h,088h,005h,001h,002h,003h	; 6558
	defb 000h,0b0h,00bh,000h,003h,002h	; 655e
	defb 03ch,0b0h,005h,001h,008h,004h	; 6564
	defb 038h,088h,005h,001h,002h,003h	; 656a
	defb 009h	; 6570
	defb 038h,0b0h,047h,006h	; 6571
	defb 036h,088h,01ch,047h	; 6575
	defb 036h,080h,006h,047h	; 6579
	defb 036h,078h,01ch,046h	; 657d
	defb 036h,070h,006h,046h	; 6581
	defb 008h,088h,01bh,047h	; 6585
	defb 008h,078h,01bh,047h	; 6589
	defb 008h,080h,000h,046h	; 658d
	defb 008h,070h,000h,046h	; 6591
	defb 000h	; 6595
	defb 000h	; 6596
	defb 004h	; 6597
	defb 000h,00ah,080h,032h	; 6598
	defb 002h,032h,080h,00ah	; 659c
	defb 000h,00ah,070h,032h	; 65a0
	defb 002h,032h,070h,00ah	; 65a4
	defb 000h	; 65a8
	defb 002h	; 65a9
	defb 000h,00ah,00ah,088h,036h	; 65aa
	defb 000h,00ah,00ah,078h,036h	; 65af
	defb 000h	; 65b4
	defb 000h	; 65b5
	defb 000h	; 65b6

; ----------------------------------------------------------------------
; DATOS pantalla_11_12: Columna 11, fila 12: 2 ascensores, 1 rayos
;   0x65b7..0x65ef  (56 bytes)
DATA_pantalla_11_12:
	defb 00bh,00ch,038h	; 65b7
	defb 003h	; 65ba
	defb 010h,050h,002h,000h,002h,005h	; 65bb
	defb 010h,0a8h,002h,000h,002h,003h	; 65c1
	defb 016h,068h,006h,000h,005h,005h	; 65c7
	defb 002h	; 65cd
	defb 010h,058h,009h,005h	; 65ce
	defb 010h,0a0h,008h,005h	; 65d2
	defb 000h	; 65d6
	defb 000h	; 65d7
	defb 000h	; 65d8
	defb 002h	; 65d9
	defb 000h,001h,02eh,080h,02ah,038h	; 65da
	defb 000h,001h,006h,060h,004h,00ch	; 65e0
	defb 001h	; 65e6
	defb 001h,00ah,010h,098h,058h	; 65e7
	defb 000h	; 65ec
	defb 000h	; 65ed
	defb 000h	; 65ee

; ----------------------------------------------------------------------
; DATOS pantalla_12_12: Columna 12, fila 12: 2 ascensores. Es la ultima y
;   lleva un 0 en el tamano
;   0x65ef..0x661a  (43 bytes)
DATA_pantalla_12_12:
	defb 00ch,00ch,000h	; 65ef
	defb 003h	; 65f2
	defb 03ch,0b0h,005h,001h,007h,004h	; 65f3
	defb 038h,040h,006h,000h,002h,004h	; 65f9
	defb 014h,078h,006h,000h,003h,004h	; 65ff
	defb 000h	; 6605
	defb 000h	; 6606
	defb 000h	; 6607
	defb 000h	; 6608
	defb 002h	; 6609
	defb 000h,001h,00ah,078h,004h,010h	; 660a
	defb 000h,001h,028h,060h,020h,036h	; 6610
	defb 000h	; 6616
	defb 000h	; 6617
	defb 000h	; 6618
	defb 000h	; 6619

; ----------------------------------------------------------------------
; DATOS relleno_661A: Relleno entre las pantallas y los sprites
;   0x661a..0x6626  (12 bytes)
DATA_relleno_661A:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 661a  ............

; ----------------------------------------------------------------------
; DATOS phantomas: Los diez dibujos de Phantomas
;   0x6626..0x6766  (320 bytes)

; ----------------------------------------------------------------------
; LOS SPRITES. Phantomas, diez dibujos de 16 x 16 (32 bytes, por filas de casillas): andando a la derecha (4), a la izquierda
; (4) y saltando a un lado y al otro.
; ----------------------------------------------------------------------
DATA_phantomas:
	defb 000h,00bh,017h,01fh,00dh,002h,004h,007h,000h,0c0h,020h,010h,090h,0e0h,000h,080h	; 6626  .......... .....
	defb 00dh,00bh,009h,005h,06fh,078h,03ch,00ch,080h,0c0h,0c0h,088h,05ch,0dch,038h,070h	; 6636  ....ox<.....\.8p
	defb 00bh,017h,01fh,00dh,002h,000h,007h,005h,0c0h,020h,010h,090h,0e0h,000h,000h,080h	; 6646  ......... ......
	defb 00dh,00ch,00dh,007h,007h,001h,007h,007h,080h,0c0h,0c0h,080h,080h,060h,0e0h,080h	; 6656  .............`..
	defb 000h,00bh,017h,01fh,00dh,002h,004h,007h,000h,0c0h,020h,010h,090h,0e0h,000h,080h	; 6666  .......... .....
	defb 00dh,00eh,00eh,007h,017h,03ch,01ch,00eh,080h,0c0h,048h,09ch,05ch,038h,030h,000h	; 6676  .....<....H.\80.
	defb 00bh,017h,01fh,00dh,002h,000h,007h,005h,0c0h,020h,010h,090h,0e0h,000h,000h,080h	; 6686  ......... ......
	defb 00dh,00ch,00dh,007h,007h,001h,007h,007h,080h,0c0h,0c0h,080h,080h,060h,0e0h,080h	; 6696  .............`..
	defb 000h,003h,004h,008h,009h,007h,000h,001h,000h,0d0h,0e8h,0f8h,0b0h,040h,020h,0e0h	; 66a6  .............@ .
	defb 001h,003h,003h,011h,03ah,03bh,01ch,00eh,0b0h,0d0h,090h,0a0h,0f6h,01eh,03ch,030h	; 66b6  ....:;........<0
	defb 003h,004h,008h,009h,007h,000h,000h,001h,0d0h,0e8h,0f8h,0b0h,040h,000h,0e0h,0a0h	; 66c6  ............@...
	defb 001h,003h,003h,001h,001h,006h,007h,001h,0b0h,030h,0b0h,0e0h,0e0h,080h,0e0h,0e0h	; 66d6  .........0......
	defb 000h,003h,004h,008h,009h,007h,000h,001h,000h,0d0h,0e8h,0f8h,0b0h,040h,020h,0e0h	; 66e6  .............@ .
	defb 001h,003h,012h,039h,03ah,01ch,00ch,000h,0b0h,070h,070h,0e0h,0e8h,03ch,038h,070h	; 66f6  ...9:....pp..<8p
	defb 003h,004h,008h,009h,007h,000h,000h,001h,0d0h,0e8h,0f8h,0b0h,040h,000h,0e0h,0a0h	; 6706  ............@...
	defb 001h,003h,003h,001h,001h,006h,007h,001h,0b0h,030h,0b0h,0e0h,0e0h,080h,0e0h,0e0h	; 6716  .........0......
	defb 000h,005h,00bh,00fh,005h,003h,004h,007h,000h,0e0h,090h,088h,0c8h,070h,000h,080h	; 6726  .............p..
	defb 00dh,00eh,00eh,007h,06eh,070h,03ch,018h,080h,0c0h,040h,080h,000h,000h,000h,000h	; 6736  ....np<...@.....
	defb 000h,007h,009h,011h,013h,00eh,000h,001h,000h,0a0h,0d0h,0f0h,0a0h,0c0h,020h,0e0h	; 6746  .............. .
	defb 001h,003h,002h,001h,000h,000h,000h,000h,0b0h,070h,070h,0e0h,076h,00eh,03ch,018h	; 6756  .........pp.v.<.

; ----------------------------------------------------------------------
; DATOS cochecito: Enemigo 0x00, el coche del foso: 8 dibujos de 4 x 2
;   casillas
;   0x6766..0x6966  (512 bytes)
DATA_cochecito:
	defb 000h,000h,001h,03fh,03fh,000h,000h,00fh,030h,030h,061h,05eh,02ch,074h,078h,000h,000h,000h,011h,0eeh,044h,000h,000h,07ch,000h,000h,010h,0efh,044h,000h,000h,000h	; 6766  ...??...00a^,tx.....D..|....D...
	defb 0d8h,0b7h,0efh,0dah,01dh,01ah,00fh,007h,0beh,07fh,0bfh,0eeh,0d4h,0c0h,080h,000h,086h,03bh,07dh,0eeh,0c6h,0eeh,07ch,038h,0f0h,060h,0f0h,0ach,050h,000h,000h,000h	; 6786  .................;}...|8.`..P...
	defb 000h,000h,001h,01fh,01fh,000h,000h,00fh,030h,030h,062h,05dh,02ch,074h,078h,000h,000h,000h,022h,0ddh,088h,000h,000h,07ch,000h,000h,020h,0dfh,088h,000h,000h,000h	; 67a6  ........00b],tx..."....|.. .....
	defb 0d8h,0b7h,0efh,0ddh,018h,01dh,00fh,007h,0beh,07fh,0bfh,0eeh,0d4h,0c0h,080h,000h,086h,03bh,07dh,0d6h,0eeh,0d6h,07ch,038h,0f0h,060h,0f0h,0ach,050h,000h,000h,000h	; 67c6  .................;}...|8.`..P...
	defb 000h,000h,001h,03fh,03fh,000h,000h,00fh,030h,030h,064h,05fh,02dh,074h,078h,000h,000h,000h,044h,0bbh,011h,000h,000h,07ch,000h,000h,044h,0bfh,010h,000h,000h,000h	; 67e6  ...??...00d_-tx...D....|..D.....
	defb 0d8h,0b7h,0efh,0dah,01dh,01ah,00fh,007h,0beh,07fh,0bfh,0eeh,0d4h,0c0h,080h,000h,086h,03bh,07dh,0eeh,0c6h,0eeh,07ch,038h,0f0h,060h,0f0h,0ach,050h,000h,000h,000h	; 6806  .................;}...|8.`..P...
	defb 000h,000h,001h,01fh,01fh,000h,000h,00fh,030h,030h,064h,05fh,02eh,074h,078h,000h,000h,000h,088h,077h,022h,000h,000h,07ch,000h,000h,088h,077h,020h,000h,000h,000h	; 6826  ........00d_.tx....w"..|...w ...
	defb 0d8h,0b7h,0efh,0ddh,018h,01dh,00fh,007h,0beh,07fh,0bfh,0eeh,0d4h,0c0h,080h,000h,086h,03bh,07dh,0d6h,0eeh,0d6h,07ch,038h,0f0h,060h,0f0h,0ach,050h,000h,000h,000h	; 6846  .................;}...|8.`..P...
	defb 000h,000h,008h,0f7h,022h,000h,000h,000h,000h,000h,088h,077h,022h,000h,000h,03eh,00ch,00ch,086h,07ah,034h,02eh,01eh,000h,000h,000h,080h,0fch,0fch,000h,000h,0f0h	; 6866  ...."......w"..>...z4...........
	defb 00fh,006h,00fh,035h,00ah,000h,000h,000h,061h,0dch,0beh,077h,063h,077h,03eh,01ch,07dh,0feh,0fdh,077h,02bh,003h,001h,000h,01bh,0edh,0f7h,05bh,0b8h,058h,0f0h,0e0h	; 6886  ...5....a..wcw>.}..w+......[.X..
	defb 000h,000h,004h,0fbh,011h,000h,000h,000h,000h,000h,044h,0bbh,011h,000h,000h,03eh,00ch,00ch,046h,0bah,034h,02eh,01eh,000h,000h,000h,080h,0f8h,0f8h,000h,000h,0f0h	; 68a6  ..........D....>..F.4...........
	defb 00fh,006h,00fh,035h,00ah,000h,000h,000h,061h,0dch,0beh,06bh,077h,06bh,03eh,01ch,07dh,0feh,0fdh,077h,02bh,003h,001h,000h,01bh,0edh,0f7h,0bbh,018h,0b8h,0f0h,0e0h	; 68c6  ...5....a..kwk>.}..w+...........
	defb 000h,000h,022h,0fdh,008h,000h,000h,000h,000h,000h,022h,0ddh,088h,000h,000h,03eh,00ch,00ch,026h,0fah,0b4h,02eh,01eh,000h,000h,000h,080h,0fch,0fch,000h,000h,0f0h	; 68e6  .."......."....>..&.............
	defb 00fh,006h,00fh,035h,00ah,000h,000h,000h,061h,0dch,0beh,077h,063h,077h,03eh,01ch,07dh,0feh,0fdh,077h,02bh,003h,001h,000h,01bh,0edh,0f7h,05bh,0b8h,058h,0f0h,0e0h	; 6906  ...5....a..wcw>.}..w+......[.X..
	defb 000h,000h,011h,0eeh,004h,000h,000h,000h,000h,000h,011h,0eeh,044h,000h,000h,03eh,00ch,00ch,026h,0fah,074h,02eh,01eh,000h,000h,000h,080h,0f8h,0f8h,000h,000h,0f0h	; 6926  ............D..>..&.t...........
	defb 00fh,006h,00fh,035h,00ah,000h,000h,000h,061h,0dch,0beh,06bh,077h,06bh,03eh,01ch,07dh,0feh,0fdh,077h,02bh,003h,001h,000h,01bh,0edh,0f7h,0bbh,018h,0b8h,0f0h,0e0h	; 6946  ...5....a..kwk>.}..w+...........

; ----------------------------------------------------------------------
; DATOS calavera: Enemigo 0x01, la calavera: 8 dibujos de 2 x 2 casillas
;   0x6966..0x6a66  (256 bytes)
DATA_calavera:
	defb 000h,000h,007h,01fh,03fh,07fh,07fh,0ffh,000h,000h,0f0h,0ech,0feh,0feh,0b8h,070h	; 6966  ....?..........p
	defb 0feh,0ffh,0ffh,06fh,034h,00fh,00fh,007h,0b1h,07eh,0beh,0ffh,0d5h,02ah,055h,0ffh	; 6976  ...o4....~...*U.
	defb 000h,007h,01fh,03fh,07fh,07fh,0ffh,0feh,000h,0f0h,0ech,0feh,0feh,0b8h,070h,0b1h	; 6986  ...?..........p.
	defb 0ffh,0feh,06fh,034h,00fh,00fh,007h,000h,07eh,0beh,0ffh,0d5h,005h,050h,0f5h,0ffh	; 6996  ..o4....~....P..
	defb 007h,01fh,03fh,07fh,07eh,0ffh,0feh,0ffh,0f0h,0ech,0feh,0feh,0b8h,070h,0b1h,07eh	; 69a6  ..?.~........p.~
	defb 0ffh,06fh,034h,00fh,00fh,007h,000h,000h,0beh,0ffh,0d5h,02ah,055h,0ffh,000h,000h	; 69b6  .o4........*U...
	defb 000h,007h,01fh,03fh,07fh,07fh,0ffh,0feh,000h,0f0h,0ech,0feh,0feh,0b8h,050h,0b1h	; 69c6  ...?..........P.
	defb 0ffh,0ffh,06fh,034h,00fh,00fh,007h,000h,05eh,0beh,0ffh,0d5h,005h,050h,0f5h,00fh	; 69d6  ..o4....^....P..
	defb 000h,00fh,037h,07fh,07fh,01dh,00ah,08dh,000h,0e0h,0f8h,0fch,0feh,0feh,0ffh,07fh	; 69e6  ..7.............
	defb 07ah,07dh,0ffh,0abh,0a0h,00ah,0afh,0f0h,0ffh,0ffh,0f6h,02ch,0f0h,0f0h,0e0h,000h	; 69f6  z}.........,....
	defb 00fh,037h,07fh,07fh,01dh,00eh,08dh,07eh,0e0h,0f8h,0fch,0feh,07eh,0ffh,07fh,0ffh	; 6a06  .7.....~....~...
	defb 07dh,0ffh,0abh,054h,0aah,0ffh,000h,000h,0ffh,0f6h,02ch,0f0h,0f0h,0e0h,000h,000h	; 6a16  }..T......,.....
	defb 000h,00fh,037h,07fh,07fh,01dh,00eh,08dh,000h,0e0h,0f8h,0fch,0feh,0feh,0ffh,07fh	; 6a26  ..7.............
	defb 07eh,07dh,0ffh,0abh,0a0h,00ah,0afh,0ffh,0ffh,07fh,0f6h,02ch,0f0h,0f0h,0e0h,000h	; 6a36  ~}.........,....
	defb 000h,000h,00fh,037h,07fh,07fh,01dh,00eh,000h,000h,0e0h,0f8h,0fch,0feh,0feh,0ffh	; 6a46  ...7............
	defb 08dh,07eh,07dh,0ffh,0abh,054h,0aah,0ffh,07fh,0ffh,0ffh,0f6h,02ch,0f0h,0f0h,0e0h	; 6a56  .~}..T......,...

; ----------------------------------------------------------------------
; DATOS muneco: Enemigo 0x02, el muneco azul: 8 dibujos de 2 x 2 casillas
;   0x6a66..0x6b66  (256 bytes)
DATA_muneco:
	defb 001h,003h,003h,007h,01dh,037h,02eh,02fh,080h,0c0h,040h,0f0h,0f8h,0f8h,0b0h,080h	; 6a66  .....7./..@.....
	defb 00fh,01fh,01dh,00dh,004h,00fh,01fh,00fh,000h,080h,080h,080h,080h,0c0h,0a0h,040h	; 6a76  ...............@
	defb 001h,003h,003h,007h,00fh,017h,016h,017h,080h,0c0h,040h,0f0h,0f8h,0f8h,0b0h,080h	; 6a86  ..........@.....
	defb 01bh,00eh,00fh,067h,0fch,0f4h,06ah,016h,080h,000h,080h,0c0h,0c0h,0f8h,0f4h,068h	; 6a96  ...g..j........h
	defb 001h,003h,003h,007h,00fh,017h,00ah,01dh,080h,0c0h,040h,0f0h,0f8h,0f8h,0b0h,080h	; 6aa6  ..........@.....
	defb 01dh,01eh,007h,003h,004h,00fh,017h,00bh,080h,000h,080h,080h,080h,0c0h,0e0h,0e0h	; 6ab6  ................
	defb 001h,003h,003h,007h,00fh,017h,016h,017h,080h,0c0h,040h,0f0h,0f8h,0f8h,0b0h,080h	; 6ac6  ..........@.....
	defb 01bh,00fh,00fh,066h,0fch,0fbh,077h,03bh,080h,080h,000h,000h,0c0h,002h,002h,001h	; 6ad6  ...f..w;........
	defb 001h,003h,002h,00fh,01fh,01fh,00dh,001h,080h,0c0h,0c0h,0e0h,0f0h,0e8h,068h,0e8h	; 6ae6  ..............h.
	defb 001h,001h,000h,000h,003h,007h,00bh,005h,0d8h,0f0h,0f0h,066h,03fh,0dfh,0eeh,0dch	; 6af6  ...........f?...
	defb 001h,003h,002h,00fh,01fh,01fh,00dh,001h,080h,0c0h,0c0h,0e0h,0f0h,0e8h,050h,0b8h	; 6b06  ..............P.
	defb 001h,000h,001h,001h,001h,003h,007h,007h,0b8h,078h,0e0h,0c0h,020h,0f0h,0e8h,0d0h	; 6b16  .........x.. ...
	defb 001h,003h,002h,00fh,01fh,01fh,00dh,001h,080h,0c0h,0c0h,0e0h,0f0h,0e8h,068h,0e8h	; 6b26  ..............h.
	defb 001h,000h,001h,003h,003h,01fh,02fh,016h,0d8h,070h,0f0h,0e6h,03fh,02fh,056h,068h	; 6b36  ....../..p..?/Vh
	defb 001h,003h,002h,00fh,01fh,01fh,00dh,001h,080h,0c0h,0c0h,0e0h,0b8h,0ech,074h,0f4h	; 6b46  ..............t.
	defb 000h,001h,001h,001h,001h,003h,005h,002h,0f0h,0f8h,0b8h,0b0h,020h,0f0h,0f8h,0f0h	; 6b56  ............ ...

; ----------------------------------------------------------------------
; DATOS ojo: Enemigo 0x03, el ojo con parpado: 8 dibujos de 2 x 2 casillas
;   0x6b66..0x6c66  (256 bytes)
DATA_ojo:
	defb 000h,000h,000h,000h,000h,000h,007h,01fh,000h,000h,000h,000h,000h,000h,0c0h,0f0h	; 6b66  ................
	defb 07fh,0bfh,07ch,0bfh,05fh,007h,00ch,010h,0d8h,0fch,07eh,0fbh,0f0h,0c0h,000h,000h	; 6b76  ..|._.....~.....
	defb 000h,000h,004h,00ch,016h,00ch,016h,01eh,000h,000h,000h,000h,000h,000h,000h,0c0h	; 6b86  ................
	defb 00dh,077h,0bah,07fh,0bfh,05fh,007h,01ch,070h,058h,0fch,0feh,0fbh,0f0h,0c0h,000h	; 6b96  .w..._..pX......
	defb 000h,000h,000h,000h,000h,000h,007h,01fh,000h,000h,000h,000h,000h,000h,0c0h,0f0h	; 6ba6  ................
	defb 07fh,0bfh,07ch,0bfh,05fh,007h,00ch,010h,0d8h,0fch,07eh,0fbh,0f0h,0c0h,000h,000h	; 6bb6  ..|._.....~.....
	defb 000h,000h,000h,000h,000h,007h,01fh,05fh,000h,000h,000h,000h,000h,0c0h,0f0h,0d8h	; 6bc6  ......._........
	defb 0bfh,07ch,0bbh,05fh,007h,01ah,003h,006h,0fch,0feh,07bh,0b0h,000h,080h,000h,000h	; 6bd6  .|._......{.....
	defb 000h,000h,000h,000h,000h,003h,00fh,01bh,000h,000h,000h,000h,000h,0e0h,0f8h,0fah	; 6be6  ................
	defb 03fh,07fh,0deh,00dh,000h,001h,000h,000h,0fdh,03eh,0ddh,0fah,0e0h,058h,0c0h,060h	; 6bf6  ?........>...X.`
	defb 000h,000h,000h,000h,000h,000h,003h,00fh,000h,000h,000h,000h,000h,000h,0e0h,0f8h	; 6c06  ................
	defb 01bh,03fh,07eh,0dfh,00fh,003h,000h,000h,0feh,0fdh,03eh,0fdh,0fah,0e0h,030h,008h	; 6c16  .?~.......>...0.
	defb 000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,020h,030h,068h,030h,068h,078h	; 6c26  .......... 0h0hx
	defb 00eh,01ah,03fh,07fh,0dfh,00fh,003h,000h,0b0h,0eeh,05dh,0feh,0fdh,0fah,0e0h,038h	; 6c36  ..?.......]....8
	defb 000h,000h,000h,000h,000h,000h,003h,00fh,000h,000h,000h,000h,000h,000h,0e0h,0f8h	; 6c46  ................
	defb 01bh,03fh,07eh,0dfh,00fh,003h,000h,000h,0feh,0fdh,03eh,0fdh,0fah,0e0h,030h,008h	; 6c56  .?~.......>...0.

; ----------------------------------------------------------------------
; DATOS aranya: Enemigo 0x04, la arana: 4 dibujos de 2 x 2 casillas
;   0x6c66..0x6ce6  (128 bytes)
DATA_aranya:
	defb 003h,007h,00fh,00fh,00eh,007h,073h,0d9h,0c0h,060h,0b0h,050h,0b0h,060h,08ch,03ah	; 6c66  ......s..`.P.`.:
	defb 087h,0b7h,06fh,045h,05ah,0d2h,082h,000h,0c3h,0d9h,0edh,044h,0b6h,08ah,08ah,000h	; 6c76  ..oEZ......D....
	defb 001h,003h,007h,007h,007h,003h,031h,04ch,0e0h,0b0h,0d8h,0a8h,0d8h,0f0h,0e0h,094h	; 6c86  ......1L........
	defb 053h,0abh,097h,012h,021h,021h,020h,000h,0fbh,0edh,0f6h,0a2h,042h,042h,004h,000h	; 6c96  S...!! .....BB..
	defb 003h,007h,00fh,00fh,00fh,007h,003h,019h,0c0h,060h,0b0h,050h,0b0h,060h,0c0h,038h	; 6ca6  .........`.P.`.8
	defb 02fh,047h,0efh,025h,052h,052h,022h,000h,0c6h,0d9h,0edh,044h,0b6h,09ah,08ah,000h	; 6cb6  /G.%RR"....D....
	defb 001h,003h,007h,007h,007h,003h,001h,00ch,0e0h,0f0h,0d8h,0a8h,0d8h,0b0h,0e0h,09ch	; 6cc6  ................
	defb 01bh,063h,04fh,052h,0adh,029h,044h,000h,0e3h,0f9h,0f4h,0aah,045h,045h,004h,008h	; 6cd6  .cOR.)D.....EE..

; ----------------------------------------------------------------------
; DATOS murcielago: Enemigo 0x05, el murcielago: 4 dibujos de 3 x 2 casillas
;   0x6ce6..0x6da6  (192 bytes)
DATA_murcielago:
	defb 000h,01ch,0bfh,0ffh,0ffh,07fh,01fh,00fh,000h,000h,000h,0bdh,0dbh,0ffh,0ffh,0dbh,000h,030h,0f9h,0ffh,0ffh,0feh,0f8h,0f0h	; 6ce6  .................0......
	defb 00eh,004h,000h,000h,000h,000h,000h,000h,081h,000h,000h,000h,000h,000h,000h,000h,070h,020h,000h,000h,000h,000h,000h,000h	; 6cfe  ................p ......
	defb 018h,03fh,07fh,07fh,0ffh,0ffh,08eh,004h,000h,000h,0bdh,0dbh,0ffh,0bdh,018h,000h,018h,0fch,0feh,0feh,0ffh,0ffh,071h,020h	; 6d16  .?....................q 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d2e  ........................
	defb 000h,00fh,03fh,07fh,07eh,07ch,0cch,080h,000h,0bdh,0dbh,0ffh,03ch,018h,000h,000h,000h,0f0h,0fch,0feh,0feh,07fh,027h,001h	; 6d46  ..?.~|......<.........'.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d5e  ........................
	defb 018h,03fh,07fh,07fh,0ffh,0ffh,08eh,004h,000h,000h,0bdh,0dbh,0ffh,0bdh,018h,000h,018h,0fch,0feh,0feh,0ffh,0ffh,071h,020h	; 6d76  .?....................q 
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6d8e  ........................

; ----------------------------------------------------------------------
; DATOS fantasma: Enemigo 0x06, el fantasma: 4 dibujos de 2 x 2 casillas
;   0x6da6..0x6e26  (128 bytes)
DATA_fantasma:
	defb 000h,000h,003h,007h,00fh,00fh,01bh,03fh,000h,000h,080h,0c0h,0e0h,0f0h,0b0h,0f8h	; 6da6  .......?........
	defb 03fh,07fh,09eh,06dh,05eh,0fdh,0deh,09ch,0feh,0fbh,0feh,0fch,0feh,07dh,0feh,07ch	; 6db6  ?..m^........}.|
	defb 000h,000h,003h,007h,00fh,00fh,01dh,03fh,000h,000h,080h,0c0h,0e0h,0e0h,0d0h,0f8h	; 6dc6  .......?........
	defb 03fh,06fh,036h,06fh,076h,0ebh,0e7h,0cfh,0f8h,07ch,0ech,076h,0bah,075h,0bah,01ch	; 6dd6  ?o6ov....|.v.u..
	defb 000h,000h,003h,007h,00fh,00fh,01eh,01fh,000h,000h,080h,0c0h,0e0h,0e0h,0d0h,0f0h	; 6de6  ................
	defb 00fh,037h,02eh,057h,066h,0d7h,0e6h,04fh,0f0h,078h,0bch,074h,0bah,05ch,0bah,08ch	; 6df6  .7.Wf..O.x.t.\..
	defb 000h,000h,003h,007h,00fh,00fh,01dh,01fh,000h,000h,080h,0c0h,0e0h,0e0h,0b0h,0f0h	; 6e06  ................
	defb 00fh,03fh,03dh,07bh,05fh,0bah,07fh,031h,0f8h,0f8h,0dch,0f8h,05eh,0ech,072h,09eh	; 6e16  .?={_..1....^.r.

; ----------------------------------------------------------------------
; DATOS aspa: Enemigo 0x07, el aspa: 8 dibujos de 1 x 1 casillas
;   0x6e26..0x6e66  (64 bytes)
DATA_aspa:
	defb 000h,000h,024h,018h,018h,024h,000h,000h	; 6e26  ..$..$..
	defb 000h,008h,008h,078h,01eh,010h,010h,000h	; 6e2e  ...x....
	defb 000h,010h,010h,01eh,078h,008h,008h,000h	; 6e36  ....x...
	defb 000h,000h,024h,018h,018h,024h,000h,000h	; 6e3e  ..$..$..
	defb 000h,000h,024h,018h,018h,024h,000h,000h	; 6e46  ..$..$..
	defb 000h,008h,008h,078h,01eh,010h,010h,000h	; 6e4e  ...x....
	defb 000h,010h,010h,01eh,078h,008h,008h,000h	; 6e56  ....x...
	defb 000h,000h,024h,018h,018h,024h,000h,000h	; 6e5e  ..$..$..

; ----------------------------------------------------------------------
; DATOS chispas: Enemigo 0x08, las chispas: 4 dibujos de 1 x 1 casillas
;   0x6e66..0x6e86  (32 bytes)
DATA_chispas:
	defb 002h,008h,040h,012h,087h,022h,070h,024h	; 6e66  ..@.."p$
	defb 008h,020h,084h,00eh,024h,070h,024h,011h	; 6e6e  . ..$p$.
	defb 010h,004h,04eh,0e4h,050h,004h,002h,027h	; 6e76  ..N.P..'
	defb 009h,040h,002h,088h,020h,002h,027h,072h	; 6e7e  .@.. .'r

; ----------------------------------------------------------------------
; DATOS bola: Enemigo 0x09, la bola que crece: 4 dibujos de 2 x 2 casillas
;   0x6e86..0x6f06  (128 bytes)
DATA_bola:
	defb 000h,000h,000h,000h,000h,003h,007h,007h,000h,000h,000h,000h,000h,0c0h,0e0h,0e0h	; 6e86  ................
	defb 007h,007h,003h,000h,000h,000h,000h,000h,0e0h,0e0h,0c0h,000h,000h,000h,000h,000h	; 6e96  ................
	defb 000h,000h,000h,000h,003h,007h,00fh,00fh,000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h	; 6ea6  ................
	defb 00fh,00fh,007h,003h,000h,000h,000h,000h,0f0h,0f0h,0e0h,0c0h,000h,000h,000h,000h	; 6eb6  ................
	defb 000h,000h,000h,003h,00fh,00fh,01fh,01fh,000h,000h,000h,0c0h,0f0h,0f0h,0f8h,0f8h	; 6ec6  ................
	defb 01fh,01fh,00fh,00fh,003h,000h,000h,000h,0f8h,0f8h,0f0h,0f0h,0c0h,000h,000h,000h	; 6ed6  ................
	defb 000h,003h,00fh,01fh,03fh,03fh,07fh,07fh,000h,0c0h,0f0h,0f8h,0fch,0fch,0feh,0feh	; 6ee6  ....??..........
	defb 07fh,07fh,03fh,03fh,01fh,00fh,003h,000h,0feh,0feh,0fch,0fch,0f8h,0f0h,0c0h,000h	; 6ef6  ..??............

; ----------------------------------------------------------------------
; DATOS bandera: Enemigo 0x0A, la bandera de las torres: 4 dibujos de 4 x 4
;   casillas
;   0x6f06..0x7106  (512 bytes)
DATA_bandera:
	defb 080h,08fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0c0h,0fch,0ffh,0ffh,0ffh,0e7h,0e9h,000h,000h,000h,000h,080h,0e0h,0f0h,0f8h,000h,000h,000h,000h,000h,000h,000h,000h	; 6f06  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e4h,0eah,0e4h,0e2h,0e8h,0eah,0f2h,0f2h,0feh,03fh,0cfh,0afh,0efh,02fh,08fh,09fh,000h,0c3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f26  .................?.../..........
	defb 0ffh,0ffh,0f0h,080h,080h,080h,080h,080h,0fah,0fch,03fh,003h,000h,000h,000h,000h,0bfh,07fh,0ffh,0ffh,0ffh,07fh,01fh,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6f46  ..........?.....................
	defb 080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,001h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,03ch,000h,000h,000h,000h,000h	; 6f66  ..........................<.....
	defb 080h,080h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,0c0h,0f8h,0feh,0e7h,0e9h,000h,000h,000h,000h,000h,000h,003h,0c7h,000h,000h,000h,000h,01eh,0ffh,0ffh,0ffh	; 6f86  ................................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e4h,0eah,0e4h,0e2h,0e8h,0eah,0f2h,0f2h,0ffh,037h,0c7h,0b7h,0f7h,037h,097h,0a7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 6fa6  .................7...7..........
	defb 0ffh,0ffh,0ffh,081h,080h,080h,080h,080h,0fah,0fch,0ffh,0ffh,01fh,003h,000h,000h,0afh,01fh,0ffh,0ffh,0fch,0f0h,0e0h,000h,0ffh,0ffh,0ffh,083h,000h,000h,000h,000h	; 6fc6  ................................
	defb 080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fe6  ................................
	defb 080h,080h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,0c1h,0e3h,0feh,0f8h,000h,000h,00fh,07fh,0ffh,087h,077h,0d7h,000h,000h,000h,0e0h,0f8h,0fch,0feh,0ffh	; 7006  ......................w.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e4h,0eah,0e4h,0e8h,0e2h,0eah,0f2h,0f0h,0f7h,087h,027h,0a7h,0a7h,0afh,0afh,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7026  ..................'.............
	defb 0ffh,0ffh,0ffh,087h,080h,080h,080h,080h,0feh,0ffh,0ffh,0ffh,0ffh,03eh,01ch,000h,07fh,0ffh,0ffh,0f0h,080h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,01fh,007h,003h,001h	; 7046  .............>..................
	defb 080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7066  ................................
	defb 083h,09fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,0f8h,0feh,0e7h,0e9h,0e4h,0eah,0e4h,000h,000h,000h,000h,0c0h,0f8h,03fh,0cfh,000h,000h,000h,000h,000h,000h,080h,0f0h	; 7086  ......................?.........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e2h,0e8h,0eah,0eah,0f2h,0f2h,0fah,0fch,0afh,0efh,02fh,08fh,0afh,0afh,09fh,07fh,0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 70a6  ................../.............
	defb 0ffh,0fch,0e0h,080h,080h,080h,080h,080h,0ffh,03fh,007h,001h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,007h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh	; 70c6  .........?...........?..........
	defb 080h,080h,080h,080h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,003h,001h,000h,000h,000h,000h,000h	; 70e6  ................................

; ----------------------------------------------------------------------
; DATOS cruz_azul: Enemigo 0x0B, la cruz que gira: 4 dibujos de 2 x 2 casillas
;   0x7106..0x7186  (128 bytes)
DATA_cruz_azul:
	defb 001h,003h,003h,001h,001h,001h,031h,07fh,080h,0c0h,0c0h,080h,080h,080h,08ch,0feh	; 7106  ......1.........
	defb 07fh,030h,001h,001h,001h,003h,003h,001h,0d6h,08ch,080h,080h,080h,0c0h,0c0h,080h	; 7116  .0..............
	defb 000h,001h,003h,003h,001h,001h,019h,03fh,000h,080h,0c0h,0c0h,080h,080h,098h,0fch	; 7126  .......?........
	defb 03fh,018h,001h,000h,003h,003h,001h,000h,0ach,098h,080h,080h,0c0h,0c0h,080h,000h	; 7136  ?...............
	defb 000h,000h,001h,003h,003h,001h,003h,007h,000h,000h,080h,0c0h,0c0h,080h,0c0h,0e0h	; 7146  ................
	defb 007h,002h,001h,003h,003h,001h,000h,000h,0e0h,0c0h,080h,0c0h,0c0h,080h,000h,000h	; 7156  ................
	defb 000h,000h,000h,000h,000h,001h,01bh,03fh,000h,000h,000h,000h,000h,080h,0d8h,0fch	; 7166  .......?........
	defb 03fh,01bh,001h,000h,000h,000h,000h,000h,0ach,0d8h,080h,000h,000h,000h,000h,000h	; 7176  ?...............

; ----------------------------------------------------------------------
; DATOS rueda_solida: Enemigo 0x0C, la rueda, que hace de obstaculo: 4 dibujos
;   de 2 x 2 casillas
;   0x7186..0x7206  (128 bytes)
DATA_rueda_solida:
	defb 007h,018h,035h,069h,05dh,0abh,095h,0bfh,0e0h,0b8h,014h,0bah,0beh,0bbh,091h,0fbh	; 7186  ..5i]...........
	defb 0dfh,089h,0d5h,069h,05dh,029h,01dh,007h,0fdh,0a1h,0d5h,0aeh,09eh,0ach,018h,0e0h	; 7196  ...i])..........
	defb 007h,01dh,02ah,057h,063h,0d8h,09eh,0d7h,0e0h,058h,0ach,066h,06ah,0dfh,0dbh,09dh	; 71a6  ..*Wc....X.fj...
	defb 0b9h,0dbh,0b3h,056h,066h,035h,01ah,007h,0e3h,079h,05bh,0e6h,0eah,054h,0b8h,0e0h	; 71b6  ...Vf5...y[..T..
	defb 007h,01ah,035h,06bh,04fh,0b6h,0dbh,0bdh,0e0h,0b8h,054h,0eah,0bah,0b7h,06dh,0dbh	; 71c6  ..5kO.....T...m.
	defb 0dbh,0beh,0cdh,079h,077h,02ah,01dh,007h,0bdh,0dbh,06dh,0b2h,0d6h,0ach,058h,0e0h	; 71d6  ...yw*....m...X.
	defb 007h,01dh,03ah,057h,076h,0dbh,0bbh,0d1h,0e0h,058h,0ach,0f6h,0c2h,05fh,07bh,0e5h	; 71e6  ..:Wv....X..._{.
	defb 0a7h,0deh,0bah,047h,06fh,035h,01ah,007h,09bh,0ddh,0fbh,066h,06ah,054h,0b8h,0e0h	; 71f6  ...Go5.....fjT..

; ----------------------------------------------------------------------
; DATOS aro: Enemigo 0x0D, el aro que se tumba: 4 dibujos de 2 x 2 casillas
;   0x7206..0x7286  (128 bytes)
DATA_aro:
	defb 000h,000h,003h,00ch,010h,023h,020h,040h,000h,000h,0c0h,030h,008h,084h,064h,022h	; 7206  .....# @...0..d"
	defb 040h,040h,040h,020h,020h,010h,00ch,003h,002h,002h,002h,004h,004h,008h,030h,0c0h	; 7216  @@@  .........0.
	defb 000h,000h,000h,000h,000h,000h,007h,018h,000h,000h,000h,000h,000h,000h,0e0h,018h	; 7226  ................
	defb 021h,040h,040h,040h,020h,030h,00ch,003h,0c4h,032h,012h,002h,004h,00ch,030h,0c0h	; 7236  !@@@ 0...2....0.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7246  ................
	defb 003h,01ch,020h,040h,040h,020h,01ch,003h,0c0h,038h,084h,062h,012h,004h,038h,0c0h	; 7256  .. @@ ...8.b..8.
	defb 000h,000h,000h,000h,007h,018h,021h,040h,000h,000h,000h,000h,0e0h,018h,0c4h,032h	; 7266  ......!@.......2
	defb 040h,040h,020h,030h,00ch,003h,000h,000h,012h,002h,004h,00ch,030h,0c0h,000h,000h	; 7276  @@ 0........0...

; ----------------------------------------------------------------------
; DATOS cepo: Enemigo 0x0E, el cepo: 8 dibujos de 2 x 1 casillas
;   0x7286..0x7306  (128 bytes)
DATA_cepo:
	defb 000h,000h,000h,000h,040h,044h,054h,07fh,000h,000h,000h,000h,001h,001h,095h,07fh	; 7286  ....@DT.........
	defb 008h,010h,022h,014h,00ah,004h,002h,001h,008h,004h,002h,054h,028h,010h,0a0h,040h	; 7296  .."........T(..@
	defb 001h,001h,001h,001h,001h,001h,001h,001h,0c0h,040h,040h,0c0h,040h,040h,0c0h,040h	; 72a6  .........@@.@@.@
	defb 008h,010h,022h,014h,00ah,004h,002h,001h,008h,004h,002h,054h,028h,010h,0a0h,040h	; 72b6  .."........T(..@
	defb 000h,000h,000h,000h,040h,044h,054h,07fh,000h,000h,000h,000h,001h,001h,095h,07fh	; 72c6  ....@DT.........
	defb 008h,010h,022h,014h,00ah,004h,002h,001h,008h,004h,002h,054h,028h,010h,0a0h,040h	; 72d6  .."........T(..@
	defb 001h,001h,001h,001h,001h,001h,001h,001h,0c0h,040h,040h,0c0h,040h,040h,0c0h,040h	; 72e6  .........@@.@@.@
	defb 008h,010h,022h,014h,00ah,004h,002h,001h,008h,004h,002h,054h,028h,010h,0a0h,040h	; 72f6  .."........T(..@

; ----------------------------------------------------------------------
; DATOS espina: Enemigo 0x0F, la planta de espinas: 8 dibujos de 2 x 3
;   casillas
;   0x7306..0x7486  (384 bytes)
DATA_espina:
	defb 001h,001h,02fh,001h,001h,03fh,001h,003h,080h,0fch,000h,0f0h,000h,080h,0f4h,080h	; 7306  ../..?..........
	defb 001h,00fh,001h,001h,001h,017h,001h,002h,000h,080h,06ch,080h,0c0h,080h,000h,0f8h	; 7316  ..........l.....
	defb 001h,017h,001h,001h,03fh,001h,003h,001h,000h,0c0h,000h,080h,0ech,080h,070h,080h	; 7326  ....?.........p.
	defb 002h,002h,05fh,002h,002h,07eh,003h,007h,040h,07eh,0c0h,078h,000h,0c0h,0fah,0c0h	; 7336  .._..~..@~.x....
	defb 002h,01eh,002h,002h,002h,02eh,003h,005h,080h,0c0h,036h,040h,060h,040h,000h,07ch	; 7346  ..........6@`@.|
	defb 003h,02fh,003h,003h,07fh,002h,006h,002h,000h,0e0h,080h,040h,076h,040h,038h,040h	; 7356  ./.........@v@8@
	defb 004h,004h,0beh,004h,004h,0fch,006h,00fh,020h,03fh,060h,03ch,000h,020h,07dh,0e0h	; 7366  ........ ?`<. }.
	defb 006h,03ch,004h,004h,004h,05ch,004h,008h,000h,020h,01bh,020h,030h,020h,000h,03eh	; 7376  .<...\... . 0 .>
	defb 004h,05eh,007h,006h,0fch,004h,00ch,004h,000h,070h,0c0h,060h,03bh,020h,01ch,020h	; 7386  .^.......p.`; . 
	defb 002h,002h,05fh,002h,002h,07eh,003h,007h,040h,07eh,0c0h,078h,000h,0c0h,0fah,0c0h	; 7396  .._..~..@~.x....
	defb 002h,01eh,002h,002h,002h,02eh,003h,005h,080h,0c0h,036h,040h,060h,040h,000h,07ch	; 73a6  ..........6@`@.|
	defb 003h,02fh,003h,003h,07fh,002h,006h,002h,000h,0e0h,080h,040h,076h,040h,038h,040h	; 73b6  ./.........@v@8@
	defb 003h,007h,005h,007h,001h,003h,000h,001h,080h,002h,003h,001h,001h,02fh,001h,001h	; 73c6  ............./..
	defb 03fh,001h,003h,080h,0fch,000h,0f0h,000h,080h,0f4h,080h,001h,00fh,001h,001h,001h	; 73d6  ?...............
	defb 017h,001h,002h,000h,080h,06ch,080h,0c0h,080h,000h,0f8h,001h,017h,001h,001h,03fh	; 73e6  .....l.........?
	defb 002h,002h,05fh,002h,002h,07eh,003h,007h,040h,07eh,0c0h,078h,000h,0c0h,0fah,0c0h	; 73f6  .._..~..@~.x....
	defb 002h,01eh,002h,002h,002h,02eh,003h,005h,080h,0c0h,036h,040h,060h,040h,000h,07ch	; 7406  ..........6@`@.|
	defb 003h,02fh,003h,003h,07fh,002h,006h,002h,000h,0e0h,080h,040h,076h,040h,038h,040h	; 7416  ./.........@v@8@
	defb 004h,004h,0beh,004h,004h,0fch,006h,00fh,020h,03fh,060h,03ch,000h,020h,07dh,0e0h	; 7426  ........ ?`<. }.
	defb 006h,03ch,004h,004h,004h,05ch,004h,008h,000h,020h,01bh,020h,030h,020h,000h,03eh	; 7436  .<...\... . 0 .>
	defb 004h,05eh,007h,006h,0fch,004h,00ch,004h,000h,070h,0c0h,060h,03bh,020h,01ch,020h	; 7446  .^.......p.`; . 
	defb 002h,002h,05fh,002h,002h,07eh,003h,007h,040h,07eh,0c0h,078h,000h,0c0h,0fah,0c0h	; 7456  .._..~..@~.x....
	defb 002h,01eh,002h,002h,002h,02eh,003h,005h,080h,0c0h,036h,040h,060h,040h,000h,07ch	; 7466  ..........6@`@.|
	defb 003h,02fh,003h,003h,07fh,002h,006h,002h,000h,0e0h,080h,040h,076h,040h,038h,040h	; 7476  ./.........@v@8@

; ----------------------------------------------------------------------
; DATOS culebra: Enemigo 0x10, la culebra: 8 dibujos de 3 x 2 casillas
;   0x7486..0x7606  (384 bytes)
DATA_culebra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,008h,016h,03eh,030h	; 7486  ......................>0
	defb 001h,003h,003h,086h,04ch,04ch,078h,030h,0e0h,0e0h,030h,030h,018h,01dh,00fh,007h,030h,070h,060h,060h,0c0h,0c0h,080h,000h	; 749e  ....LLx0..00....0p``....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,000h,000h,000h,000h,010h,02ch,07ch,060h	; 74b6  .....................,|`
	defb 001h,003h,003h,013h,023h,027h,03eh,01ch,0e0h,0e0h,030h,030h,018h,01ch,00fh,003h,060h,060h,060h,060h,060h,0e0h,0c0h,080h	; 74ce  ....#'>...00....`````...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,000h,000h,000h,000h,010h,02ch,07ch,060h	; 74e6  ...............0.....,|`
	defb 000h,000h,000h,008h,004h,004h,007h,003h,078h,07ch,0ech,0c6h,0c6h,0c3h,083h,001h,060h,060h,060h,060h,0e0h,0c0h,0c0h,080h	; 74fe  ........x|......````....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,000h,000h,000h,000h,040h,0b0h,0f0h,0c0h	; 7516  ...............0....@...
	defb 000h,000h,000h,002h,004h,004h,007h,003h,078h,07ch,0ech,0c6h,0c6h,0c3h,083h,000h,060h,070h,030h,038h,01ch,01ch,0f8h,0f0h	; 752e  ........x|......`p08....
	defb 000h,000h,000h,000h,002h,00dh,00fh,003h,000h,000h,000h,000h,000h,000h,000h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; 7546  ........................
	defb 006h,00eh,00ch,01ch,038h,038h,01fh,00fh,01eh,03eh,037h,063h,063h,0c3h,0c1h,000h,000h,000h,000h,040h,020h,020h,0e0h,0c0h	; 755e  ....88...>7cc......@  ..
	defb 000h,000h,000h,000h,008h,034h,03eh,006h,000h,000h,000h,000h,000h,000h,000h,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; 7576  .....4>.................
	defb 006h,006h,006h,006h,007h,003h,003h,001h,01eh,03eh,037h,063h,063h,0c3h,0c1h,080h,000h,000h,000h,010h,020h,020h,0e0h,0c0h	; 758e  .........>7cc.......  ..
	defb 000h,000h,000h,000h,008h,034h,03eh,006h,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h	; 75a6  .....4>.................
	defb 006h,006h,006h,006h,006h,007h,003h,001h,007h,007h,00ch,00ch,018h,038h,0f0h,0c0h,080h,0c0h,0c0h,0c8h,0c4h,0e4h,07ch,038h	; 75be  .............8........|8
	defb 000h,000h,000h,000h,010h,068h,07ch,00ch,000h,000h,000h,000h,000h,000h,000h,003h,000h,000h,000h,000h,000h,000h,000h,000h	; 75d6  .....h|.................
	defb 00ch,00eh,006h,006h,003h,003h,001h,000h,007h,007h,00ch,00ch,018h,0b8h,0f0h,0e0h,080h,0c0h,0c0h,061h,032h,032h,01eh,00ch	; 75ee  ...................a22..

; ----------------------------------------------------------------------
; DATOS timon: Enemigo 0x11, el timon que gira: 4 dibujos de 3 x 2 casillas
;   0x7606..0x76c6  (192 bytes)
DATA_timon:
	defb 000h,004h,002h,001h,001h,041h,0e2h,0ffh,010h,010h,038h,0c7h,083h,045h,028h,0ffh,000h,040h,080h,000h,000h,004h,08eh,0feh	; 7606  .....A....8..E(..@......
	defb 0e2h,041h,001h,001h,002h,004h,000h,000h,028h,045h,083h,0c7h,038h,010h,010h,000h,08eh,004h,000h,000h,080h,040h,000h,000h	; 761e  .A......(E..8........@..
	defb 000h,000h,000h,000h,000h,008h,01ch,01fh,010h,054h,028h,044h,044h,0c6h,0aah,0ffh,000h,000h,000h,000h,000h,020h,070h,0f0h	; 7636  .........T(DD........ p.
	defb 01ch,008h,000h,000h,000h,000h,000h,000h,0a2h,08eh,044h,044h,038h,054h,010h,000h,070h,020h,000h,000h,000h,000h,000h,000h	; 764e  ..........DD8T..p ......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,038h,010h,010h,054h,038h,038h,000h,000h,000h,000h,000h,000h,000h,000h	; 7666  ..........8..T88........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,038h,054h,010h,010h,010h,038h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 767e  ........8T...8..........
	defb 000h,000h,000h,000h,000h,008h,01ch,01fh,010h,054h,028h,044h,044h,0c6h,0aah,0ffh,000h,000h,000h,000h,000h,020h,070h,0f0h	; 7696  .........T(DD........ p.
	defb 01ch,008h,000h,000h,000h,000h,000h,000h,0a2h,08eh,044h,044h,038h,054h,010h,000h,070h,020h,000h,000h,000h,000h,000h,000h	; 76ae  ..........DD8T..p ......

; ----------------------------------------------------------------------
; DATOS rollo: Enemigo 0x12, el rollo que gira: 4 dibujos de 2 x 2 casillas
;   0x76c6..0x7746  (128 bytes)
DATA_rollo:
	defb 040h,0e0h,0ffh,0d0h,0e0h,0dch,0f0h,0e0h,002h,007h,007h,01eh,007h,006h,007h,007h	; 76c6  @...............
	defb 0e0h,0f8h,0c0h,0e0h,0deh,0e0h,0b8h,040h,007h,006h,03fh,006h,007h,07eh,005h,002h	; 76d6  .......@..?..~..
	defb 008h,01ch,01fh,014h,01ch,017h,01ch,01ch,010h,038h,0d8h,0b0h,038h,0b0h,038h,038h	; 76e6  .........8..8.88
	defb 01ch,01ch,01ch,018h,017h,018h,01eh,008h,038h,030h,038h,030h,0f8h,0f0h,028h,010h	; 76f6  ........8080..(.
	defb 002h,007h,01fh,001h,00fh,007h,007h,003h,040h,0e0h,0e0h,0c0h,0e0h,060h,0f0h,080h	; 7706  ........@....`..
	defb 007h,007h,00fh,003h,006h,01fh,007h,002h,0e0h,0c0h,0e0h,0e0h,0f8h,080h,0e0h,040h	; 7716  ...............@
	defb 008h,01ch,01fh,014h,01ch,017h,01ch,01ch,010h,038h,0d8h,0b0h,038h,0b0h,038h,038h	; 7726  .........8..8.88
	defb 01ch,01ch,01ch,018h,017h,018h,01eh,008h,038h,030h,038h,030h,0f8h,0f0h,028h,010h	; 7736  ........8080..(.

; ----------------------------------------------------------------------
; DATOS erizo: Enemigo 0x13, el erizo, que hace de obstaculo: 8 dibujos de 2 x
;   2 casillas
;   0x7746..0x7846  (256 bytes)
DATA_erizo:
	defb 000h,000h,000h,000h,00ah,027h,01dh,032h,000h,000h,000h,000h,000h,0c0h,070h,058h	; 7746  .....'.2......pX
	defb 06bh,024h,056h,076h,04bh,029h,01fh,000h,0bch,0e4h,066h,0feh,0fch,0f8h,0f0h,000h	; 7756  k$VvK)....f.....
	defb 000h,000h,000h,007h,00dh,035h,02eh,072h,000h,000h,000h,0c0h,0b0h,058h,07ch,0e4h	; 7766  .....5.r.....X|.
	defb 026h,01ah,037h,00ah,007h,000h,000h,000h,0e6h,0feh,0fch,0f8h,0e0h,000h,000h,000h	; 7776  &.7.............
	defb 000h,003h,01ch,01bh,022h,03dh,025h,038h,000h,0c0h,0b0h,058h,03ch,064h,066h,0feh	; 7786  ...."=%8...X<df.
	defb 01ah,00ah,007h,000h,000h,000h,000h,000h,0fch,0f8h,0e0h,000h,000h,000h,000h,000h	; 7796  ................
	defb 000h,000h,000h,007h,00dh,035h,02eh,072h,000h,000h,000h,0c0h,0b0h,058h,07ch,0e4h	; 77a6  .....5.r.....X|.
	defb 026h,01ah,037h,00ah,007h,000h,000h,000h,0e6h,0feh,0fch,0f8h,0e0h,000h,000h,000h	; 77b6  &.7.............
	defb 000h,000h,000h,000h,000h,003h,00eh,01ah,000h,000h,000h,000h,050h,0e4h,0b8h,04ch	; 77c6  ............P..L
	defb 03dh,027h,066h,07fh,03fh,01fh,00fh,000h,0d6h,024h,06ah,06eh,0d2h,094h,0f8h,000h	; 77d6  ='f.?....$jn....
	defb 000h,000h,000h,003h,00dh,01ah,03eh,027h,000h,000h,000h,0e0h,0b0h,0ach,074h,04eh	; 77e6  ......>'......tN
	defb 067h,07fh,03fh,01fh,007h,000h,000h,000h,064h,058h,0ech,050h,0e0h,000h,000h,000h	; 77f6  g.?.....dX.P....
	defb 000h,003h,00dh,01ah,03ch,026h,066h,07fh,000h,0c0h,038h,0d8h,044h,0bch,0a4h,01ch	; 7806  ....<&f...8.D...
	defb 03fh,01fh,007h,000h,000h,000h,000h,000h,058h,050h,0e0h,000h,000h,000h,000h,000h	; 7816  ?.......XP......
	defb 000h,000h,000h,003h,00dh,01ah,03eh,027h,000h,000h,000h,0e0h,0b0h,0ach,074h,04eh	; 7826  ......>'......tN
	defb 067h,07fh,03fh,01fh,007h,000h,000h,000h,064h,058h,0ech,050h,0e0h,000h,000h,000h	; 7836  g.?.....dX.P....

; ----------------------------------------------------------------------
; DATOS seta: Enemigo 0x14, la seta que salta: 8 dibujos de 2 x 2 casillas
;   0x7846..0x7946  (256 bytes)
DATA_seta:
	defb 000h,000h,000h,000h,00eh,035h,06bh,07fh,000h,000h,000h,000h,0e0h,078h,0cch,094h	; 7846  .....5k......x..
	defb 07fh,00eh,031h,040h,038h,007h,01fh,019h,0cch,000h,0f8h,000h,000h,080h,0c0h,080h	; 7856  ..1@8...........
	defb 000h,000h,00ah,035h,06bh,057h,07fh,00eh,000h,000h,0e0h,078h,0cch,094h,0cch,000h	; 7866  ...5kW.....x....
	defb 005h,018h,020h,010h,008h,007h,01fh,019h,0f8h,000h,000h,000h,000h,080h,0c0h,080h	; 7876  .. .............
	defb 00ah,037h,06dh,057h,07fh,00eh,005h,008h,0e0h,078h,0cch,094h,0cch,000h,0f8h,000h	; 7886  .7mW.....x......
	defb 008h,008h,008h,008h,004h,007h,01fh,019h,000h,000h,000h,000h,000h,080h,0c0h,080h	; 7896  ................
	defb 000h,000h,00ah,035h,06bh,057h,07fh,00eh,000h,020h,0e0h,078h,0cch,094h,0cch,000h	; 78a6  ...5kW... .x....
	defb 005h,018h,020h,010h,008h,007h,01fh,019h,0f8h,000h,000h,000h,000h,080h,0c0h,080h	; 78b6  .. .............
	defb 000h,000h,007h,01eh,033h,029h,033h,000h,000h,000h,050h,0ach,0d6h,0eah,0feh,070h	; 78c6  ....3)3...P....p
	defb 01fh,000h,000h,000h,000h,001h,003h,001h,0a0h,018h,004h,008h,010h,0e0h,0f8h,098h	; 78d6  ................
	defb 007h,01eh,033h,029h,033h,000h,01fh,000h,050h,0ech,0b6h,0eah,0feh,070h,0a0h,010h	; 78e6  ..3)3...P....p..
	defb 000h,000h,000h,000h,000h,001h,003h,001h,010h,010h,010h,010h,020h,0e0h,0f8h,098h	; 78f6  ............ ...
	defb 000h,000h,007h,01eh,033h,029h,033h,000h,000h,000h,050h,0ach,0d6h,0eah,0feh,070h	; 7906  ....3)3...P....p
	defb 01fh,000h,000h,000h,000h,001h,003h,001h,0a0h,018h,004h,008h,010h,0e0h,0f8h,098h	; 7916  ................
	defb 000h,000h,000h,000h,007h,01eh,033h,029h,000h,000h,000h,000h,070h,0ach,0d6h,0feh	; 7926  ......3)....p...
	defb 033h,000h,01fh,000h,000h,001h,003h,001h,0feh,070h,08ch,002h,01ch,0e0h,0f8h,098h	; 7936  3........p......

; ----------------------------------------------------------------------
; DATOS brote: Enemigo 0x15, el brote verde: 8 dibujos de 2 x 2 casillas
;   0x7946..0x7a46  (256 bytes)
DATA_brote:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,030h,000h,000h	; 7946  ............00..
	defb 003h,003h,003h,000h,003h,007h,00fh,00fh,000h,000h,000h,000h,000h,0c0h,0e0h,0c0h	; 7956  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,030h,000h,000h	; 7966  ............00..
	defb 003h,001h,000h,000h,033h,07ch,03eh,01eh,000h,080h,0c0h,000h,000h,0e0h,0f0h,0e0h	; 7976  ....3|>.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,030h,000h,000h	; 7986  ............00..
	defb 001h,001h,001h,000h,001h,007h,00fh,00fh,080h,080h,080h,000h,080h,0e0h,0f0h,0e0h	; 7996  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,030h,030h,000h,000h	; 79a6  ............00..
	defb 001h,003h,006h,000h,019h,01eh,01dh,00dh,080h,000h,000h,010h,078h,0f8h,0f0h,0c0h	; 79b6  ............x...
	defb 000h,000h,000h,000h,00ch,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79c6  ................
	defb 001h,001h,001h,000h,001h,00fh,01fh,00fh,080h,080h,080h,000h,080h,0e0h,0f0h,0f0h	; 79d6  ................
	defb 000h,000h,000h,000h,00ch,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 79e6  ................
	defb 001h,003h,006h,001h,00ah,01eh,01dh,004h,080h,000h,000h,000h,0b0h,0f8h,0f0h,0c0h	; 79f6  ................
	defb 000h,000h,000h,000h,00ch,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a06  ................
	defb 001h,001h,001h,000h,001h,00fh,01fh,00fh,080h,080h,080h,000h,080h,0e0h,0e0h,0e0h	; 7a16  ................
	defb 000h,000h,000h,000h,00ch,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7a26  ................
	defb 001h,000h,000h,000h,019h,01eh,00fh,007h,080h,0c0h,060h,000h,080h,050h,0b8h,070h	; 7a36  ..........`..P.p

; ----------------------------------------------------------------------
; DATOS cabezon: Enemigo 0x16, el cabezon rojo: 8 dibujos de 2 x 2 casillas
;   0x7a46..0x7b46  (256 bytes)
DATA_cabezon:
	defb 000h,000h,002h,009h,027h,09fh,05fh,07fh,000h,000h,000h,000h,0e0h,0f8h,0cch,094h	; 7a46  ....'._.........
	defb 07fh,0ffh,03fh,01fh,003h,007h,00fh,00fh,0cch,0f8h,080h,0c0h,000h,060h,0f0h,0f0h	; 7a56  ..?..........`..
	defb 000h,002h,009h,023h,097h,07fh,07fh,0ffh,000h,000h,000h,0e0h,0f8h,0cch,094h,0cch	; 7a66  ...#............
	defb 0ffh,07fh,01fh,003h,003h,007h,00fh,00fh,0f8h,080h,0c0h,000h,000h,060h,0f0h,0f0h	; 7a76  .............`..
	defb 002h,009h,027h,09fh,05fh,03fh,0ffh,0ffh,000h,000h,0e0h,0f8h,0cch,094h,0cch,0f8h	; 7a86  ..'._?..........
	defb 07fh,01fh,003h,003h,007h,00fh,00fh,000h,080h,0c0h,000h,000h,060h,0f0h,0f0h,000h	; 7a96  ............`...
	defb 000h,002h,009h,027h,09fh,07fh,07fh,0ffh,000h,000h,000h,0e0h,0f8h,0cch,094h,0cch	; 7aa6  ...'............
	defb 0ffh,07fh,01fh,003h,003h,007h,00fh,00fh,0f8h,080h,0c0h,000h,000h,060h,0f0h,0f0h	; 7ab6  .............`..
	defb 000h,000h,000h,007h,01fh,033h,029h,033h,000h,040h,090h,0e4h,0f9h,0feh,0feh,0ffh	; 7ac6  .....3)3.@......
	defb 01fh,001h,003h,000h,000h,006h,00fh,00fh,0ffh,0feh,0f8h,0c0h,0c0h,0e0h,0f0h,0f0h	; 7ad6  ................
	defb 000h,000h,007h,01fh,033h,029h,033h,01fh,040h,090h,0e4h,0f9h,0fah,0fch,0ffh,0ffh	; 7ae6  ....3)3.@.......
	defb 001h,003h,000h,000h,006h,00fh,00fh,000h,0feh,0f8h,0c0h,0c0h,0e0h,0f0h,0f0h,000h	; 7af6  ................
	defb 000h,000h,000h,007h,01fh,033h,029h,033h,000h,040h,090h,0c4h,0e9h,0feh,0feh,0ffh	; 7b06  .....3)3.@......
	defb 01fh,001h,003h,000h,000h,006h,00fh,00fh,0ffh,0feh,0f8h,0c0h,0c0h,0e0h,0f0h,0f0h	; 7b16  ................
	defb 000h,000h,000h,000h,007h,01fh,033h,029h,000h,000h,040h,090h,0e4h,0f9h,0fah,0feh	; 7b26  ......3)..@.....
	defb 033h,01fh,001h,003h,000h,006h,00fh,00fh,0feh,0ffh,0fch,0f8h,0c0h,0e0h,0f0h,0f0h	; 7b36  3...............

; ----------------------------------------------------------------------
; DATOS caja: Enemigo 0x17, la caja que cambia: 4 dibujos de 2 x 2 casillas
;   0x7b46..0x7bc6  (128 bytes)
DATA_caja:
	defb 000h,07ah,0ffh,0ffh,000h,07ah,07ah,07ah,000h,07ah,07ah,0ffh,0ffh,000h,07ah,07ah	; 7b46  .z...zzz.zz...zz
	defb 07ah,07ah,07ah,07ah,0ffh,0ffh,000h,000h,07ah,07ah,07ah,0ffh,0ffh,000h,07ah,000h	; 7b56  zzzz....zzz...z.
	defb 000h,07ah,07ah,07ah,0ffh,0ffh,000h,07ah,000h,07ah,07ah,07ah,07ah,0ffh,0ffh,000h	; 7b66  .zzz...z.zzzz...
	defb 07ah,07ah,0ffh,0ffh,000h,07ah,07ah,000h,07ah,0ffh,0ffh,000h,07ah,07ah,07ah,000h	; 7b76  zz...zz.z...zzz.
	defb 000h,07ah,07ah,07ah,07ah,07ah,0ffh,0ffh,000h,07ah,07ah,07ah,07ah,0ffh,0ffh,000h	; 7b86  .zzzzz...zzzz...
	defb 0ffh,0ffh,000h,07ah,07ah,07ah,07ah,000h,07ah,0ffh,0ffh,000h,07ah,07ah,07ah,000h	; 7b96  ...zzzz.z...zzz.
	defb 000h,07ah,07ah,07ah,0ffh,0ffh,000h,07ah,000h,07ah,07ah,0ffh,0ffh,000h,07ah,07ah	; 7ba6  .zzz...z.zz...zz
	defb 07ah,07ah,0ffh,0ffh,000h,07ah,07ah,000h,07ah,07ah,07ah,0ffh,0ffh,000h,07ah,000h	; 7bb6  zz...zz.zzz...z.

; ----------------------------------------------------------------------
; DATOS relleno_7BC6: Relleno hasta donde llega la copia (0x3BD0 bytes)
;   0x7bc6..0x7bd0  (10 bytes)
DATA_relleno_7BC6:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7bc6  ..........

; ----------------------------------------------------------------------
; DATOS relleno_7BD0: Los 39 bytes del fichero que ya no se copian: esta
;   direccion es solo la que les tocaria
;   0x7bd0..0x7bf7  (39 bytes)
DATA_relleno_7BD0:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7bd0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 7be0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 7bf0
