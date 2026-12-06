class LavaExplosion extends ShockExplosion;

simulated event PostBeginPlay()
{
    Skins[0] = class'LavaArt'.static.Warm(default.Skins[0]);
    Super.PostBeginPlay();
}

defaultproperties
{
    LightHue=19
    LightSaturation=40
}
