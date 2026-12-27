# LMB Phone Ghosting Fix — DLSS Ray Reconstruction Preset F

[Download v0.1.0](https://github.com/Hamletrs/LMB-Phone-Ghosting-Fix/releases/tag/v0.1.0) · Windows x64 · Larp More Better 0.9.1

Experimental fix for ghosting when scrolling phone chats. The DLL requests Ray Reconstruction preset F for the entire game using two process-local environment variables. Lighting and reflections may change. One test with Lucia’s chat showed less ghosting. The log confirmed E to F at the same resolution. Performance impact is unverified.

## Phone chat scrolling / Desplazamiento del chat

| Before / Antes · RR E | After / Después · RR F |
| --- | --- |
| [![Overlapping text while scrolling](docs/before.png)](docs/before.png) | [![Clearer text while scrolling](docs/after.png)](docs/after.png) |

The text leaves fewer trails in the second capture. Frame Generation is also active at 3× in that shot. These screenshots illustrate the visual change.

En la segunda captura se ven menos estelas al desplazar los mensajes. También está activa la generación de fotogramas 3×. Las imágenes ilustran el cambio visual.

## Installation

1. Close the game, extract the ZIP and run Instalar.cmd. Enter the absolute LMB folder path without quotes. The installer checks the runtime and DLL hashes.
2. Enable native mods and DLSS Ray Reconstruction. Play, then run Verificar.cmd with the same path. Look for “Mod loaded” and preset F (6) in the latest session.
3. To revert, close the game and run Desactivar.cmd with the same path. To uninstall, also remove mods/LMBPhoneRR.dll.

**LMB launcher / Lanzador de LMB**

![LMBPhoneRR.dll enabled in the Mods tab / LMBPhoneRR.dll activada en la pestaña Mods](docs/launcher.png)

## Español

El mod solicita el perfil F de Ray Reconstruction para todo el juego. En una prueba redujo las estelas al desplazar el chat de Lucía. Puede cambiar la iluminación y los reflejos. El impacto en FPS sigue sin determinarse.

1. Cierra el juego, extrae el ZIP y ejecuta Instalar.cmd. Introduce la ruta completa de LMB sin comillas.
2. Activa los mods nativos y DLSS Ray Reconstruction. Después de jugar, ejecuta Verificar.cmd con la misma ruta. Busca “Mod loaded” y el perfil F (6).
3. Para desactivarlo, cierra el juego y ejecuta Desactivar.cmd con la misma ruta. Para desinstalarlo, elimina también mods/LMBPhoneRR.dll.

## Source

Run src/Build.cmd with Visual Studio 2022 Build Tools to build and test. For custom builds, copy both files from mods manually. The installer checks the release build.

Independent project by Hamletrs. Thanks to the [LMB contributors](https://github.com/larp-more-better/larp-more-better). GPL-3.0-or-later.
