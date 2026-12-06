class LavaCombo extends ShockCombo;

simulated event PostBeginPlay()
{
    Super(Actor).PostBeginPlay();
    if (Level.NetMode != NM_DedicatedServer)
    {
        Spawn(class'LavaComboRing');
        Flare = Spawn(class'LavaComboFlare');
        Spawn(class'LavaComboCore');
        Spawn(class'LavaComboShell');
        Spawn(class'LavaComboVortex');
        Spawn(class'LavaComboWiggles');
        Spawn(class'LavaComboFlash');
    }
}

defaultproperties
{
    LightHue=19
    LightSaturation=43
}
