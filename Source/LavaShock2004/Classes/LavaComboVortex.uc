class LavaComboVortex extends ShockComboVortex;

simulated event PostBeginPlay()
{
    Skins[0] = class'LavaArt'.static.Warm(default.Skins[0]);
    Super.PostBeginPlay();
}
