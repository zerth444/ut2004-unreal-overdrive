class LavaBeam extends ShockBeamEffect;

simulated function SpawnImpactEffects(rotator HitRot, vector EffectLoc)
{
    Spawn(class'LavaImpactFlare',,, EffectLoc, HitRot);
    Spawn(class'LavaImpactRing',,, EffectLoc, HitRot);
    Spawn(class'LavaScorch',,, EffectLoc, Rotator(-HitNormal));
    Spawn(class'LavaExplosionCore',,, EffectLoc + HitNormal * 8, HitRot);
}

defaultproperties
{
    CoilClass=class'LavaCoil'
    MuzFlashClass=class'LavaMuzzle'
    MuzFlash3Class=class'LavaMuzzleThird'
    Texture=Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalRay'
    Skins(0)=Texture'UnrealOverdrive.Art.LavaShock_LavaOriginalRay'
}
