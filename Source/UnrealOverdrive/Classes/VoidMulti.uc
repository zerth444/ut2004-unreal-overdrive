class VoidMulti extends RocketMultiFire;

function Projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local VoidMissile M;
    M=VoidMissile(Super.SpawnProjectile(Start,Dir));
    if (M!=None) M.FullVolley=(Load>=3);
    return M;
}
defaultproperties
{
    AmmoClass=class'VoidAmmo'
    ProjectileClass=class'VoidMissile'
    FlashEmitterClass=class'VoidFlash'
}
