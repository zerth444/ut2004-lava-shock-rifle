class LavaAttachment extends ShockAttachment;

simulated function PostNetBeginPlay()
{
    Super(xWeaponAttachment).PostNetBeginPlay();
    Skins[1] = class'LavaArt'.static.WeaponPanel();
}

defaultproperties
{
    MuzFlashClass=class'LavaProjFlashThird'
    Skins(0)=Texture'LavaShock2004.Art.LavaShell'
    Skins(1)=Texture'LavaShock2004.Art.LavaPanel'
    LightHue=19
    LightSaturation=40
}
