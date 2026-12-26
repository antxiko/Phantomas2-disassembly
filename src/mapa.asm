; ==========================================================================
; PHANTOMAS 2 - MSX - el que copia los datos (principio del fichero mapa)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08598


; ======================================================================
; CODIGO 0x8598..0x85ea  (82 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; EL FICHERO "mapa". Tambien entra aqui por el BLOAD ,R: busca en que ranura esta la RAM, copia a 0x4000 las pantallas y los sprites
; que trae detras (listado "datos"), y vuelve al BASIC. El juego vuelve a poner esa RAM con lo que deja apuntado en 0xFD9C.
; ----------------------------------------------------------------------
arranque_mapa:
	call ranura_de_la_ram		;8598   ; la ranura de la RAM de la pagina 2, donde corre esto
	ld (0fd9ch),a		;859b   ; la guarda para el fichero "juego" (0x867E)
	ld hl,04000h		;859e   ; la pagina 1
	call 00024h		;85a1   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: RAM donde estaba el BASIC
	call copia_datos		;85a4   ; copia
	ld a,(0fd9dh)		;85a7   ; el registro de ranuras de antes
	call 0013bh		;85aa   ; BIOS WSLREG - Writes value to the primary slot register | WSLREG: lo repone
	ld a,(0fd9bh)		;85ad   ; y la ranura secundaria
	ld (0ffffh),a		;85b0   ; en su registro
	ret			;85b3

; ----------------------------------------------------------------------
; A = la ranura de la pagina 2, con la forma que pide ENASLT.
; ----------------------------------------------------------------------
ranura_de_la_ram:
	call 00138h		;85b4   ; BIOS RSLREG - Reads the primary slot register | RSLREG
	ld (0fd9dh),a		;85b7   ; lo guarda para reponerlo
	srl a		;85ba   ; los bits 4 y 5: la pagina 2
	srl a		;85bc
	srl a		;85be
	srl a		;85c0
	and 003h		;85c2
	ld c,a			;85c4
	ld b,000h		;85c5
	ld hl,0fcc1h		;85c7   ; EXPTBL: con el bit 7 si esa ranura esta ampliada
	add hl,bc			;85ca
	or (hl)			;85cb
	ret p			;85cc   ; no lo esta: ya vale
	ld c,a			;85cd
	inc hl			;85ce   ; SLTTBL: cuatro bytes mas alla
	inc hl			;85cf
	inc hl			;85d0
	inc hl			;85d1
	ld a,(hl)			;85d2
	ld (0fd9bh),a		;85d3   ; la guarda para reponerla
	srl a		;85d6   ; los bits 4 y 5, a los bits 2 y 3
	srl a		;85d8
	and 00ch		;85da
	or c			;85dc
	ret			;85dd

; ----------------------------------------------------------------------
; Copia los datos a 0x4000.
; ----------------------------------------------------------------------
copia_datos:
	ld hl,085fch		;85de
	ld de,04000h		;85e1
	ld bc,03bd0h		;85e4   ; 0x3BD0 bytes: hasta 0x7BCF
	ldir		;85e7
	ret			;85e9

; ----------------------------------------------------------------------
; DATOS relleno_85EA: Relleno hasta los datos
;   0x85ea..0x85fc  (18 bytes)
DATA_relleno_85EA:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 85ea  ................
	defb 0ffh,000h	; 85fa
