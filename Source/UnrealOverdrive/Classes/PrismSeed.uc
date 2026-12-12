class PrismSeed extends FlakShell;

simulated function PostBeginPlay()
{
    Super.PostBeginPlay();
    if (Glow!=None)
        Glow.Texture=Texture'UnrealOverdrive.Art.PrismFlak_Halo';
    if (Trail!=None)
    {
        Trail.mColorRange[0]=class'Canvas'.static.MakeColor(185,42,128);
        Trail.mColorRange[1]=class'Canvas'.static.MakeColor(255,154,220);
    }
}

simulated function Landed(vector N)
{
    local PrismCrystal C;
    if (Role==ROLE_Authority)
    {
        // Prevent the planting projectile from hitting its own crystal on sloped walls.
        SetCollision(false,false,false);
        C=Spawn(class'PrismCrystal',,,Location+N*19,rotator(N));
        if (C==None)
            Explode(Location,N);
    }
    Destroy();
}

simulated function SpawnEffects(vector Point, vector N)
{
    if (Level.NetMode!=NM_DedicatedServer)
        Spawn(class'PrismGlint',,,Point,rotator(N));
}

simulated function Explode(vector Point, vector N)
{
    if (Role==ROLE_Authority)
    {
        HurtRadius(Damage,170,MyDamageType,MomentumTransfer,Point);
        PlaySound(Sound'WeaponSounds.BExplosion1');
    }
    Destroy();
}
defaultproperties
{
    MyDamageType=class'PrismShellDamage'
    DrawType=DT_Mesh
    Mesh=VertMesh'UnrealOverdrive.Quartz'
    Skins(0)=Texture'UnrealOverdrive.Art.PrismFlak_Gem'
    bUnlit=True
    DrawScale=0.92
    Damage=85
    bProjTarget=False
}
