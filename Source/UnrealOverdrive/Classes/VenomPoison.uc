class VenomPoison extends Emitter;

var Pawn Source;
var Controller SourceController;
var int TicksLeft;

function Refresh(Pawn Shooter)
{
    Source = Shooter;
    if (Shooter.Controller != None)
        SourceController = Shooter.Controller;
    else
        SourceController = Shooter.DelayedDamageInstigatorController;

    if (TicksLeft == 0)
        SetTimer(0.6, true);
    TicksLeft = 5;
}

function Timer()
{
    local Pawn Victim;

    Victim = Pawn(Owner);
    if (Victim == None || Victim.Health <= 0
        || (SourceController != None && Victim.GetTeamNum() != 255
            && Victim.GetTeamNum() == SourceController.GetTeamNum()))
    {
        Destroy();
        return;
    }

    if (Source == None || Source.Controller != SourceController)
        Victim.SetDelayedDamageInstigatorController(SourceController);
    Victim.TakeDamage(3, Source, Victim.Location, vect(0,0,0), class'VenomPoisonDamage');
    if (--TicksLeft <= 0 || Victim.Health <= 0)
        Destroy();
}

defaultproperties
{
    Begin Object Class=SpriteEmitter Name=VenomPoisonFlames
        DrawStyle=PTDS_Brighten
        Texture=Texture'UnrealOverdrive.Art.VenomAssault_Mist'
        UniformSize=True
        FadeOut=True
        FadeOutStartTime=0.16
        SpinParticles=True
        StartSpinRange=(X=(Min=-0.08,Max=0.08))
        MaxParticles=35
        InitialParticlesPerSecond=45.0
        StartLocationRange=(X=(Min=-13,Max=13),Y=(Min=-13,Max=13),Z=(Min=-22,Max=14))
        StartSizeRange=(X=(Min=14,Max=26))
        StartVelocityRange=(X=(Min=-14,Max=14),Y=(Min=-14,Max=14),Z=(Min=25,Max=85))
        LifetimeRange=(Min=0.30,Max=0.72)
    End Object
    Emitters(0)=SpriteEmitter'VenomPoisonFlames'
    Begin Object Class=SpriteEmitter Name=VenomDrops
        DrawStyle=PTDS_Brighten
        Texture=Texture'UnrealOverdrive.Art.VenomAssault_Drop'
        UniformSize=True
        FadeOut=True
        FadeOutStartTime=0.22
        MaxParticles=22
        InitialParticlesPerSecond=29
        StartLocationRange=(X=(Min=-19,Max=19),Y=(Min=-19,Max=19),Z=(Min=-30,Max=19))
        StartSizeRange=(X=(Min=1.5,Max=3.5))
        StartVelocityRange=(X=(Min=-12,Max=12),Y=(Min=-12,Max=12),Z=(Min=26,Max=76))
        LifetimeRange=(Min=0.32,Max=0.68)
    End Object
    Emitters(1)=SpriteEmitter'VenomDrops'
    AutoDestroy=False
    bNoDelete=False
    bNetTemporary=False
    RemoteRole=ROLE_SimulatedProxy
    bHardAttach=True
}
