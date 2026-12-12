class SolarAlt extends RedeemerGuidedFire;

function Projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local SolarWarhead W;
    local PlayerController PC;
    PC = PlayerController(Instigator.Controller);
    if (PC == None)
        return Super(RedeemerFire).SpawnProjectile(Start,Dir);
    W = Weapon.Spawn(class'SolarWarhead',Instigator,,Start,Dir);
    if (W == None)
        W = Weapon.Spawn(class'SolarWarhead',Instigator,,Instigator.Location,Dir);
    if (W == None)
        return Super(RedeemerFire).SpawnProjectile(Start,Dir);
    W.OldPawn = Instigator;
    W.PlaySound(FireSound);
    PC.bAltFire = 0;
    if (Instigator.InCurrentCombo())
        PC.Adrenaline = 0;
    PC.UnPossess();
    Instigator.SetOwner(PC);
    Instigator.PlayerReplicationInfo = PC.PlayerReplicationInfo;
    PC.Possess(W);
    W.Velocity = Vector(W.Rotation) * W.AirSpeed;
    W.Acceleration = W.Velocity;
    W.MyTeam = PC.PlayerReplicationInfo.Team;
    bIsFiring = false;
    StopFiring();
    return None;
}

defaultproperties
{
    ProjectileClass=class'SolarMissile'
}
