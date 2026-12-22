# Build Guide: Nuke Upper FPS in UEFN

Schritt-für-Schritt von leerem Projekt bis spielbarer First-Person-Map.

---

## Schritt 0 – Voraussetzungen

- Epic Games Launcher installiert
- **UEFN (Unreal Editor for Fortnite)** über den Launcher installiert
- Fortnite-Konto mit Creative-2.0-Zugang

## Schritt 1 – UEFN-Projekt erstellen

1. Epic Games Launcher → **Unreal Editor for Fortnite** starten
2. **New Project** → Name z. B. `NukeUpperFPS` → **Create**
3. UEFN öffnet ein leeres Level (Viewport + Outliner)

## Schritt 2 – Island Settings

Im Outliner nach `island settings` suchen → Details-Panel:

| Setting | Wert | Warum |
|---|---|---|
| Max Players | 8–16 | TDM |
| Teams | **2 Teams** aktiv | Attack vs. Defense |
| Respawn | **An** (nach wenigen Sekunden) | Flüssiger TDM-Spaß |
| Allow Building | **None** | CS-Feeling, keine Build-Kämpfe |
| Auto Pickup Weapons | **Ja** | Waffen sofort einsammelbar |
| Infinite Ammo | Optional **Ja** | Für lockere Runden |

## Schritt 3 – First-Person-Perspektive aktivieren

UEFN hat seit **Okt 2024** ein offizielles Device dafür: **First Person Camera**
(vorher nur Workarounds mit der Orbit-Camera-Karte).

1. Content Drawer → nach **First Person Camera** suchen → ins Level ziehen
2. Details-Panel des Devices:
   - **Auto Assign**: An (gilt für alle Spieler automatisch)
   - **Field of View (FOV)**: ~80–90 (CS-Feel: 90)
   - **Camera Offset**: leicht nach vorne/vorne links, damit die Waffe gut sichtbar ist
   - **Reticle/Crosshair**: anzeigen
3. **Einschränkungen kennen** (laut Epic, Stand Beta):
   - Scopes (Zielfernrohre) sind in FP nur eingeschränkt sichtbar
   - Dual-Wield und Schwimmen/Gleiten switchen automatisch auf Third Person
   - Nicht alle Animationen haben FP-Reloads → im Test austesten

> Tipp: Teste die Perspektive früh (Play-Session), bevor du die Map fertigmachst –
> Deckungen, Türbreiten und Sightlines hängen stark von der FP-Sicht ab.

## Schritt 4 – Map bauen (Nuke Upper)

Öffne parallel `docs/MAP_LAYOUT.md` (Grundriss + Callouts).

**Asset-Tipps (alles offiziell in UEFN verfügbar):**

| Element | Womit bauen |
|---|---|
| Böden/Wände/Dächer | Modulare Gebäude-Sets / „Modular Buildings“-Klassen aus dem Content Drawer |
| Silo | Zylinder-Props oder Static-Mesh-Silo, Catwalk-Ring drumherum |
| Catwalks/Rafters | Metall Catwalk-Props + Balken (Beams) |
| Hut / Tetris-Boxen | Container-Props (Shipping Containers) stapeln |
| Garage | Gebäudeset mit großem Tor |
| Ramp (↓ B) | Rampe/Plate + Treppen |
| Heaven | Plattform + Leiter/Treppe |
| Deko | Rohre, Lampen, Kräne, Müllcontainer – für CS-Atmosphäre |

**Baurichtwerte:** Siehe `docs/MAP_LAYOUT.md` → „Richtmaße“.
Wichtig für FP: Gänge ≥ 300 uu breit, Sightlines auf 20–60 m, Deckung überall
(keine großen open fields wie in BR).

## Schritt 5 – Waffen (First-Person-Weapons)

Zwei Wege – beide funktionieren in FP:

### Variante A: Fortnite-Basiswaffen (schnell, empfohlen für Start)
Content Drawer → **Weapons**: Assault Rifle, Lever Action Shotgun, Bolt-Action/Sniper,
Pistol, SMG … direkt in den **Item Granter** legen.

### Variante B: Eigene Waffen im Item Editor (mehr CS-Feeling)
1. Content Drawer → **Item Editor** (oder *Window → Item Editor*)
2. Neue Waffe anlegen: z. B. „NUKE-Rifle“ (Auto, 30 dmg), „NUKE-Sniper“ (Bolt, 90 dmg),
   „NUKE-Pistol“ (15 dmg)
3. Damage, Fire Rate, Magazin, Reload-Zeit, Modell/Material anpassen
4. Wettertöne/Sounds ebenfalls einstellbar

**Item Granter Devices platzieren:**
- Bei jedem Spawn (T + CT): Granter mit Startwaffe
- Optional zentral bei Silo: Granter-Set für Loadout-Wechsel

## Schritt 6 – Verse-Code einbauen

1. Inhalt von `Content/Verse/` aus diesem Repo in den `Content/Verse/`-Ordner
   deines UEFN-Projekts kopieren (Dateien: `nuke_tdm.verse`, `weapon_rack.verse`, `game_flow.verse`)
   - Alternativ in UEFN: Content Drawer → **+** → Verse File → Code einkopieren
2. In UEFN: **Verse → Build Verse Code** (unten rechts) → Fehler prüfen
3. Jede Verse-Klasse als Device ins Level ziehen:
   - `nuke_tdm` → Score/HUD-Devices zuweisen
   - `weapon_rack` → Buttons + Granters zuweisen (Details-Panel)
   - `game_flow` → Start-Button, HUD, End-Game-Device zuweisen
4. Im **Details-Panel** jedes Devices die `@editable`-Felder mit den im Level
   platzierten Devices verdrahten (Drop-down)

## Schritt 7 – Testen

1. **Test Session** starten (Play-Button)
2. Checkliste:
   - [ ] First-Person-Perspektive aktiv?
   - [ ] Spawn T/CT korrekt + Teams zugewiesen?
   - [ ] Waffen-Racks geben loadout korrekt?
   - [ ] Kills zählen + Sieger-Meldung?
   - [ ] Sightlines fair (kein unfairer Spawn-Kill)?
3. Bei Fehlern: Output Log in UEFN lesen (Verse-Errors sind dort genau geloggt)

## Schritt 8 – Veröffentlichen

1. Island muss alle Epic-Anforderungen erfüllen (Community Rules, Ratings)
2. **Publish** → Name/Beschreibung/Thumbnail → Einreichung
3. Nach Freigabe ist die Map in Fortnite Creative spielbar

---

## Troubleshooting

| Problem | Lösung |
|---|---|
| Verse buildt nicht | Output Log prüfen; API-Namen können je UEFN-Version leicht abweichen → Epic Doku „Verse API“ |
| FP-Camera tut nichts | Device „First Person Camera“ vorhanden? Auto Assign an? Session neu starten |
| Spieler sehen Waffe nicht | Camera Offset im FP-Device anpassen; Waffe im Item Editor prüfen |
| Teams fehlen | Island Settings → Teams = 2; Spawn Pads Team zuweisen |
