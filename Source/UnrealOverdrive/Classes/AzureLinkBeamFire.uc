class AzureLinkBeamFire extends LinkFire;

#exec OBJ LOAD FILE=XEffectMat.utx

simulated function UpdateLinkColor(LinkAttachment.ELinkColor Color)
{
    Super.UpdateLinkColor(LC_Blue);
}

simulated function InitEffects()
{
    Super.InitEffects();
    UpdateLinkColor(LC_Blue);
}

simulated function ModeTick(float DeltaTime)
{
    DamageType = class'DamTypeLinkShaft';
    Super.ModeTick(DeltaTime);
}

simulated function float AdjustLinkDamage(LinkGun Gun, Actor Other, float BaseDamage)
{
    if (xPawn(Other) != None && DestroyableObjective(Other.Owner) == None)
        DamageType = class'AzureLinkBeamDamage';

    return Super.AdjustLinkDamage(Gun, Other, BaseDamage);
}

defaultproperties
{
    AmmoClass=class'AzureLinkAmmo'
    BeamEffectClass=class'AzureLinkBeam'
}
