# The sound

The game **has no music**. The MP3s come from running it and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| | |
|---|---|
| Starting | <audio controls src="audio/empezar.mp3"></audio> |
| Walking | <audio controls src="audio/andar.mp3"></audio> |
| Long jump (0x9ED5) | <audio controls src="audio/salto_largo.mp3"></audio> |
| Short jump | <audio controls src="audio/salto_corto.mp3"></audio> |
| Taking or using an object | <audio controls src="audio/objeto.mp3"></audio> |
| A bolt | <audio controls src="audio/cerrojo.mp3"></audio> |
| A window | <audio controls src="audio/ventana.mp3"></audio> |
| A wall opening | <audio controls src="audio/muro.mp3"></audio> |
| A dart | <audio controls src="audio/dardo.mp3"></audio> |
| A ray | <audio controls src="audio/rayo.mp3"></audio> |
| What falls from the ceiling | <audio controls src="audio/lo_que_cae.mp3"></audio> |
| Losing strength (0xAA1D) | <audio controls src="audio/pierde_fuerza.mp3"></audio> |
| Losing a life (0xA544) | <audio controls src="audio/pierde_una_vida.mp3"></audio> |
| The motorbike | <audio controls src="audio/moto.mp3"></audio> |
| Phantomas's ray, in the fight | <audio controls src="audio/rayo_del_combate.mp3"></audio> |
| Hitting the count (0xA64B) | <audio controls src="audio/toca_al_conde.mp3"></audio> |
| The ending (0xA986) | <audio controls src="audio/final.mp3"></audio> |

The first eleven are ordinary effects (0xABA8). The last six are made by knocks, turning the sound on and off by hand, as was done with the Spectrum's speaker.

The tape also holds [a tune that never plays](SECRETS-AND-BUGS.html).
