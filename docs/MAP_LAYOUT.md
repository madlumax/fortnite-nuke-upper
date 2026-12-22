# Map-Layout: Nuke „Upper“ (obere Ebene)

Inspiriert vom klassischen CS-Layout **Nuke**, Fokus auf die **obere Ebene** (A-Site-Bereich).
Alle Callouts orientieren sich an den offiziellen CS2-Namen.

## Legende

```
[T] = Attack-Spawn      [CT] = Defense-Spawn
[WR] = Waffen-Rack      [S] = Site (Bombe/Zone)
```

## Grundriss (oben = Upper Level)

```
                        ┌────────────────────────────────────────────┐
                        │                  ROOF /                    │
                        │   ┌────────┐   ┌──────────────────────┐    │
                        │   │ HEAVEN │   │      RAFTERS         │    │
                        │   │ (Ladder)│  │  (Balkon über A)     │    │
                        │   └───┬────┘   └──────────┬───────────┘    │
                        │       │                   │                │
   ┌─────────┐   ┌──────┴───────┴───┐   ┌───────────┴────┐   ┌──────┴─────┐
   │  TOWER  │   │    A SITE [S]    │   │    SILO        │   │  CATWALK   │
   │ (T-Spawn│   │  ┌────────────┐  │   │  (großer      │   │  ( connects │
   │  Area)  │   │  │   HUT      │  │   │   Zylinder)   │   │   Heaven ↔  │
   │  [T]    │   │  │ (Tetris-   │  │   │   begehbar    │   │   A-Site)   │
   │         │   │  │  Boxen)    │  │   │   rundherum)  │   │              │
   │         │   │  └────────────┘  │   │                │   │              │
   └────┬────┘   └───────┬──────────┘   └───────┬────────┘   └──────┬──────┘
        │                │                      │                   │
   ┌────┴────────────────┴──────────────────────┴───────────────────┴─────┐
   │                        OUTSIDE (Hof)                                 │
   │   [WR]                                                          [WR] │
   │        Garage ←──────────→ SILO-Eingang ←──────────→ RAMPE (↓ B)     │
   └───────────────────────────────────────────────────────────────────────┘
              │                                    │
         LOBBY ← SQUEAKY ←────────────────    MINI (↓ Verbindung)
              │
         ┌────┴────┐
         │ CT-Start│  (hinten, via Garage / Vents zurück ins Upper)
         │  [CT]   │
         └─────────┘
```

## Zonen & Callouts (Upper)

| Zone | Bedeutung im Original | Umsetzung in UEFN |
|---|---|---|
| **T Start** | Spawn der Angreifer | Spawn Pad (Team „Attack“) + Waffen-Rack |
| **Outside** | Offener Hof vor A | Großer Außenbereich, Container als Deckung |
| **Silo** | Großer Zylinder in der Mitte | Zylinder-Prop/Asset, begehbar drumherum (Catwalk-Ring) |
| **Lobby** | Innenraum mit Squeaky-Tür | Kleiner Innenraum mit Tür |
| **Squeaky** | Laute Tür zu A-Site | Enger Durchgang + Tür-Device (Geräusch = Gameplay!) |
| **Hut** | Kleine Hütte auf A-Site | Box-Konstruktion („Tetris“-Boxen) als Deckung |
| **A Site [S]** | Haupt-Bombsite oben | Zone mit Boden-Markierung, Deckung: Hut, Boxen |
| **Heaven** | Erhöhte Plattform über A | Plattform + Leiter/Treppe, sniper-lastig |
| **Hell** | Unterhalb von Heaven | Offener Bereich unter Heaven (optional: Vents) |
| **Rafters** | Balkone über A-Site | Catwalks/Balken entlang der Rückwand |
| **Catwalk** | Verbindung Heaven ↔ A-Site | Laufsteg über die Karte |
| **Garage** | Warehouse bei CT | Gebäude mit Rolltor-Optik |
| **Ramp** | Rampe nach unten (↓ B) | Rampe in den unteren Level (optional, für Zweitebung) |
| **Mini** | Verbindung Outside ↔ A | Enger Durchgang |
| **CT Start** | Spawn der Verteidiger | Spawn Pad (Team „Defense“) + Waffen-Rack |

## Device-Platzierung (Pflicht)

1. **Spawn Pads** (Island Settings → Spawn):
   - `Spawn_Attack` bei **T Start** (Team Attack)
   - `Spawn_Defense` bei **CT Start** (Team Defense)
2. **Waffen-Racks** (`weapon_rack_device` aus `Content/Verse/weapon_rack.verse`):
   - 1× bei T Start, 1× bei CT Start
   - Optional 1× in der Mitte (Outside/Silo) für Loadout-Wechsel
3. **HUD Message Device**: bei jedem Spawn + 1× zentraler Info-Hub
4. **Score Manager** + **HUD** für TDM-Anzeige (`nuke_tdm.verse`)
5. **First Person Camera Device**: 1× im Level, automatisch zugewiesen (siehe BUILD_GUIDE Schritt 3)
6. Optional (Zweitebung „Bomb Mode“): **Item Entitizer/Zone** auf A Site + Timer-Device

## Richtmaße (UEFN-Einheiten, 1 uu ≈ 1 cm)

- A Site: ca. **3000 × 3000 uu**
- Outside: ca. **4000 × 6000 uu**
- Silo: Ø ca. **1500 uu**, Höhe ca. **2000 uu**
- Himmel/Deckenhöhe: ca. **1500–2500 uu**
- Faustregel: Gänge minimum **300 uu** breit, damit First-Person-Kämpfe fair laufen.
