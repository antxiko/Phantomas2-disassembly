#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Phantomas 2'
EDITOR = 'Dinamic'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/Phantomas2-disassembly'
SHA1 = 'c83a5e0a101d1494854e083dc4a1346447021edb'
TAM = 44845
CODIGO = 7997
DATOS = 36848
RUTINAS = 405
INSTRUCCIONES = 4016
COMENTARIOS = 2004


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Phantomas 2</em> es un juego de Dinamic de 1987 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Phantomas 2</em> is a 1987 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Phantomas 2 - desensamblado comentado',
        'claim': 'Un castillo de 95 pantallas, seis ventanas por abrir y Dr&aacute;cula en lo m&aacute;s alto. Aqu&iacute; '
                 'est&aacute;n el mapa, cada pantalla, los 24 enemigos y la partida entera. Y sus secretos: <b>tres teclas que '
                 'abren un elector de pantalla</b>, una cruz que <b>se hereda de la partida anterior</b> y una melod&iacute;a '
                 'que no suena nunca.',
        'ficha': ['Dinamic - <b>(c) 1987</b>',
                  'por <b>Emilio Salgueiro</b>',
                  'en ingl&eacute;s, <b>Vampire</b>',
                  'cinta de <b>45.536 bytes</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>c83a5e0a...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y las partidas est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Phantomas 2 - commented disassembly',
        'claim': 'A castle of 95 screens, six windows to open and Dracula at the very top. Here are the map, every screen, the '
                 '24 enemies and the whole game. And its secrets: <b>three keys that open a screen selector</b>, a cross that is '
                 '<b>inherited from the previous game</b> and a tune that never plays.',
        'ficha': ['Dinamic - <b>(c) 1987</b>',
                  'by <b>Emilio Salgueiro</b>',
                  'in English, <b>Vampire</b>',
                  '<b>45,536-byte</b> tape',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>c83a5e0a...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the games are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the controls, the keys, the windows, the motorbike and the fight',
   'los mandos, las llaves, las ventanas, la moto y el combate'),
  ('THE-CASTLE.html',
   'EL-CASTILLO.html',
   'The castle',
   'El castillo',
   'the map, the way and the 95 screens',
   'el mapa, el camino y las 95 pantallas'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'the 24 kinds, and the traps',
   'las 24 clases, y las trampas'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'Phantomas, the objects and the lifts',
   'Phantomas, los objetos y los ascensores'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'seventeen effects and no music, in MP3',
   'diecisiete efectos y ninguna m&uacute;sica, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and the English Vampire',
   'todo lo que escribe, traducido, y el Vampire ingl&eacute;s')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the cheat with H, E and D, the inherited cross and the rays that burn twice as far',
   'el truco de H, E y D, la cruz heredada y los rayos que queman el doble')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the tape, the loop, the memory and the traces of the Spectrum',
   'la cinta, el bucle, la memoria y los restos del Spectrum')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
