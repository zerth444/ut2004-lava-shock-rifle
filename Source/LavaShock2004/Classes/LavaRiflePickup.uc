class LavaRiflePickup extends ShockRiflePickup;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[1] = class'LavaArt'.static.WeaponPanel();
}

defaultproperties
{
    InventoryType=class'LavaRifle'
    PickupMessage="You got the Lava Shock Rifle."
    Skins(0)=Texture'LavaShock2004.Art.LavaShell'
    Skins(1)=Texture'LavaShock2004.Art.LavaPanel'
}
