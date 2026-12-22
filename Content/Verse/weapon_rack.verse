using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }

# ============================================================
# Waffen-Rack: Loadout-Auswahl per Button + Item Granter
# ============================================================
# Device: "weapon_rack" an jeder Spawn-Location platzieren.
# Im Details-Panel zuweisen:
#   - RifleButton / RifleGranter   -> "Assault Rifle"-Rack
#   - SniperButton / SniperGranter -> "Bolt/Sniper"-Rack
#   - PistolButton / PistolGranter -> "Pistol"-Rack
#
# Die Granters müssen im Details-Panel des Item-Granters-Devices
# die jeweiligen Waffen als Inventar bekommen (siehe BUILD_GUIDE Schritt 5).
# ============================================================

weapon_rack := class(creative_device):

    @editable
    RifleButton : button_device = button_device{}

    @editable
    RifleGranter : item_granter_device = item_granter_device{}

    @editable
    SniperButton : button_device = button_device{}

    @editable
    SniperGranter : item_granter_device = item_granter_device{}

    @editable
    PistolButton : button_device = button_device{}

    @editable
    PistolGranter : item_granter_device = item_granter_device{}

    OnBegin<override>()<suspends>:void =
        RifleButton.InteractedWithEvent.Subscribe(GrantRifle)
        SniperButton.InteractedWithEvent.Subscribe(GrantSniper)
        PistolButton.InteractedWithEvent.Subscribe(GrantPistol)

    GrantRifle(Agent : agent):void =
        GiveLoadout(Agent, RifleGranter, "Rifle")

    GrantSniper(Agent : agent):void =
        GiveLoadout(Agent, SniperGranter, "Sniper")

    GrantPistol(Agent : agent):void =
        GiveLoadout(Agent, PistolGranter, "Pistol")

    GiveLoadout(Agent : agent, Granter : item_granter_device, Name : string):void =
        if (Player := player[Agent]):
            Granter.GrantItem(Player)
            Print("[WeaponRack] {Name} an {Player} verteilt")
