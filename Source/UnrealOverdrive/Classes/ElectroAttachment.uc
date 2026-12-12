class ElectroAttachment extends MinigunAttachment;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0] = class'ElectroArt'.default.Armor;
}

simulated event ThirdPersonEffects()
{
    if (Level.NetMode != NM_DedicatedServer && Instigator != None
        && FlashCount > 0 && OldSpawnHitCount != SpawnHitCount)
    {
        OldSpawnHitCount = SpawnHitCount;
        GetHitInfo();
        if (EffectIsRelevant(mHitLocation, false))
            Spawn(class'ElectroSparks',,, mHitLocation, Rotator(mHitNormal));
        CheckForSplash();
    }
    Super.ThirdPersonEffects();
    if (mShellCaseEmitter != None)
        mShellCaseEmitter.Skins[0] = Texture'UnrealOverdrive.Art.ElectroMini_Casing';
}

defaultproperties
{
    mTracerClass=class'ElectroTracer'
    mMuzFlashClass=class'ElectroFlashThird'
    LightHue=148
    LightSaturation=72
}
