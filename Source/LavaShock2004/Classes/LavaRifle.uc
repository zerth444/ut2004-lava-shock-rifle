class LavaRifle extends ShockRifle;

simulated function PostBeginPlay()
{
    Super(Weapon).PostBeginPlay();
    Skins[1] = class'LavaArt'.static.WeaponPanel();
}

simulated event RenderOverlays(Canvas Canvas)
{
    Super(Weapon).RenderOverlays(Canvas);
}

defaultproperties
{
    ItemName="Lava Shock Rifle"
    Description="A molten ASMD. Its beam and plasma ignite enemies. Shoot a plasma core with the beam to trigger a lava combo."
    FireModeClass(0)=class'LavaBeamFire'
    FireModeClass(1)=class'LavaProjFire'
    AttachmentClass=class'LavaAttachment'
    PickupClass=class'LavaRiflePickup'
    OldMesh=None
    OldPickup=""
    Skins(0)=Texture'LavaShock2004.Art.LavaShell'
    Skins(1)=Texture'LavaShock2004.Art.LavaPanel'
    IconMaterial=Texture'LavaShock2004.Art.LavaRifleIcon'
    IconCoords=(X1=2,Y1=2,X2=82,Y2=37)
    HudColor=(R=255,G=124,B=32,A=255)
    CustomCrosshairColor=(R=255,G=140,B=36,A=255)
    LightHue=19
    LightSaturation=40
}
