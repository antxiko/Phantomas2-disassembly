# Phantomas 2 - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Phantomas 2** (Dinamic, 1987) for the MSX, a tape with a BASIC loader, a loading screen, the 95 screens and the game.

- **100 %** of the binary explained: 7,997 bytes of code and 36,848 of named data; not one byte unassigned.
- **49.9 %** of the instructions commented, 405 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The map, the 95 screens and the way to the coffin: [THE CASTLE](docs/THE-CASTLE.md).
- The cheat to go to any screen and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/Phantomas2-disassembly/>
(in Spanish: <https://antxiko.github.io/Phantomas2-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `phantomas2.tsx` (sha1 `c83a5e0a...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
