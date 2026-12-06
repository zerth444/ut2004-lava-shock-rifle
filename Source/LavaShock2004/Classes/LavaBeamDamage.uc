class LavaBeamDamage extends DamTypeShockBeam abstract;

static function GetHitEffects(out class<xEmitter> HitEffects[4], int VictimHealth)
{
    HitEffects[0] = class'LavaHitSparks';
}

defaultproperties
{
    WeaponClass=class'LavaRifle'
    DamageOverlayMaterial=None
    DeathString="%o was scorched by %k's lava beam."
    FemaleSuicide="%o was consumed by her own lava."
    MaleSuicide="%o was consumed by his own lava."
}
