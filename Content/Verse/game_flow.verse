using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }

# ============================================================
# Spielablauf: Countdown, Start, Ende
# ============================================================
# Device: "game_flow" ins Level platzieren.
# Details-Panel zuweisen:
#   - StartButton     -> Button bei T/CT-Spawn ("Runde starten")
#   - CountdownHUD    -> HUD-Message-Device
#   - EndGameDevice   -> End-Game-Device (beendet Session nach Sieg)
# ============================================================

game_flow := class(creative_device):

    @editable
    StartButton : button_device = button_device{}

    @editable
    CountdownHUD : hud_message_device = hud_message_device{}

    @editable
    EndGameDevice : end_game_device = end_game_device{}

    var RoundActive : logic = false

    OnBegin<override>()<suspends>:void =
        StartButton.InteractedWithEvent.Subscribe(OnStartRequested)

    OnStartRequested(Agent : agent):void =
        if (not RoundActive):
            set RoundActive = true
            Print("[GameFlow] Runde startet in 5 Sekunden …")
            RunCountdown()

    RunCountdown()<suspends>:void =
        for (I : {5, 4, 3, 2, 1}):
            Msg : message = "Start in {I} …"
            CountdownHUD.Show(?DisplayTime := 1.0)
            Sleep(1.0)
        GoMsg : message = "LOS! 🎯"
        CountdownHUD.Show(?DisplayTime := 2.0)
        Print("[GameFlow] LOS!")

    # Ende der Runde aufrufen (z. B. von nuke_tdm bei Siegerverkündung)
    EndRound():void =
        if (RoundActive):
            set RoundActive = false
            Print("[GameFlow] Runde beendet.")
            EndGameDevice.Trigger()
