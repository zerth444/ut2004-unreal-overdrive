class VoidMissile extends SeekingRocketProj;

var bool FullVolley, Detonated;

simulated function PostBeginPlay()
{
    Super(RocketProj).PostBeginPlay();
    if (Corona!=None)
    {
        Corona.Texture=Texture'UnrealOverdrive.Art.VoidRocket_Flare';
        Corona.Skins[0]=Corona.Texture;
    }
    if (SmokeTrail!=None)
    {
        SmokeTrail.mColorRange[0]=class'Canvas'.static.MakeColor(65,32,104);
        SmokeTrail.mColorRange[1]=class'Canvas'.static.MakeColor(161,99,235);
    }
}

simulated function Timer()
{
    if (Seeking==None) Super(RocketProj).Timer();
    else Super.Timer();
}

simulated function Explode(vector Point, vector N)
{
    local VoidWell W;
    local vector Center;
    if (Detonated) return;
    Detonated=true;
    PlaySound(sound'WeaponSounds.BExplosion3',,2.5*TransientSoundVolume);
    if (Role==ROLE_Authority)
    {
        Center=Point+N*6;
        if (FastTrace(Point+N*74,Center))
            Center=Point+N*74;
        BlowUp(Point);
        foreach DynamicActors(class'VoidWell',W)
            if (W.Instigator==Instigator && W.LifeSpan>0.84 && VSize(W.Location-Center)<155 && FastTrace(W.Location,Center))
            {
                Destroy();
                return;
            }
        if (FullVolley)
            W=Spawn(class'VoidStrongWell',,,Center,rotator(N));
        else
            W=Spawn(class'VoidWell',,,Center,rotator(N));
    }
    Destroy();
}
defaultproperties
{
    MyDamageType=class'VoidDamage'
    LightHue=197
    LightSaturation=60
    LifeSpan=8
    Skins(0)=Texture'UnrealOverdrive.Art.VoidRocket_Shell'
}
