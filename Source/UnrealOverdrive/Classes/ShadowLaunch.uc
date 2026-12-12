class ShadowLaunch extends TransFire;

function Projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local Projectile Disc;
    Disc = Super.SpawnProjectile(Start,Dir);
    if (Disc != None)
        Disc.RepSkin = Texture'UnrealOverdrive.Art.Shadow_ShadowDisc';
    return Disc;
}

defaultproperties
{
    
}
