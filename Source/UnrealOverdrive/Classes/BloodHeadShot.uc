class BloodHeadShot extends DamTypeSniperHeadShot abstract;

static function GetHitEffects(out class<xEmitter> HitEffects[4], int VictimHealth)
{
    Super.GetHitEffects(HitEffects,VictimHealth);
    HitEffects[2] = class'BloodSpark';
    if (HitEffects[1] == None)
    {
        HitEffects[1] = HitEffects[2];
        HitEffects[2] = None;
    }
}

defaultproperties
{
    WeaponClass=class'BloodRifle'
    DamageOverlayMaterial=None
    DeathString="%k drained %o with the Blood Lightning Gun."
}
