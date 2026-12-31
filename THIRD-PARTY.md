# Third-party components

Everything oh-my-deck ships that somebody else wrote, and on what terms. This
file travels inside the application, at
`/app/share/licenses/oh-my-deck/THIRD-PARTY.md`.

## Qt 6 — LGPL-3.0-or-later

Not shipped. It comes from the `org.kde.Platform` Flatpak runtime and is
**linked dynamically**, which is the whole basis of LGPL compliance here: the
runtime can be replaced with a different Qt build without touching this
application.

The build refuses to configure if `Qt6::Core` resolves to a static library, and
refuses if any GPLv3 Qt module (Qt Charts, Qt Virtual Keyboard, Qt Data
Visualization) is linked — linking one would relicense this entire application.

- Licence text: [LGPL-3.0.txt](LGPL-3.0.txt), which incorporates
  [GPL-3.0.txt](GPL-3.0.txt) by reference.
- Source: <https://download.qt.io/official_releases/qt/> — the runtime's exact
  version is reported by `flatpak info org.kde.Platform//6.11`.
- The runtime's own sources: `flatpak install org.kde.Sdk//6.11` and see
  `/usr/src` inside it.

## SDL 2.32.8 — zlib

**Shipped**, as `libSDL2-2.0.so.0` beside the binary. Built from unmodified
upstream sources by `scripts/_deck-sdl.sh` with `SDL_HIDAPI_JOYSTICK=ON`,
because the runtime's own SDL2 has HIDAPI compiled out and cannot take the
Steam Deck controller out of its firmware's lizard mode — with the runtime's
build, the shoulder buttons do nothing at all.

- Licence text: [SDL2-zlib.txt](SDL2-zlib.txt)
- Source: <https://github.com/libsdl-org/SDL/releases/tag/release-2.32.8>

## Oxanium — SIL Open Font License 1.1

**Shipped**, compiled into the binary. Five weights, instanced from the
canonical variable font. No Reserved Font Name.

- Licence text: [Oxanium-OFL-1.1.txt](Oxanium-OFL-1.1.txt)
- Source: <https://github.com/google/fonts/tree/main/ofl/oxanium>

## Martian Mono — SIL Open Font License 1.1

**Shipped**, compiled into the binary. Two weights, instanced at `wdth=100`.
No Reserved Font Name.

- Licence text: [MartianMono-OFL-1.1.txt](MartianMono-OFL-1.1.txt)
- Source: <https://github.com/google/fonts/tree/main/ofl/martianmono>

## The themes' fonts — SIL Open Font License 1.1

**Shipped**, compiled into the binary. Each one's licence text travels beside
this file, under `fonts/`.

| font | theme | changed? | source |
|---|---|---|---|
| Mochiy Pop One | Shiba | cut to Latin | <https://github.com/fontdasu/Mochiypop> |
| M PLUS Rounded 1c | Shiba | cut to Latin | <https://github.com/google/fonts/tree/main/ofl/mplusrounded1c> |
| Antonio | Overdrive | one weight, cut to Latin | <https://github.com/googlefonts/antonioFont> |
| Chakra Petch | Overdrive | no | <https://github.com/m4rc1e/Chakra-Petch> |
| Share Tech Mono | Overdrive, Raid | no | <https://github.com/google/fonts/tree/main/ofl/sharetechmono> |
| Alegreya Sans | Bestiary, Regent, Bounty, Last Call | no | <https://github.com/huertatipografica/Alegreya-Sans> |
| Gravitas One | Regent | no | <https://github.com/google/fonts/tree/main/ofl/gravitasone> |
| Caveat Brush, Spectral | Last Call | no | <https://github.com/google/fonts/tree/main/ofl> |
| Abril Fatface, Rye | Bounty | no | <https://github.com/google/fonts/tree/main/ofl> |
| Metamorphous | Bestiary | no | <https://github.com/google/fonts/tree/main/ofl/metamorphous> |
| Noto Sans Runic | Bestiary | no | <https://github.com/notofonts/runic> |
| Oswald, Jost, Vollkorn | Quarantine | one weight each, cut to Latin | <https://github.com/google/fonts/tree/main/ofl> |
| Barlow Condensed, Kaushan Script | Heatwave | no | <https://github.com/google/fonts/tree/main/ofl> |
| Big Shoulders Display | Heatwave | one weight, cut to Latin | <https://github.com/google/fonts/tree/main/ofl/bigshouldersdisplay> |
| Jersey 15 | Overworld | no | <https://github.com/google/fonts/tree/main/ofl/jersey15> |
| Marcellus | Three Lanes | no | <https://github.com/google/fonts/tree/main/ofl/marcellus> |
| Mulish | Three Lanes | one weight, cut to Latin | <https://github.com/google/fonts/tree/main/ofl/mulish> |
| Lilita One, Anton | Storm | no | <https://github.com/google/fonts/tree/main/ofl> |
| Barlow Condensed Slant | Storm | Barlow Condensed ExtraBold Italic, cut to Latin and renamed | <https://github.com/google/fonts/tree/main/ofl/barlowcondensed> |
| Archivo | Matchday | two weights, cut to Latin | <https://github.com/google/fonts/tree/main/ofl/archivo> |
| Saira Extra Condensed | Matchday | no | <https://github.com/google/fonts/tree/main/ofl/sairaextracondensed> |
| Kanit | Festival | no | <https://github.com/google/fonts/tree/main/ofl/kanit> |
| Saira Condensed | Raid, Penance | no | <https://github.com/google/fonts/tree/main/ofl/sairacondensed> |

Fonts with a Reserved Font Name (Saira, Share, Marcellus, Metamorphous, Abril
Fatface, Rye, Lilita One, Kaushan Script) are
shipped exactly as published, because a changed one may not keep its name.

## Pictures — public domain

| picture | used in | source |
|---|---|---|
| "Helen of Troy", Frederick Sandys (1829-1904) | Regent | <https://commons.wikimedia.org/wiki/File:Helen_of_Troy_-_Anthony_Frederick_Augustus_Sandys.jpg> |
| "Self-Portrait with Hat and Coat", Lovis Corinth (1858-1925) | Last Call | <https://commons.wikimedia.org/wiki/File:Corint,_Lovis_-_Self-Portrait_with_Hat_and_Coat_-_Cleveland_Museum_of_Art.jpg> |
| "Self-Portrait", Lovis Corinth, 1920 | Last Call | <https://commons.wikimedia.org/wiki/File:Lovis_Corinth_Selbstportr%C3%A4t_1920.jpg> |
| "Self-Portrait at the Walchensee", Lovis Corinth, 1922 | Last Call | <https://commons.wikimedia.org/wiki/File:Lovis_Corinth_-_Selbstportr%C3%A4t_am_Walchensee_(1922).jpg> |
| "Self-Portrait with Straw Hat", Lovis Corinth | Last Call | <https://commons.wikimedia.org/wiki/File:Lovis_Corinth_Selbstbildnis_mit_dem_Strohhut.jpg> |
| "Walchensee Panorama", Lovis Corinth, 1924 | Last Call | <https://commons.wikimedia.org/wiki/File:Lovis_Corinth_Walchensee-Panorama,_Blick_von_der_Kanzel_1924.jpg> |
| "Self-Portrait in the Clinic", Edvard Munch (1863-1944) | Last Call | <https://commons.wikimedia.org/wiki/File:Edvard_Munch,_Selvportrett_fra_klinikken.JPG> |

The first two cut out and recoloured by `scripts/gen-old-master-art.py`, the others
cropped and recoloured by `scripts/gen-last-call-art.py`.

## Names and logos of the stores

The names and logos of Steam, Epic Games, EA and Ubisoft, and the KDE logo, belong
to their owners. They are shown to say which store a game or launcher belongs to.
oh-my-deck is not affiliated with any of them. After version 0.9.1 the large pictures behind the
launchers are our own (`scripts/gen-launcher-art.py`), and so are the games on the public page's
pictures: they are invented (`scripts/gen-page-games.py`).

## Sound effects

**Shipped**, compiled into the binary: eleven WAVs under `assets/sounds/`. Their
licence was checked and cleared for distribution by the maintainer (2026-12-24).
