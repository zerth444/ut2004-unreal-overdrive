class SolarPulse extends Actor;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    SetTimer(1.5, false);
}

simulated function Timer()
{
    if (Level.NetMode != NM_DedicatedServer)
    {
        Spawn(class'SolarRing',,,Location,rot(16384,0,0));
        Spawn(class'RocketExplosion');
        PlaySound(sound'WeaponSounds.BExplosion3',,4,,4500);
    }
    if (Role == ROLE_Authority)
        HurtRadius(115, 3000, class'DamTypeRedeemer', 90000, Location);
}

defaultproperties
{
    RemoteRole=ROLE_SimulatedProxy
    bAlwaysRelevant=True
    DrawType=DT_None
    LifeSpan=3.0
    bDynamicLight=True
    LightType=LT_Pulse
    LightHue=19
    LightBrightness=220
    LightRadius=24
}
