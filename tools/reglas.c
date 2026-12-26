/* Las reglas de Phantomas 2, transcritas del listado: una vuelta del bucle de 0x9C15 (enemigos, lo que cae, dardos, ascensores, rayos,
   fuegos, cerrojos, objetos y Phantomas), sin pintar nada. Sirven para buscar el camino (tools/camino.py) y se comparan vuelta a vuelta
   con el juego de verdad en tests/test_juego.py. Junto a cada trozo, la direccion de la rutina que copia. */
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32;
#define EXP __declspec(dllexport)
#define N 95
#define MAXS 184
enum { VUELTA, FIN, COMBATE, COLGADO, LLENO };

static u8 M[65536];                                   /* la RAM con la cinta cargada (tools/formatos.py) */
static u16 dir_sala[N]; static u8 largo[N]; static short cual[16][16];
typedef struct { u8 d[N][MAXS]; int usos; } Mundo;    /* las listas de cada pantalla, que el juego cambia sobre la marcha */
typedef struct { u8 x, y, vel, cuadro; } Mov;
typedef struct { u8 x, y, est; } Dardo;
typedef struct {
    u8 sala, px, py, mira, salto, baja, pasos, total, fuerza, vidas, bandera, ex, ey, ventanas, cruz, martillo, estaca, rueda;
    u8 bols[3], gastado;                              /* gastado: puntos de fuerza perdidos en la ultima vuelta */
    u8 choque[128];                                   /* 0x7E00, un bit por casilla */
    u8 d[MAXS];                                       /* la lista de la pantalla */
    Mov en[8], as[6]; Dardo da[8];
    u16 lis[10];                                      /* donde empieza cada lista: enemigos, caen, dardos, ascensores, rayos, fuegos, cerrojos, objetos */
    int mundo;
} S;

static void pon(S *s, int c, int v) { c &= 0x3FF; if (v) s->choque[c >> 3] |= 1 << (c & 7); else s->choque[c >> 3] &= ~(1 << (c & 7)); }
static int casilla(int d, int e) { return ((0xB0 - d) & 0xF8) * 4 + ((e & 255) >> 1); }                     /* 0x9466 */
static int ocup(S *s, int c) { return c < 0x300 ? s->choque[c >> 3] >> (c & 7) & 1 : 0; }
static void apunta(S *s, int d, int e, int w, int h, int at) {                                               /* 0x9440 */
    int c = casilla(d, e), i, j, v = !(at & 0x40);
    for (j = 0; j < h; j++) for (i = 0; i < w; i++) pon(s, c + j * 32 + i, v);
}
static void dib(S *s, u16 p, int d, int e, int at) { apunta(s, d, e, M[p], M[p + 1], at); }
static u16 W(int a) { return M[a] | M[a + 1] << 8; }

static int toca(S *s, u8 l, u8 h, u8 e, u8 d) {                                                              /* 0xA4D4 */
    u8 a = s->px + 3, c; if (a < l) return 0; c = s->px; a = e * 2; a += l; if (a < c) return 0;
    a = s->py - 15; if (a >= h) return 0; c = a + 14; a = h - d * 8; return a < c;
}
static int dolor(S *s) {                                                                                     /* 0xA500 */
    int x = M[dir_sala[s->sala]], y = M[dir_sala[s->sala] + 1];
    if (x < 2 && y == 9) return 1;
    s->gastado++;
    if (--s->fuerza & 0x80) { if (--s->vidas & 0x80) return 1; s->fuerza = 0x58; }
    return 0;
}
static int pared(S *s, int lado) {                                                                           /* 0x9E08 */
    int c; for (c = 0; c < 20; c += 5) if (ocup(s, casilla((u8)(s->py - c), (u8)(s->px + (lado ? 255 : 4))))) return 1; return 0;
}
static int libre_v(S *s, int arriba) {                                                                       /* 0x9E3B */
    int c = casilla((u8)(s->py + (arriba ? 4 : 0xF0)), s->px); return !(ocup(s, c) || ocup(s, c + 1) || ((s->px & 1) && ocup(s, c + 2)));
}

static int gasta(S *s, u8 clase) { int i; for (i = 0; i < 3; i++) if (s->bols[i] == clase) { s->bols[i] = 0; return 1; } return 0; }

/* ------------------------------------------------------------------ entrar: 0x9316 y 0x9BBF */
static void entra(S *s, Mundo *w) {
    u8 *d; int i, k, n, p, a; static const u8 tam[] = {8, 7, 4, 6, 5, 5};
    memcpy(s->d, w->d[s->sala], MAXS); d = s->d; memset(s->choque, 0, 128);
    p = 3; n = d[p++];
    for (i = 0; i < n; i++, p += 6) {                                                                        /* 0x9387 */
        u8 e = d[p], h = d[p + 1]; int g = d[p + 2], suma = 0, cu = 0, v;
        for (k = 0; k <= g; k++) suma += M[0x94F5 + k];
        for (v = 0; v < d[p + 4]; v++) {
            if (++cu > M[0x94F5 + g + 1]) cu = 1;
            a = W(0x94A3 + 2 * (suma + cu - 1)); dib(s, a, h, e, d[p + 5]);
            if (d[p + 3] == 0) e += 2 * M[a]; else if (d[p + 3] == 1) h -= 8 * M[a + 1];
            else { e += d[p + 3] == 2 ? -2 : 2; h += 8 * M[a + 1]; }
        }
    }
    n = d[p++]; for (i = 0; i < n; i++, p += 4) dib(s, W(0x8A02 + 2 * d[p + 2]), d[p + 1], d[p], d[p + 3]);  /* 0x941C */
    for (i = 0; i < 6; i++) { s->lis[i] = p; p += 1 + d[p] * tam[i]; }
    s->lis[6] = p; p += d[p] ? 4 + 4 * d[p] : 1; s->lis[7] = p;
    s->ex = s->px; s->ey = s->py;                                                                            /* 0x9BBF */
    p = s->lis[6]; if (d[p]) { apunta(s, d[p + 3], d[p + 2], M[0xB77C], M[0xB77D], 7);
        for (i = 0; i < d[p]; i++) { u8 *q = d + p + 4 + 4 * i; dib(s, W(0x8D83 + 2 * ((q[3] + 1) * 2 + q[0])), q[2], q[1], 0x46); } }
    if (d[0] == 12 && d[1] == 10 && s->rueda) {        /* 0x8DAA, al entrar: la moto, dando por hecho que la marca llega arriba */
        s->rueda = 0; gasta(s, 0x14); s->fuerza = 0x58; s->px = s->ex = 0x36; s->py = s->ey = 0x50; }
    p = s->lis[7]; for (i = 0; i < d[p]; i++) { u8 *q = d + p + 1 + 6 * i;                                    /* 0x9076 */
        if (q[4]) dib(s, W(0x8A94 + q[2]), q[1], q[0], q[5]);
        else for (k = 0; k < 7; k++) if (M[0x908F + k] == q[3]) { u8 *m = M + 0x90BF + 4 * k; int x, y; for (y = 0; y < m[3]; y++) for (x = 0; x < m[2]; x++) pon(s, (m[1] + y) * 32 + m[0] + x, 0); } }
    p = s->lis[4]; for (i = 0; i < d[p]; i++) { u8 *q = d + p + 1 + 5 * i;                                    /* 0xA399 */
        int pinta = 1; if (!q[1]) { q[1] = 0x50; pinta = 0; } else if (q[1] < 0x20) q[1]--; else pinta = 0;
        if (pinta) { if (q[0]) { u8 y = q[3]; do { dib(s, 0xCC32, y, q[2], 0x47); y -= 8; } while (y != q[4]); } else { u8 x = q[2]; do { dib(s, 0xB95A, q[3], x, 0x47); x += 2; } while (x != q[4]); } } }
    p = s->lis[5]; for (i = 0; i < d[p]; i++) { u8 *q = d + p + 1 + 5 * i;                                    /* 0xA455 */
        if (!q[0]) q[0] = 0x50; else if (q[0] < 0x30) { q[0]--; apunta(s, q[4], q[3], 1 + q[1], 1 + q[1], 0x42); } }
    /* 0x9A13: los sprites */
    p = s->lis[0]; for (i = 0; i < d[p]; i++) { u8 *q = d + p + 1 + 8 * i; s->en[i].x = q[3]; s->en[i].y = q[4]; s->en[i].vel = q[1]; s->en[i].cuadro = 0; }
    p = s->lis[2]; for (i = 0; i < d[p]; i++) { u8 *q = d + p + 1 + 4 * i; s->da[i].x = q[1]; s->da[i].y = q[2]; s->da[i].est = 0; }
    p = s->lis[3]; for (i = 0; i < d[p]; i++) { u8 *q = d + p + 1 + 6 * i; s->as[i].x = q[2]; s->as[i].y = q[3]; s->as[i].vel = q[0] ? q[1] * 2 : q[1]; }
    p = s->lis[1]; for (i = 0; i < d[p]; i++) { u8 *q = d + p + 1 + 7 * i; dib(s, W(0x8AC8 + q[3]), q[2], q[1], q[6]); }
}

/* cambia de pantalla: 0x9D53 */
static int nuevo_mundo(S *s, int dx, int dy);
static int sale(S *s, int dx, int dy, int px, int py) {
    int p = s->lis[3], i, x = M[dir_sala[s->sala]] + dx, y = M[dir_sala[s->sala] + 1] + dy;
    s->px = px; s->py = py;
    for (i = 0; i < s->d[p]; i++) { u8 *q = s->d + p + 1 + 6 * i; q[1] = q[0] & 1 ? (u8)((int8_t)s->as[i].vel >> 1) : s->as[i].vel; q[2] = s->as[i].x; }
    if (x < 0 || y < 0 || x > 15 || y > 15 || cual[y][x] < 0) return COLGADO;
    return nuevo_mundo(s, x, y);
}

/* una vuelta. teclas: los bits de 0x859B (1 arriba, 2 abajo, 4 izquierda, 8 derecha) */
static int vuelta(S *s, int teclas) {
    u8 *d = s->d, *q; int i, k, p, r;
    s->gastado = 0;
    p = s->lis[0]; for (i = 0; i < d[p]; i++) {                                                              /* 0x9F46 */
        q = d + p + 1 + 8 * i; Mov *e = &s->en[i]; int forma = M[0x8ADC + 4 * q[0] + 2], mueve = 1;
        if (forma == 6) { if (s->bandera == 2) s->bandera = 0; else { s->bandera++; mueve = 0; } }
        if (mueve) {
            int solido = q[0] == 0x13 || q[0] == 0x0C; u8 a;
            if (solido) apunta(s, e->y, e->x, 2, 2, 0x40);
            a = (q[2] ? e->y : e->x) + e->vel;
            { u8 hi = q[2] ? q[5] : q[6], lo = q[2] ? q[6] : q[5]; if (a >= hi || a < lo) e->vel = -e->vel; else if (q[2]) e->y = a; else e->x = a; }
            if (solido) apunta(s, e->y, e->x, 2, 2, 0);
        }
        if (toca(s, e->x, e->y, M[0x9F7A + 2 * forma], M[0x9F7B + 2 * forma]) && dolor(s)) return FIN;
    }
    p = s->lis[1]; for (i = 0; i < d[p]; i++) {                                                              /* 0xA150 */
        q = d + p + 1 + 7 * i; int a = W(0x8AC8 + q[3]);
        if (q[0] == 0) { if ((u8)(s->px + 4) >= q[1] && (u8)(s->px - 1) < (u8)(M[a] * 2 + q[1])) q[0] = 1; }
        else if (q[0] == 1) {
            dib(s, a, q[2], q[1], q[6] | 0x40); q[2] -= 4; if (q[2] == q[5]) q[0] = 2; dib(s, a, q[2], q[1], q[6]);
            if (toca(s, q[1], q[2], M[a], M[a + 1])) { s->gastado += 100; if (--s->vidas & 0x80) return FIN; s->px = s->ex; s->py = s->ey; s->salto = 0; }
        }
    }
    p = s->lis[2]; for (i = 0; i < d[p]; i++) {                                                              /* 0xA067 */
        q = d + p + 1 + 4 * i; Dardo *t = &s->da[i]; int cae = q[0] == 1; u8 a;
        if (t->est == 3) {
            a = (cae ? t->y : t->x) + (cae ? 0xF8 : q[0] == 0 ? 2 : 0xFE);
            if (a == q[3]) { if (cae) t->y = q[2]; else t->x = q[1]; t->est = 0; t->y = 0xE8; } else if (cae) t->y = a; else t->x = a;
        } else {
            a = cae ? (u8)(s->px + 3) - t->x : q[2] - (u8)(s->py - 15);
            if (cae ? ((u8)(s->px + 3) >= t->x && a < 5) : (q[2] >= (u8)(s->py - 15) && a < 16)) { t->y = q[2]; t->est = 3; }
        }
        if (toca(s, t->x, t->y, cae ? 1 : 2, cae ? 2 : 1) && dolor(s)) return FIN;
    }
    p = s->lis[3]; for (i = 0; i < d[p]; i++) {                                                              /* 0xA220 */
        q = d + p + 1 + 6 * i; Mov *e = &s->as[i]; u8 a;
        apunta(s, e->y, e->x, 2, 2, 0x46);
        k = s->py == (u8)(e->y + 16) && (u8)(s->px + 3) >= e->x && s->px < (u8)(e->x + 4);
        if (q[0]) {
            if (k) { int sube = 0; if (e->vel == 4) { if (libre_v(s, 1)) sube = 1; else e->vel = 0xFC; }
                     if (sube || libre_v(s, 0)) s->py += e->vel; }
            e->y += e->vel; a = e->y;
        } else {
            if (k && !pared(s, (e->vel & 2) >> 1)) {
                if (e->vel == 1) { if (s->px == 0) return sale(s, -1, 0, 0x3C, s->py); } else if (s->px == 0x3C) return sale(s, 1, 0, 0, s->py);
                s->px += e->vel; }
            e->x += e->vel; a = e->x;
        }
        if (a == q[4] || a == q[5]) e->vel = -e->vel;
        apunta(s, e->y, e->x, 2, 2, 6);
    }
    p = s->lis[4]; for (i = 0; i < d[p]; i++) {                                                              /* 0xA330 */
        q = d + p + 1 + 5 * i; int pinta = 0;
        if (q[1] == 0x20) { q[1]--; pinta = 1; } else if (!q[1]) { q[1] = 0x50; pinta = 1; }
        else if (q[1]-- < 0x20) { if (toca(s, q[2], q[3], q[0] ? 1 : (u8)(q[4] - q[2]), q[0] ? (u8)(q[3] - q[4]) >> 3 : 1) && dolor(s)) return FIN; }
        if (pinta) { if (q[0]) { u8 y = q[3]; do { dib(s, 0xCC32, y, q[2], 0x47); y -= 8; } while (y != q[4]); } else { u8 x = q[2]; do { dib(s, 0xB95A, q[3], x, 0x47); x += 2; } while (x != q[4]); } }
    }
    p = s->lis[5]; for (i = 0; i < d[p]; i++) {                                                              /* 0xA40A */
        q = d + p + 1 + 5 * i; int t = 1 + q[1];
        if (q[0] == 0x30) { q[0]--; apunta(s, q[4], q[3], t, t, 0x42); } else if (!q[0]) { q[0] = 0x50; apunta(s, q[4], q[3], t, t, 0x42); }
        else if (q[0]-- < 0x30) { q[2] = (q[2] - 1) & 3; apunta(s, q[4], q[3], t, t, 0x42); if (toca(s, q[3], q[4], t, t) && dolor(s)) return FIN; }
    }
    p = s->lis[6]; if (d[p] && d[p + 1]) for (i = 0; i < d[p]; i++) {                                         /* 0x8C5B */
        q = d + p + 4 + 4 * i; if (q[0] != 1) continue; int a = W(0x8D83 + 2 * ((q[3] + 1) * 2 + 1)); dib(s, a, q[2], q[1], 0x40);
        if (toca(s, q[1], q[2], M[a], M[a + 1])) { q[0] = 0; if (!--d[p + 1]) { s->ventanas++; apunta(s, d[p + 3], d[p + 2], M[0xB77C], M[0xB77D], 7); } }
    }
    p = s->lis[7]; for (i = 0; i < d[p]; i++) {                                                              /* 0x8DE0 */
        q = d + p + 1 + 6 * i; if (q[4] != 1) continue; int a = W(0x8A94 + q[2]);
        q[5] = (q[5] + 1) & 0x47; dib(s, a, q[1], q[0], q[5]);
        if (!toca(s, q[0], q[1], M[a], M[a + 1])) continue;
        switch (q[3]) {
        case 0: if (s->vidas == 9) break; r = s->fuerza + 0x50; if (r >= 0x58) { r -= 0x58; s->vidas++; } s->fuerza = r; q[4] = 0; break;
        case 0x0E: s->gastado++; if (--s->fuerza & 0x80) { s->fuerza = 0x58; if (--s->vidas & 0x80) return FIN; } break;
        case 0x0B: if (s->cruz + s->martillo + s->estaca + s->ventanas == 9) return COMBATE; break;
        case 5: case 6: case 7: case 8: case 0x0A: case 0x10: case 0x12: {
            for (k = 0; M[0x908F + k] != q[3]; k++); { static const u8 llave[] = {1, 2, 3, 4, 9, 0x0F, 0x11}; if (gasta(s, llave[k])) {
                u8 *m = M + 0x90BF + 4 * k; int x, y; for (y = 0; y < m[3]; y++) for (x = 0; x < m[2]; x++) pon(s, (m[1] + y) * 32 + m[0] + x, 0); q[4] = 0; } } break; }
        default: for (k = 0; k < 3; k++) if (!s->bols[k]) { s->bols[k] = q[3]; q[4] = 0; break; }
            if (!q[4]) { if (q[3] == 0x14) s->rueda = 1; if (q[3] == 0x13) s->cruz = 1; if (q[3] == 0x0C) s->martillo = 1; if (q[3] == 0x0D) s->estaca = 1; } }
    }
    if (s->salto) {                                                                                          /* 0x9E6E */
        if (s->mira) { if (!s->px) return sale(s, -1, 0, 0x3C, s->py); } else if (s->px == 0x3C) return sale(s, 1, 0, 0, s->py);
        k = libre_v(s, !s->baja); if (!pared(s, s->mira) && !(teclas & (s->mira ? 8 : 4))) s->px += s->mira ? 255 : 1;
        if (k) {
            if (s->py == 0xB0) { int x = M[dir_sala[s->sala]], y = M[dir_sala[s->sala] + 1]; if (M[0x8B54 + ((y - 1) * 16 & 255) + x] != 0x5C) return sale(s, 0, -1, s->px, 0x44); }
            else if (s->py == 0x40) return sale(s, 0, 1, s->px, 0xAC);
            else s->py += s->baja ? 0xFC : 4;
        } else if (s->baja) { s->salto = 0; return VUELTA; }
        if (--s->pasos) return VUELTA; s->pasos = s->total; s->baja ^= 1; if (!s->baja) s->salto = 0; return VUELTA;
    }
    if (libre_v(s, 0)) { if (s->py == 0x40) return sale(s, 0, 1, s->px, 0xAC); s->py -= 4; return VUELTA; }     /* 0x9C3A */
    k = teclas & 8 ? 0 : teclas & 4 ? 1 : -1;                                                                /* 0x9C89 */
    if (k >= 0) s->mira = k;
    if (teclas & 3) { s->salto = 1; s->baja = 0; s->pasos = s->total = teclas & 2 ? 5 : 10; return VUELTA; }
    if (k < 0) return VUELTA;
    if (s->px == (k ? 0 : 0x3C)) return k ? sale(s, -1, 0, 0x3C, s->py) : sale(s, 1, 0, 0, s->py);
    if (!pared(s, k)) s->px += k ? 255 : 1;
    return VUELTA;
}

/* ------------------------------------------------------------------ la busqueda: por coste (vueltas y fuerza perdida) */
static S *es; static int *padre, *sig; static u8 *acc; static u32 *hash_; static int nes, tope;
static Mundo *mu; static int nmu, topemu; static int cubo[1 << 16]; static u32 *tabla;
#define TAB (1 << 23)
EXP int detalle = 0;
static int cerr(int c) { return (c >= 5 && c <= 8) || c == 10 || c == 16 || c == 18; }
static u8 *veces; EXP int maximo = 24;                  /* estados distintos solo por los ascensores: cuantos se siguen de cada sitio */
static u32 clave(const S *s, int asc) {
    u32 h = 2166136261u; int i, p = s->lis[7];
#define H(v) (h = (h ^ (u32)(v)) * 16777619u)
    H(s->sala); H(s->px); H(s->py); H(s->mira); H(s->salto); if (s->salto) { H(s->baja); H(s->pasos); H(s->total); }
    if (asc) for (i = 0; i < s->d[s->lis[3]]; i++) { H(s->as[i].x); H(s->as[i].y); H(s->as[i].vel); }
    for (i = 0; i < s->d[s->lis[1]]; i++) { H(s->d[s->lis[1] + 1 + 7 * i]); H(s->d[s->lis[1] + 3 + 7 * i]); }
    for (i = 0; i < s->d[p]; i++) if (detalle || cerr(s->d[p + 4 + 6 * i])) H(s->d[p + 5 + 6 * i]);         /* sin detalle, solo las cerraduras */
    if (detalle) { if (s->d[s->lis[6]]) for (i = 0; i < s->d[s->lis[6]]; i++) H(s->d[s->lis[6] + 4 + 4 * i]);
        H(s->ventanas); }
    { u32 q = 0; for (i = 0; i < 3; i++) q += s->bols[i] ? 1u << s->bols[i] : 0; H(q); H(q >> 16); }
    h ^= h >> 15; h *= 0x85EBCA6B; h ^= h >> 13; return h ? h : 1;
}
static int nuevo_mundo(S *s, int x, int y) {
    if (nmu >= topemu) return LLENO;
    mu[nmu] = mu[s->mundo]; memcpy(mu[nmu].d[s->sala], s->d, MAXS); s->mundo = nmu++; s->sala = cual[y][x]; entra(s, &mu[s->mundo]); return VUELTA;
}
EXP void prepara(const u8 *mem, int max_estados, int max_mundos) {
    int i, a = 0x4000; memcpy(M, mem, 65536); memset(cual, 255, sizeof cual);
    for (i = 0; i < N; i++) { dir_sala[i] = a; largo[i] = M[a + 2]; cual[M[a + 1]][M[a]] = i; a += M[a + 2]; }
    free(es); free(padre); free(sig); free(acc); free(mu); free(tabla); free(veces); veces = malloc(TAB);
    tope = max_estados; topemu = max_mundos; es = malloc(sizeof(S) * (size_t)tope); padre = malloc(4 * tope); sig = malloc(4 * tope); acc = malloc(tope);
    mu = malloc(sizeof(Mundo) * (size_t)topemu); tabla = malloc(4 * TAB);
}
EXP int tamano(void) { return sizeof(S); }
EXP int tamano_mundo(void) { return sizeof(Mundo); }
/* partida nueva: 0x9224 */
EXP void nueva(S *s, Mundo *w) {
    int i, j; for (i = 0; i < N; i++) memcpy(w->d[i], M + dir_sala[i], MAXS);
    memset(s, 0, sizeof *s); s->sala = cual[8][0]; s->px = 4; s->py = 0x58; s->fuerza = 0x58;
    for (i = 0; i < N; i++) { S t = *s; u8 *d = w->d[i]; int p; t.sala = i; entra(&t, w); p = t.lis[1];
        for (j = 0; j < d[p]; j++) { d[p + 1 + 7 * j] = 0; d[p + 3 + 7 * j] = d[p + 5 + 7 * j]; }
        p = t.lis[6]; if (d[p]) { d[p + 1] = d[p]; for (j = 0; j < d[p]; j++) d[p + 4 + 4 * j] = 1; }
        p = t.lis[7]; for (j = 0; j < d[p]; j++) d[p + 5 + 6 * j] = 1; }
    entra(s, w);
}
EXP int paso(S *s, Mundo *w, int teclas) {              /* una vuelta suelta; el mundo de quien llama se pone al dia */
    int r; nmu = 1; mu[0] = *w; s->mundo = 0; r = vuelta(s, teclas); *w = mu[s->mundo]; s->mundo = 0; return r;
}
EXP int sala_de(int x, int y) { return cual[y][x]; }
EXP int casilla_ocupada(S *s, int c) { return ocup(s, c); }
/* meta: 0 llegar a la pantalla a; 1 que falte el objeto b de la pantalla a; 2 abrir la ventana de la pantalla a; 3 combate; 4 moto;
   6 estar de pie en la pantalla a a la altura b o mas; 7 pasarse del borde derecho (X > 0x3C) y 8 salir a una pantalla que no existe, en la pantalla a o en cualquiera (-1); 5 visitar todo lo que se pueda (llena vistas[95] con el coste) */
EXP int busca(S *ini, Mundo *w, int meta, int a, int b, int peso, u8 *camino, int max_camino, int *vistas, int solo) {
    static const u8 ACC[] = {8, 4, 0, 9, 5, 10, 6, 1, 2}; int c, i, k, coste = 0, vivos;
    nes = 0; nmu = 1; mu[0] = *w; memset(tabla, 0, 4 * TAB); memset(veces, 0, TAB); for (i = 0; i < 1 << 16; i++) cubo[i] = -1; if (vistas) for (i = 0; i < N; i++) vistas[i] = -1;
    es[0] = *ini; es[0].mundo = 0; padre[0] = -1; acc[0] = 0; sig[0] = -1; cubo[0] = 0; nes = 1; vivos = 1;
    for (coste = 0; vivos && coste < 1 << 24; coste++) while ((c = cubo[coste & 0xFFFF]) >= 0) {
        cubo[coste & 0xFFFF] = sig[c]; vivos--;
        { u32 h = clave(&es[c], 1), j = h & (TAB - 1); int ya = 0; while (tabla[j]) { if (tabla[j] == h) { ya = 1; break; } j = (j + 1) & (TAB - 1); } if (ya) continue; tabla[j] = h;
          if (es[c].d[es[c].lis[3]]) { h = clave(&es[c], 0) & (TAB - 1); if (veces[h] >= maximo) continue; veces[h]++; } }
        if (vistas && vistas[es[c].sala] < 0) vistas[es[c].sala] = coste;
        for (k = 0; k < 9; k++) {
            S t = es[c]; int r, n, hecho = 0;
            if (t.salto ? (k != 0 && k != 1) : 0) continue;
            r = vuelta(&t, ACC[k]);
            if (r == FIN || r == LLENO || t.gastado >= 100 || (r == COLGADO && (meta != 8 || (a >= 0 && t.sala != a)))) continue;
            if (solo && t.sala != ini->sala && !(meta == 0 && t.sala == a)) continue;
            if (r == VUELTA) { if (meta == 7) hecho = (a < 0 || t.sala == a) && t.px > 0x3C; else if (meta == 6) hecho = t.sala == a && !t.salto && t.py >= b && !libre_v(&t, 0); else if (meta == 4) hecho = es[c].rueda && !t.rueda; else if (meta == 0) hecho = t.sala == a; else if (meta == 1) hecho = t.sala == a && !t.d[t.lis[7] + 5 + 6 * b]; else if (meta == 2) hecho = t.sala == a && !t.d[t.lis[6] + 1]; }
            else if (r == COLGADO) hecho = 1; else if (r == COMBATE) { if (meta == 3) hecho = 1; else continue; }
            if (nes >= tope) return -2;
            n = nes++; es[n] = t; padre[n] = c; acc[n] = ACC[k];
            if (hecho) { int l = 0, q; for (q = n; padre[q] >= 0; q = padre[q]) l++; if (l > max_camino) return -3; i = l; for (q = n; padre[q] >= 0; q = padre[q]) camino[--i] = acc[q]; return l; }
            i = (coste + 1 + peso * t.gastado) & 0xFFFF; sig[n] = cubo[i]; cubo[i] = n; vivos++;
        }
    }
    return -1;
}
EXP int usados(void) { return nes; }
EXP void reparto(int *o) { int i; for (i = 0; i < N; i++) o[i] = 0; for (i = 0; i < nes; i++) o[es[i].sala]++; }
