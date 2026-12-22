# Nuke Upper – FPS (Fortnite / UEFN)

First-Person-Shooter-Map basierend auf der CS-Karte **Nuke** (obere Ebene / "Upper"),
gebaut mit **UEFN (Unreal Editor for Fortnite)** – also mit Unreal-Engine-Assets für Fortnite.

> **Wichtig:** Die Map-Geometrie (Gebäude, Silo, Catwalks …) wird im UEFN-Editor in der 3D-Ansicht
> gebaut – das kann nicht aus reinem Text generiert werden. Dieses Repo enthält alles, was du dafür
> brauchst: **Verse-Gamecode**, **Build-Anleitung Schritt für Schritt**, **Nuke-Layout mit Callouts**
> und **Versionsverwaltung über GitHub**.

## Inhalt

| Pfad | Inhalt |
|---|---|
| `Content/Verse/` | Verse-Skripte: TDM-Logik, Waffen-Racks, Spielablauf (Countdown, Ende) |
| `docs/BUILD_GUIDE.md` | Schritt-für-Schritt-Anleitung: UEFN-Projekt → First-Person → Map bauen → veröffentlichen |
| `docs/MAP_LAYOUT.md` | Grundriss von Nuke (Upper) mit allen Callouts und Device-Platzierung |
| `.gitignore` | Sinnvolle Ausschlüsse für Unreal/UEFN-Projekte |

## Voraussetzungen

- Windows-PC
- [Epic Games Launcher](https://store.epicgames.com/) + **UEFN** (Unreal Editor for Fortnite) installiert
- Fortnite-Konto mit Zugang zu Creative 2.0 / Island-Creator-Funktionen

## Schnellstart

1. **UEFN-Projekt anlegen:** Epic Games Launcher → *Unreal Editor for Fortnite* → *New Project*
   (z. B. Name: `NukeUpperFPS`).
2. **Verse-Code übernehmen:** Den Ordner `Content/Verse/` aus diesem Repo in den
   `Content/Verse/`-Ordner deines UEFN-Projekts kopieren (oder die Dateien in UEFN neu anlegen).
3. **Map bauen:** `docs/BUILD_GUIDE.md` arbeiten und dabei `docs/MAP_LAYOUT.md` als Grundriss nutzen.
4. **Verse bauen:** In UEFN Menü *Verse → Build Verse Code*, dann die Devices im Details-Panel
   mit den Buttons/Grantern/HUDs aus dem Guide verdrahten.
5. **Testen & veröffentlichten:** Test-Session starten, Map testen, dann über *Publish* veröffentlichen.

## Game-Mode

- **Team Deathmatch (TDM)** auf Nuke-Upper-Layout
- First-Person-Perspektive über das **First Person Camera Device** (offizielles Epic-Device,
  seit Okt 2024 experimentell verfügbar)
- Waffen-Racks: Loadout-Auswahl (Rifle / Sniper / Pistol) über Button + Item Granter
- Killzähler, HUD-Meldungen und Siegerverkündung per Verse

## Hinweise & Regeln

- **Kein affiliation** zu Epic Games oder Valve – reines Fan-/Learning-Projekt.
- **Keine gerippten CS:GO/CS2-Assets verwenden!** Nutze ausschließlich die in UEFN bereitgestellten
  Assets (Gebäude-Sets, Props, Material-Bibliotheken). Die Karte ist eine *inspirierte* Nachbildung
  des Nuke-Layouts, kein 1:1-Rip.
- Vor dem Veröffentlichen: Epic **Community Rules**, **Island Creator Terms** und Content-Ratings
  beachten (kein „Terrorist“-Naming etc. – im Code wurden bewusst neutrale Namen verwendet).

## Status

- [x] Repo-Scaffold + Verse-Code + Dokumentation
- [ ] Map-Geometrie in UEFN bauen (siehe BUILD_GUIDE)
- [ ] Verse-Code in UEFN kompilieren und im Spiel testen
- [ ] Publishing
