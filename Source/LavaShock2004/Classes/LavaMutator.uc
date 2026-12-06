class LavaMutator extends Mutator;

function PreBeginPlay()
{
    Super.PreBeginPlay();
    if (Level.NetMode != NM_Standalone)
        AddToPackageMap();
}

function PostBeginPlay()
{
    local LavaDamageRules Rules;

    Super.PostBeginPlay();
    Rules = Spawn(class'LavaDamageRules');
    if (Rules != None)
        Level.Game.AddGameModifier(Rules);
}

function string GetInventoryClassOverride(string InventoryClassName)
{
    InventoryClassName = Super.GetInventoryClassOverride(InventoryClassName);
    if (InventoryClassName ~= "XWeapons.ShockRifle")
        return "LavaShock2004.LavaRifle";
    if (InventoryClassName ~= "XWeapons.ShockAmmo")
        return "LavaShock2004.LavaAmmo";
    return InventoryClassName;
}

function class<Weapon> GetDefaultWeapon()
{
    local class<Weapon> Result;

    Result = Super.GetDefaultWeapon();
    if (Result == class'ShockRifle')
        return class'LavaRifle';
    return Result;
}

function bool CheckReplacement(Actor Other, out byte bSuperRelevant)
{
    local xWeaponBase WeaponBase;
    local WeaponLocker Locker;
    local int Index;

    WeaponBase = xWeaponBase(Other);
    if (WeaponBase != None && WeaponBase.WeaponType == class'ShockRifle')
        WeaponBase.WeaponType = class'LavaRifle';

    Locker = WeaponLocker(Other);
    if (Locker != None)
        for (Index = 0; Index < Locker.Weapons.Length; Index++)
            if (Locker.Weapons[Index].WeaponClass == class'ShockRifle')
                Locker.Weapons[Index].WeaponClass = class'LavaRifle';

    if (Other.Class == class'ShockRiflePickup')
        return !ReplaceWith(Other, "LavaShock2004.LavaRiflePickup");
    if (Other.Class == class'ShockAmmoPickup')
        return !ReplaceWith(Other, "LavaShock2004.LavaAmmoPickup");
    return Super.CheckReplacement(Other, bSuperRelevant);
}

defaultproperties
{
    FriendlyName="Lava Shock Rifle"
    Description="Molten Shock Rifle, incendiary damage and a higher ammo cost."
    GroupName="LavaShockRifle"
}
