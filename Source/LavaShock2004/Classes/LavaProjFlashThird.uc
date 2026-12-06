class LavaProjFlashThird extends ShockProjMuzFlash3rd;

simulated event PostBeginPlay()
{
    Skins[0] = class'LavaArt'.static.Warm(default.Skins[0]);
    Super.PostBeginPlay();
}

defaultproperties
{
    mColorRange(0)=(R=102,G=73,B=32)
    mColorRange(1)=(R=102,G=73,B=32)
}
