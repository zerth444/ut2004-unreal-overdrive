class ClusterChild extends Projectile;

var ClusterTrail Tail;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    if (Level.NetMode != NM_DedicatedServer)
        Tail = Spawn(class'ClusterTrail',self);
    Velocity = Vector(Rotation) * Speed;
    RandSpin(32000);
    if (Role == ROLE_Authority)
        SetTimer(0.7, false);
}

simulated function ProcessTouch(Actor Other, vector HitLocation) {}

simulated function HitWall(vector HitNormal, Actor Wall)
{
    Velocity = 0.68 * MirrorVectorByNormal(Velocity, HitNormal);
}

simulated function Landed(vector HitNormal)
{
    HitWall(HitNormal, None);
}

function Timer()
{
    BlowUp(Location);
    Destroy();
}

simulated function Destroyed()
{
    if (Tail != None) Tail.mRegen = false;
    if (!bNoFX && Level.NetMode != NM_DedicatedServer)
    {
        Spawn(class'RocketExplosion',,, Location, rot(16384,0,0));
        PlaySound(sound'WeaponSounds.BExplosion3',,0.75);
    }
    Super.Destroyed();
}

defaultproperties
{
    DrawType=DT_StaticMesh
    StaticMesh=StaticMesh'VMWeaponsSM.PlayerWeaponsGroup.VMGrenade'
    Skins(0)=Texture'UnrealOverdrive.Art.Cluster_ClusterShell'
    DrawScale=0.046
    AmbientGlow=210
    bUnlit=True
    Physics=PHYS_Falling
    bBounce=True
    bFixedRotationDir=True
    bNetTemporary=False
    bProjTarget=False
    CollisionRadius=1
    CollisionHeight=1
    LifeSpan=2
    Speed=520
    MaxSpeed=600
    Damage=31
    DamageRadius=165
    MomentumTransfer=12500
    MyDamageType=class'DamTypeONSGrenade'
    LightType=LT_Steady
    LightHue=21
    LightRadius=3
    LightBrightness=155
    bDynamicLight=True
}
