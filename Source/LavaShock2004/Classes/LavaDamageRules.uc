class LavaDamageRules extends GameRules;

function int NetDamage(int OriginalDamage, int Damage, Pawn Injured, Pawn InstigatedBy,
                       vector HitLocation, out vector Momentum, class<DamageType> DamageType)
{
    local LavaBurn Burn;

    Damage = Super.NetDamage(OriginalDamage, Damage, Injured, InstigatedBy, HitLocation, Momentum, DamageType);
    if (Damage <= 0 || Injured == None || Vehicle(Injured) != None || Injured == InstigatedBy
        || InstigatedBy == None || Injured.Health <= Damage || Injured.PhysicsVolume.bWaterVolume
        || (Injured.GetTeamNum() != 255 && Injured.GetTeamNum() == InstigatedBy.GetTeamNum())
        || (DamageType != class'LavaBeamDamage' && DamageType != class'LavaBallDamage'
            && DamageType != class'LavaComboDamage'))
        return Damage;

    foreach Injured.ChildActors(class'LavaBurn', Burn)
    {
        Burn.Refresh(InstigatedBy);
        return Damage;
    }

    Burn = Spawn(class'LavaBurn', Injured,, Injured.Location);
    if (Burn != None)
    {
        Burn.SetBase(Injured);
        Burn.Refresh(InstigatedBy);
    }
    return Damage;
}
