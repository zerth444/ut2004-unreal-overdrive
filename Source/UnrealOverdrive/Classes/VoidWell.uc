class VoidWell extends Emitter;

var float Reach, Pull;
var int Pulses;
var Controller Credit;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    if (Role==ROLE_Authority)
    {
        if (Instigator!=None) Credit=Instigator.Controller;
        SetTimer(0.05,true);
    }
}

function Timer()
{
    local Pawn P;
    local vector Delta,Desired;
    local float D;
    Pulses++;
    foreach CollidingActors(class'Pawn',P,Reach)
    {
        if (P==Instigator || P.Health<=0 || Vehicle(P)!=None || P.bDeleteMe
            || (Level.Game.bTeamGame && Credit!=None && P.GetTeamNum()==Credit.GetTeamNum()))
            continue;
        Delta=Location-P.Location;
        D=VSize(Delta);
        if (D>Reach || !FastTrace(P.Location,Location)) continue;
        Desired=Normal(Delta)*FMin(D*5,Pull);
        if (Abs(Delta.Z)<100)
            {
                Desired.Z=FClamp(Delta.Z*3+100,-210,235);
                if (P.Physics==PHYS_Walking) Desired.Z=FMax(Desired.Z,220);
            }
        P.AddVelocity((Desired-P.Velocity)*0.43);
        if (Pulses%6==0 && D<125)
        {
            if (Instigator==None || Instigator.Controller!=Credit)
                P.SetDelayedDamageInstigatorController(Credit);
            P.TakeDamage(4,Instigator,P.Location,vect(0,0,0),class'VoidDamage');
        }
    }
}

defaultproperties
{
    Reach=365
    Pull=580
    LifeSpan=1.24
    bNoDelete=False
    bNetTemporary=False
    RemoteRole=ROLE_SimulatedProxy
    AutoDestroy=False
    Begin Object Class=SpriteEmitter Name=Horizon
        DrawStyle=PTDS_AlphaBlend
        Texture=Texture'UnrealOverdrive.Art.VoidRocket_Vortex'
        MaxParticles=1
        RespawnDeadParticles=False
        UseRegularSizeScale=False
        UseSizeScale=True
        SizeScale(0)=(RelativeTime=0,RelativeSize=0.25)
        SizeScale(1)=(RelativeTime=0.12,RelativeSize=1.1)
        SizeScale(2)=(RelativeTime=0.72,RelativeSize=0.92)
        SizeScale(3)=(RelativeTime=1,RelativeSize=0)
        UniformSize=True
        SpinParticles=True
        SpinsPerSecondRange=(X=(Min=0.6,Max=0.6))
        StartSizeRange=(X=(Min=123,Max=123))
        LifetimeRange=(Min=1.22,Max=1.22)
        InitialParticlesPerSecond=1000
        AutomaticInitialSpawning=False
    End Object
    Emitters(0)=Horizon
    Begin Object Class=SpriteEmitter Name=GravityDust
        DrawStyle=PTDS_Brighten
        Texture=Texture'UnrealOverdrive.Art.VoidRocket_Dust'
        MaxParticles=125
        StartLocationShape=PTLS_Sphere
        SphereRadiusRange=(Min=75,Max=153)
        GetVelocityDirectionFrom=PTVD_StartPositionAndOwner
        StartVelocityRadialRange=(Min=225,Max=275)
        UniformSize=True
        FadeIn=True
        FadeInEndTime=0.09
        FadeOut=True
        FadeOutStartTime=0.27
        StartSizeRange=(X=(Min=2,Max=7))
        LifetimeRange=(Min=0.33,Max=0.50)
    End Object
    Emitters(1)=GravityDust
    Begin Object Class=SpriteEmitter Name=ShockFlash
        DrawStyle=PTDS_Brighten
        Texture=Texture'UnrealOverdrive.Art.VoidRocket_Dust'
        MaxParticles=4
        RespawnDeadParticles=False
        InitialParticlesPerSecond=2000
        AutomaticInitialSpawning=False
        UniformSize=True
        FadeOut=True
        FadeOutStartTime=0.04
        StartSizeRange=(X=(Min=110,Max=185))
        LifetimeRange=(Min=0.15,Max=0.26)
    End Object
    Emitters(2)=ShockFlash
}
