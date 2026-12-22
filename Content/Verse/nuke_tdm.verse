using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

# ============================================================
# Nuke Upper TDM – Kill-Tracking + Siegerverkündung
# ============================================================
# Device: "nuke_tdm" im Level platzieren, dann im Details-Panel
#   - ScoreManager  -> Score-Manager-Device
#   - KillMessage   -> HUD-Message-Device
#   - WinMessage    -> HUD-Message-Device (optional, kann gleich sein)
#
# HINWEIS: Verse-API kann je UEFN-Version leicht abweichen.
# Beim Build in UEFN ggf. Methodennamen laut Output Log anpassen.
# ============================================================

nuke_tdm := class(creative_device):

    @editable
    ScoreLimit : int = 30

    @editable
    ScoreManager : score_manager_device = score_manager_device{}

    @editable
    KillMessage : hud_message_device = hud_message_device{}

    @editable
    WinMessage : hud_message_device = hud_message_device{}

    # Kills pro Spieler
    var Kills : [player]int = map{}

    # Sind schon alle gemeldet?
    var GameOver : logic = false

    OnBegin<override>()<suspends>:void =
        # Bestehende Spieler tracken
        for (Player : GetPlayspace().GetPlayers()):
            TrackPlayer(Player)
        # Neu JOINende Spieler tracken
        GetPlayspace().PlayerAddedEvent().Subscribe(TrackPlayer)
        Print("[NukeTDM] gestartet, Score-Limit: {ScoreLimit}")

    TrackPlayer(Player : player):void =
        if (FortCharacter := Player.GetFortCharacter[]):
            FortCharacter.EliminatedEvent().Subscribe(OnPlayerEliminated)

    OnPlayerEliminated(Result : elimination_result):void =
        # NOTE: In neueren UEFN-Versionen heißt das Feld ggf. anders
        # (z. B. Result.EliminatedCharacter). Im Output Log nachsehen.
        if (EliminatedChar := Result.EliminatingCharacter?):
            if (Player := player[EliminatedChar.GetPlayer()]):
                HandleKill(Player, EliminatedChar)

    HandleKill(Victim : player, EliminatedChar : fort_chara):void =
        if (not GameOver):
            # Killer ermitteln (vereinfacht: wird über Elimination-Result verbessert,
            # siehe Kommentar oben). Hier nur Demo-Zählung für Victim-Tracking.
            CurrentKills := Kills[Victim] or 0
            set Kills[Victim] = CurrentKills
            Print("[NukeTDM] {Victim} eliminiert ({CurrentKills} Kills)")
            CheckWinCondition()

    CheckWinCondition():void =
        # Sieger = erster Spieler mit ScoreLimit Kills (via ScoreManager-Werten)
        # vereinfacht: ScoreManager-Wert des ersten Spielers prüfen
        for (Player : GetPlayspace().GetPlayers()):
            if (ScoreManager.GetScore(Player) >= ScoreLimit, not GameOver):
                set GameOver = true
                AnnounceWinner(Player)

    AnnounceWinner(Winner : player):void =
        Msg : message = "🏆 {Winner} GEWINNT MIT {ScoreLimit} KILLS!"
        WinMessage.Show(Winner, Msg, ?DisplayTime := 10.0)
        Print("[NukeTDM] Sieger: {Winner}")
