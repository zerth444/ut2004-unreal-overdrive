class LavaProjectile extends ShockProjectile;

simulated function PostBeginPlay()
{
    Super(Projectile).PostBeginPlay();
    if (Level.NetMode != NM_DedicatedServer)
    {
        ShockBallEffect = Spawn(class'LavaBall', self);
        if (ShockBallEffect != None)
            ShockBallEffect.SetBase(self);
    }

    Velocity = Speed * Vector(Rotation);
    SetTimer(0.4, false);
    tempStartLoc = Location;
}

simulated function Explode(vector HitLocation, vector HitNormal)
{
    if (Role == ROLE_Authority)
        HurtRadius(Damage, DamageRadius, MyDamageType, MomentumTransfer, HitLocation);
    PlaySound(ImpactSound, SLOT_Misc);
    if (EffectIsRelevant(Location, false))
    {
        Spawn(class'LavaExplosionCore',,, Location);
        if (!Level.bDropDetail && Level.DetailMode != DM_Low)
            Spawn(class'LavaExplosion',,, Location);
    }
    SetCollisionSize(0.0, 0.0);
    Destroy();
}

// Inherit ShockProjectile.TakeDamage and its stock combo ammo handling.
function SuperExplosion()
{
    local vector Ground, GroundNormal;

    HurtRadius(ComboDamage, ComboRadius, class'LavaComboDamage', ComboMomentumTransfer, Location);
    Spawn(class'LavaCombo');
    if (Level.NetMode != NM_DedicatedServer && EffectIsRelevant(Location, false)
        && Trace(Ground, GroundNormal, Location - vect(0,0,120), Location, false) != None)
        Spawn(class'ComboDecal', self,, Ground, Rotator(-GroundNormal));
    PlaySound(ComboSound, SLOT_None, 1.0,, 800);
    DestroyTrails();
    Destroy();
}

defaultproperties
{
    ComboDamageType=class'LavaBeamDamage'
    MyDamageType=class'LavaBallDamage'
    ExplosionDecal=class'LavaScorch'
    LightHue=19
    LightSaturation=40
    Texture=Texture'UnrealOverdrive.Art.LavaShock_LavaCoreLow'
    Skins(0)=Texture'UnrealOverdrive.Art.LavaShock_LavaCoreLow'
}
