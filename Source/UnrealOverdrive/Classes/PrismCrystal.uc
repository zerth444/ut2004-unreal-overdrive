class PrismCrystal extends Actor;

var bool Broken;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Skins[0]=class'PrismArt'.default.Glass;
    if (Level.NetMode!=NM_DedicatedServer)
        Spawn(class'PrismGlint',,,Location,Rotation);
}

event TakeDamage(int Amount, Pawn Attacker, vector Point, vector Push, class<DamageType> Kind)
{
    local int I;
    local vector N,Dir;
    if (Role!=ROLE_Authority || Broken || Amount<=0)
        return;
    Broken=true;
    SetCollision(false,false,false);
    if (Attacker!=None)
        Instigator=Attacker;
    N=vector(Rotation);
    PlaySound(Sound'XEffects.Impact6Snd',SLOT_Misc,2);
    HurtRadius(55,195,class'PrismShellDamage',28000,Location);
    for (I=0;I<16;I++)
    {
        Dir=VRand();
        Dir=Normal(Dir-N*(Dir dot N)+N*(0.15+FRand()*0.95));
        Spawn(class'PrismShard',,,Location+Dir*5,rotator(Dir));
    }
    Destroy();
}

simulated function Destroyed()
{
    if (Level.NetMode!=NM_DedicatedServer)
        Spawn(class'PrismGlint',,,Location,Rotation);
    Super.Destroyed();
}
defaultproperties
{
    DrawType=DT_Mesh
    Mesh=VertMesh'UnrealOverdrive.QuartzCluster'
    Skins(0)=Texture'UnrealOverdrive.Art.PrismFlak_Gem'
    bUnlit=True
    DrawScale=1.85
    RemoteRole=ROLE_SimulatedProxy
    LifeSpan=10
    bCollideActors=True
    bProjTarget=True
    CollisionRadius=18
    CollisionHeight=18
    bAlwaysRelevant=True
}
