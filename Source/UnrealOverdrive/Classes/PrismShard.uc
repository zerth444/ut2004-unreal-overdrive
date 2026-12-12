class PrismShard extends FlakChunk;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    Bounces=3;
    if (Trail!=None)
    {
        Trail.Skins[0]=Texture'UnrealOverdrive.Art.PrismFlak_Ray';
        Trail.mSizeRange[0]=4;
        Trail.mSizeRange[1]=6;
    }
}

simulated function HitWall(vector N, Actor Wall)
{
    local byte Left;
    Left=Bounces;
    Super.HitWall(N,Wall);
    if (Bounces<Left)
    {
        Velocity*=1.22;
        Damage=FMax(6,Damage*0.82);
        if (Level.NetMode!=NM_DedicatedServer && !Level.bDropDetail)
            Spawn(class'PrismGlint',,,Location,rotator(N));
    }
}
defaultproperties
{
    MyDamageType=class'PrismChunkDamage'
    DrawType=DT_Mesh
    Mesh=VertMesh'UnrealOverdrive.Quartz'
    Skins(0)=Texture'UnrealOverdrive.Art.PrismFlak_Gem'
    bUnlit=True
    DrawScale=0.32
    Damage=12
    LifeSpan=3.0
}
